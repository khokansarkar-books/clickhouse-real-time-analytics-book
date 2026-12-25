-- Mastering ClickHouse, Chapter 17: Lab: Semantic search and an agent for Lumen Rides feedback
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

CREATE SETTINGS PROFILE agent_limits
    SETTINGS readonly = 2,
             max_execution_time = 30 MAX 60,
             max_result_rows = 10000 MAX 10000;

CREATE USER agent IDENTIFIED WITH sha256_password BY 'Agent-Lab-Passw0rd!'
    SETTINGS PROFILE agent_limits;
GRANT SELECT ON lumen.* TO agent;
