-- Mastering ClickHouse, Chapter 15: Section 15.2
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

CREATE USER maria
    IDENTIFIED WITH bcrypt_password BY 'a-long-unique-passphrase'
    HOST IP '10.20.0.0/16';

GRANT analyst TO maria;   -- the analyst role is created in Section 15.3
