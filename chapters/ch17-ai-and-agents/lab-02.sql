-- Mastering ClickHouse, Chapter 17: Lab: Semantic search and an agent for Lumen Rides feedback
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

INSERT INTO lumen.feedback (feedback_id, rider_id, city, created_at, text)
SELECT number, (number * 7919) % 2000000,
       ['Berlin', 'Paris', 'Austin', 'Lisbon'][number % 4 + 1],
       now() - toIntervalMinute(number * 17),
       [
         'The scooter battery died halfway through my ride',
         'I was charged twice for the same trip',
         'The app would not unlock the bike at the station',
         'Brakes felt weak going downhill, please check vehicle',
         'Great ride, smooth and quick, thank you',
         'Refund still not received after five days',
         'Map showed scooters nearby but none were there',
         'Helmet lock was broken on the e-bike'
       ][number % 8 + 1] || ' (ticket ' || toString(number) || ')'
FROM numbers(2000);
