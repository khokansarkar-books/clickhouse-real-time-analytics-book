#!/usr/bin/env python3
"""Check that every listing in chapters/ and every config file in this repository parses.

SQL is parsed by ClickHouse itself (chDB's formatQuery), Python with ast, YAML, JSON and XML with
their parsers, and shell listings with bash -n. Listings marked as fragments or placeholders in
their header are reported but not parsed.  Usage: python tools/check_listings.py
"""
import ast, glob, json, os, re, subprocess, sys, xml.dom.minidom
import yaml, chdb

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, 'labs'))
from run_all import split_sql  # noqa: E402

SKIP = re.compile(r'^(--|#) (Fragment|Fragments|Partly a fragment|Contains a placeholder|A dbt model)', re.M)


def check(path):
    text = open(path).read()
    if SKIP.search(text):
        return 'skipped'
    ext = path.rsplit('.', 1)[-1]
    if ext == 'sql':
        for stmt, _ in split_sql(text):
            if stmt:
                chdb.query("SELECT formatQuery('" + stmt.replace('\\', '\\\\').replace("'", "\\'") + "')", 'Null')
    elif ext == 'py':
        ast.parse(text)
    elif ext in ('yaml', 'yml'):
        list(yaml.safe_load_all(text))
    elif ext == 'json':
        json.loads(text)
    elif ext == 'xml':
        xml.dom.minidom.parseString(text)
    elif ext == 'sh':
        r = subprocess.run(['bash', '-n'], input=text, text=True, capture_output=True)
        if r.returncode:
            raise ValueError(r.stderr.strip())
    return 'ok'


def main():
    files = sorted(glob.glob(os.path.join(ROOT, 'chapters', '*', '*.*')))
    files += sorted(glob.glob(os.path.join(ROOT, 'labs', '*.py')))
    files += sorted(f for pat in ('docker/**/*.yml', 'docker/**/*.xml', 'labs/**/*.yml', 'labs/**/*.yaml')
                    for f in glob.glob(os.path.join(ROOT, pat), recursive=True))
    counts, bad = {'ok': 0, 'skipped': 0}, []
    for f in files:
        try:
            counts[check(f)] += 1
        except Exception as e:  # noqa: BLE001
            bad.append((os.path.relpath(f, ROOT), str(e).split('\n')[0][:200]))
    for f, e in bad:
        print(f'FAIL {f}: {e}')
    print(f"{counts['ok']} files parse, {counts['skipped']} fragments or placeholders not parsed, {len(bad)} failed")
    sys.exit(1 if bad else 0)


if __name__ == '__main__':
    main()
