-- Mastering ClickHouse, Chapter 19: Lab: Multi-tenant partner analytics
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

CREATE QUOTA per_tenant KEYED BY client_key
    FOR INTERVAL 1 minute MAX queries = 20
    TO partner_api;
