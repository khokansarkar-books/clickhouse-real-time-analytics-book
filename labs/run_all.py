#!/usr/bin/env python3
"""Run the Mastering ClickHouse chapter labs.

By default every lab runs on chDB, the in-process ClickHouse engine (pip install chdb),
in a fresh, empty session per chapter, so nothing needs to be installed or started.

A statement after  -- @repeat N  runs N times (the book's "run this 200 times" steps).
Statements after  -- @expect N  must return N in their first cell (a number printed in the book).
Blocks marked  -- @server ... -- @end  need a real ClickHouse server (users and roles,
system.query_log, clusters, Kafka, object storage, AI providers). They are skipped on chDB.
Blocks marked  -- @chdb  run only on chDB, and  -- @online  blocks read public datasets on the
internet (skip them with --offline). A statement after  -- @set name  saves its first value, which
later statements use as {{name}}. Statements after  -- @skip  are fragments or need editing first.
Run them against your own server with:  python run_all.py --server http://localhost:8123 --user lumen --password ...

Usage:
  python run_all.py                 # all chapters on chDB
  python run_all.py 4 9             # only chapters 4 and 9
  python run_all.py -v 5            # print each statement and its first result rows
"""
import argparse, glob, json, os, re, shutil, subprocess, sys, tempfile, time

HERE = os.path.dirname(os.path.abspath(__file__))


def split_sql(text):
    """Split a script into statements, respecting quotes and comments. Returns (statement, directives)."""
    out, cur, q, i, n = [], [], None, 0, len(text)
    while i < n:
        ch = text[i]
        if q:
            cur.append(ch)
            if ch == '\\' and i + 1 < n: cur.append(text[i + 1]); i += 2; continue
            if ch == q: q = None
            i += 1; continue
        if text.startswith('--', i):
            j = text.find('\n', i); j = n if j < 0 else j
            cur.append(text[i:j]); i = j; continue
        if text.startswith('/*', i):
            j = text.find('*/', i + 2); j = n if j < 0 else j + 2
            cur.append(text[i:j]); i = j; continue
        if ch in "'\"`": q = ch
        if ch == ';':
            out.append(''.join(cur)); cur = []; i += 1; continue
        cur.append(ch); i += 1
    out.append(''.join(cur))
    stmts = []
    for s in out:
        code = '\n'.join(l for l in s.split('\n') if not l.strip().startswith('--')).strip()
        dirs = re.findall(r'--\s*@(\w[\w-]*)\s*(.*)', s)
        stmts.append((code, dirs))
    return stmts


def expand(path, seen=()):
    text = open(path).read()
    def inc(m):
        p = os.path.join(HERE, m.group(1).strip())
        return expand(p, seen + (path,))
    return re.sub(r'(?m)^--\s*@include\s+(.+)$', inc, text)


def mark_blocks(text):
    """Return a list of (statement, directives, block). `-- @server` starts a block that needs a
    ClickHouse server, `-- @chdb` one that runs only on chDB, `-- @online` one that needs internet
    access; `-- @end` closes it. Directives apply to the statements that follow them."""
    res, block = [], None
    for code, dirs in split_sql(text):
        for name, _ in dirs:
            if name in ('server', 'chdb', 'online'): block = name
            elif name == 'end': block = None
        if code:
            res.append((code, dict(dirs), block))
    return res


class ChDB:
    def __init__(self):
        from chdb import session
        self.dir = tempfile.mkdtemp(prefix='lumen_')
        self.s = session.Session(self.dir)
        data = os.path.join(HERE, 'data')
        os.makedirs(data, exist_ok=True)
        os.chdir(data)  # files the labs read and write live in labs/data
        shutil.rmtree(os.path.join(data, 'lake'), ignore_errors=True)  # Chapter 18's Iceberg table starts fresh
    def run(self, sql, fmt='PrettyCompactMonoBlock'):
        return str(self.s.query(sql, fmt))
    def close(self):
        try: self.s.close()
        except Exception: pass
        shutil.rmtree(self.dir, ignore_errors=True)


class Server:
    def __init__(self, url, user, password):
        import clickhouse_connect
        from urllib.parse import urlparse
        u = urlparse(url)
        self.c = clickhouse_connect.get_client(host=u.hostname, port=u.port or 8123,
                                               secure=u.scheme == 'https', username=user, password=password)
    def run(self, sql, fmt=None):
        if fmt == 'TSV':
            rows = self.c.query(sql).result_rows
            return '\n'.join('\t'.join(map(str, r)) for r in rows)
        r = self.c.command(sql) if not re.match(r'\s*(SELECT|WITH|SHOW|DESCRIBE|EXPLAIN|CHECK)\b', sql, re.I) \
            else self.c.query(sql).result_rows[:10]
        return str(r)
    def close(self): pass


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('chapters', nargs='*', type=int)
    ap.add_argument('--server'); ap.add_argument('--user', default='default'); ap.add_argument('--password', default='')
    ap.add_argument('-v', '--verbose', action='store_true')
    ap.add_argument('--json', action='store_true', help=argparse.SUPPRESS)
    ap.add_argument('--offline', action='store_true', help='skip the steps that read public datasets on the internet')
    a = ap.parse_args()
    files = sorted(glob.glob(os.path.join(HERE, 'ch[0-9][0-9]-*.sql')))
    if a.chapters: files = [f for f in files if int(os.path.basename(f)[2:4]) in a.chapters]
    if not a.server and len(files) > 1:
        # chDB keeps one engine per process, so each chapter runs in its own process
        total = dict(ok=0, failed=0, skipped=0); out_all = []
        for f in files:
            args = [sys.executable, os.path.abspath(__file__), os.path.basename(f)[2:4].lstrip('0'), '--json']
            if a.verbose: args.append('-v')
            if a.offline: args.append('--offline')
            r = subprocess.run(args, capture_output=True, text=True)
            lines = r.stdout.rstrip().split('\n')
            try: res = json.loads(lines[-1])
            except Exception:
                print(r.stdout, r.stderr); res = dict(ok=0, failed=1, skipped=0); lines.append('')
            print('\n'.join(lines[:-1]), flush=True)
            for k in total: total[k] += res[k]
        print(f"\nTotal: {total['ok']} statements ran, {total['failed']} failed, {total['skipped']} not run here "
              f"(fragments, or steps that need a server, internet access or another tool)")
        sys.exit(1 if total['failed'] else 0)
    total = dict(ok=0, failed=0, skipped=0)
    failures = []
    for f in files:
        name = os.path.basename(f)
        eng = Server(a.server, a.user, a.password) if a.server else ChDB()
        ok = failed = skipped = 0; t0 = time.time(); saved = {}
        for sql, dirs, block in mark_blocks(expand(f)):
            if (block == 'server' and not a.server) or (block == 'chdb' and a.server) \
                    or (block == 'online' and a.offline) or 'skip' in dirs:
                skipped += 1; continue
            for k, v in saved.items(): sql = sql.replace('{{' + k + '}}', v)
            expect = dirs.get('expect-error')
            want = dirs.get('expect')
            try:
                for _ in range(int(dirs.get('repeat', '1').split()[0]) - 1):
                    eng.run(sql)
                tsv = want is not None or 'set' in dirs
                out = eng.run(sql, 'TSV') if tsv else eng.run(sql)
                got = out.strip().split('\n')[0].split('\t')[0] if tsv else None
                if 'set' in dirs: saved[dirs['set'].split()[0]] = got
                if expect: failed += 1; failures.append((name, sql, f'expected error {expect} but it ran'))
                elif want is not None and got != want.split()[0]:
                    failed += 1; failures.append((name, sql, f'expected {want.split()[0]} (printed in the book), got {got}'))
                else:
                    ok += 1
                    if a.verbose: print(sql, '\n', out[:1500], sep='')
            except Exception as e:
                msg = str(e).strip().split('\n')[0]
                if expect and expect in msg: ok += 1
                else: failed += 1; failures.append((name, sql, msg[:300]))
        eng.close()
        print(f'{name:58s} ran {ok:3d}  failed {failed:2d}  not run here {skipped:2d}  ({time.time() - t0:.1f}s)', flush=True)
        total['ok'] += ok; total['failed'] += failed; total['skipped'] += skipped
    for name, sql, msg in failures:
        print(f'\n--- {name}\n{sql[:400]}\n=> {msg}')
    if a.json:
        print(json.dumps(total)); sys.exit(0)
    print(f"\nTotal: {total['ok']} statements ran, {total['failed']} failed, {total['skipped']} not run here "
          f"(fragments, or steps that need a server, internet access or another tool)")
    sys.exit(1 if total['failed'] else 0)


if __name__ == '__main__':
    main()
