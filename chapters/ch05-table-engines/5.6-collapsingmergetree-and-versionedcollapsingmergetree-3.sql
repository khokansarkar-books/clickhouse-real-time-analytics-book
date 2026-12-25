-- Mastering ClickHouse, Chapter 5: Section 5.6 (An example: rides in progress)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

INSERT INTO ride_progress VALUES
    (5001, 'Pune', 0,    0.00, -1),
    (5001, 'Pune', 1450, 1.80,  1);
