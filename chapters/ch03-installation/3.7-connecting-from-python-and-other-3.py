# Mastering ClickHouse, Chapter 3: Section 3.7 (Python with clickhouse-connect)
# Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

# Query straight into a pandas DataFrame
df = client.query_df("SELECT * FROM trips WHERE city = 'Pune' LIMIT 100000")

# Insert a DataFrame into a table
client.insert_df("trips", df)
