-- BSAN 726 | Group 1 | Oracle 19c
-- 13. Warehouse validation
-- Check preservation of the imported reports and measures. Equal row counts alone do not prove every source field matches. Eight rejected import records are outside the validation population.

-- Count and grain
-- All three table counts and all three grain metrics should be 155,457.
SELECT 'FAA2025_RAW' AS table_name, COUNT(*) AS row_count FROM FAA2025_RAW
UNION ALL
SELECT 'STRIKE_REPORT' AS table_name, COUNT(*) AS row_count FROM STRIKE_REPORT
UNION ALL
SELECT 'FACT_STRIKE' AS table_name, COUNT(*) AS row_count FROM FACT_STRIKE;
SELECT COUNT(*) AS TOTAL_ROWS, COUNT(DISTINCT INDEX_NR) AS UNIQUE_REPORTS,
    SUM(STRIKE_COUNT) AS TOTAL_STRIKES FROM FACT_STRIKE;

-- Missing dimension keys
-- Missing keys are expected for incomplete records; record the actual counts.
SELECT
    COUNT(*) - COUNT(DATE_KEY) AS MISSING_DATE,
    COUNT(*) - COUNT(AIRPORT_KEY) AS MISSING_AIRPORT,
    COUNT(*) - COUNT(SPECIES_KEY) AS MISSING_SPECIES,
    COUNT(*) - COUNT(OPERATOR_KEY) AS MISSING_OPERATOR,
    COUNT(*) - COUNT(AIRCRAFT_KEY) AS MISSING_AIRCRAFT,
    COUNT(*) - COUNT(PHASE_KEY) AS MISSING_PHASE
FROM FACT_STRIKE;

-- Financial and operational reconciliation
-- Both rows should match for sums and non-null counts.
SELECT 'STRIKE_REPORT' AS table_name,
    SUM(COST_REPAIRS_INFL_ADJ) AS total_repair_cost,
    COUNT(COST_REPAIRS_INFL_ADJ) AS known_cost_records,
    SUM(AOS) AS total_downtime, COUNT(AOS) AS known_downtime_records
FROM STRIKE_REPORT
UNION ALL
SELECT 'FACT_STRIKE', SUM(REPAIR_COST), COUNT(REPAIR_COST),
    SUM(AIRCRAFT_DOWNTIME), COUNT(AIRCRAFT_DOWNTIME) FROM FACT_STRIKE;

-- Numeric conversions
-- Compare valid numeric source counts with warehouse counts.
SELECT COUNT(NR_INJURIES) AS original_injury_records,
    COUNT(CASE WHEN REGEXP_LIKE(TRIM(NR_INJURIES),'^[0-9]+$') THEN 1 END)
        AS valid_injury_records,
    COUNT(NR_FATALITIES) AS original_fatality_records,
    COUNT(CASE WHEN REGEXP_LIKE(TRIM(NR_FATALITIES),'^[0-9]+$') THEN 1 END)
        AS valid_fatality_records FROM STRIKE_REPORT;
SELECT COUNT(NR_INJURIES) AS dw_injury_records,
    COUNT(NR_FATALITIES) AS dw_fatality_records FROM FACT_STRIKE;
