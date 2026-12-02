-- Day 3 load checks: off_india_snacks_raw
-- Source: Open Food Facts, India + Snacks, downloaded 30 Nov 2026
-- Run date: 2 Dec 2026 | All passed

-- 1. Row count matches the downloaded file (expect 3,393)
SELECT COUNT(*) AS total_rows
FROM workspace.product_data_health.off_india_snacks_raw;

-- 2. Barcodes kept their leading zeros (expect 133)
SELECT COUNT(*) AS codes_starting_with_zero
FROM workspace.product_data_health.off_india_snacks_raw
WHERE code LIKE '0%';

-- 3. No broken rows from line breaks inside text (expect 0)
SELECT COUNT(*) AS bad_code_rows
FROM workspace.product_data_health.off_india_snacks_raw
WHERE code IS NULL OR code NOT RLIKE '^[0-9]+$';

-- Load notes:
-- * All columns loaded as STRING (auto type detection off) -> see PDHC-18
-- * "Rows span multiple lines" on: 139 ingredient cells contain line breaks;
--   without it the load produced 3,718 rows instead of 3,393
