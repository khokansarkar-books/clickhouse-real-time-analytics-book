# Mastering ClickHouse, Chapter 3: Section 3.7 (Python with clickhouse-connect)
# Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

client.query(
    "SELECT count() FROM trips WHERE city = {city:String}",
    parameters={"city": user_city},
)
