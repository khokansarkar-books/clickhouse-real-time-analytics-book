-- Mastering ClickHouse, Chapter 19: Lab: Multi-tenant partner analytics
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

CREATE USER partner_api IDENTIFIED WITH sha256_password BY 'Api-Lab-Passw0rd!';
GRANT SELECT ON lumen.partner_events TO partner_api;

CREATE ROW POLICY tenant_only ON lumen.partner_events FOR SELECT
    USING tenant_id = toUInt32(getSetting('SQL_tenant_id')) TO partner_api;
CREATE ROW POLICY others_all ON lumen.partner_events FOR SELECT
    USING 1 TO ALL EXCEPT partner_api;
