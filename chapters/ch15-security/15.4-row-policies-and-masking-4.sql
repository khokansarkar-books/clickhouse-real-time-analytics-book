-- Mastering ClickHouse, Chapter 15: Section 15.4 (Masking)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

-- ClickHouse Cloud
CREATE MASKING POLICY mask_rider_contact ON lumen.riders
    UPDATE email = concat('***@', domain(email)),
           phone = concat('*******', right(phone, 4))
    TO support_agent;
