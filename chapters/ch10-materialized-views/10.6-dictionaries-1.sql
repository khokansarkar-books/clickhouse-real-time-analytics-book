-- Mastering ClickHouse, Chapter 10: Section 10.6 (Creating a dictionary)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

CREATE DICTIONARY vehicles_dict
(
    vehicle_id   String,
    model        String,
    home_city    String,
    battery_kwh  Float32
)
PRIMARY KEY vehicle_id
SOURCE(CLICKHOUSE(TABLE 'vehicles' DB 'lumen'))
LAYOUT(COMPLEX_KEY_HASHED())
LIFETIME(MIN 300 MAX 600);
