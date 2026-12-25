-- Mastering ClickHouse, Chapter 11: Section 11.8 (Share resources fairly with workloads)
-- Listing as printed in the book. See labs/ for runnable versions and ERRATA.md for corrections.

CREATE RESOURCE cpu (MASTER THREAD, WORKER THREAD);

CREATE WORKLOAD all SETTINGS max_concurrent_threads = 32;
CREATE WORKLOAD dashboards IN all SETTINGS weight = 3;
CREATE WORKLOAD reports    IN all SETTINGS weight = 1;

ALTER USER dashboard_app SETTINGS workload = 'dashboards';
ALTER USER report_jobs   SETTINGS workload = 'reports';
