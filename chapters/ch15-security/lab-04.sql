-- Mastering ClickHouse, Chapter 15: Lab: Secure the Lumen Rides warehouse
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

CREATE USER maria IDENTIFIED WITH sha256_password BY 'Maria-Lab-Passw0rd!';
GRANT analyst TO maria;

CREATE USER lea IDENTIFIED WITH sha256_password BY 'Lea-Lab-Passw0rd!'
    SETTINGS SQL_cities = 'Paris' CONST;
GRANT city_ops TO lea;

CREATE USER tom IDENTIFIED WITH sha256_password BY 'Tom-Lab-Passw0rd!'
    SETTINGS SQL_cities = 'Berlin' CONST;
GRANT city_ops TO tom;
