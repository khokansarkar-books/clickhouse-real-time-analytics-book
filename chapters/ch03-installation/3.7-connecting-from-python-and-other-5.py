# Mastering ClickHouse, Chapter 3: Section 3.7 (chDB: ClickHouse inside Python)
# Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

import chdb
print(chdb.query("SELECT count() FROM file('trips.parquet')", "Pretty"))
