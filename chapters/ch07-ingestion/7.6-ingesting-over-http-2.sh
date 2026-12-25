# Mastering ClickHouse, Chapter 7: Section 7.6 (Sending data to ClickHouse over HTTP)
# Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

$ gzip -c events.jsonl | curl -u lumen:lumen_dev_password \
    -H 'Content-Encoding: gzip' \
    'http://localhost:8123/?query=INSERT%20INTO%20lumen.app_events%20FORMAT%20JSONEachRow' \
    --data-binary @-
