-- Mastering ClickHouse, Chapter 13: Section 13.3 (A first model)
-- A dbt model (Jinja and SQL), not plain SQL. See labs/ch13_dbt/.
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

-- models/marts/mart_city_daily.sql
{{ config(
    materialized = 'incremental',
    engine = 'MergeTree()',
    order_by = '(city, day)',
    partition_by = 'toYYYYMM(day)',
    incremental_strategy = 'delete+insert',
    unique_key = '(city, day)'
) }}

SELECT city, toDate(start_time) AS day, count() AS trips, sum(fare) AS revenue
FROM {{ ref('stg_trips') }}
{% if is_incremental() %}
WHERE start_time >= today() - 3
{% endif %}
GROUP BY city, day
