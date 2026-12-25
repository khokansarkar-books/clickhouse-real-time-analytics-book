-- Mastering ClickHouse, Chapter 4: Section 4.8
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

SELECT payload.rider.id, payload.vehicle, payload.battery
FROM app_events
WHERE event_type = 'unlock';
