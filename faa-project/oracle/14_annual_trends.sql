-- BSAN 726 | Group 1 | Oracle 19c
-- 14. Proof of concept: COVID-19
-- As in the guide, these queries include partial 2025. For comparable years use 18_full_years.sql.
-- Question: How did reported wildlife strikes change before, during and after COVID-19? Join the date dimension to the fact table, aggregate by year, and compare previous years using LAG.

-- Annual counts
-- The actual Oracle output confirmed the annual totals.
SELECT D.INCIDENT_YEAR, SUM(F.STRIKE_COUNT) AS TOTAL_STRIKES
FROM FACT_STRIKE F JOIN DIM_DATE D ON F.DATE_KEY = D.DATE_KEY
GROUP BY D.INCIDENT_YEAR ORDER BY D.INCIDENT_YEAR;

-- Year-over-year change
-- NULLIF protects against division by zero. The first year has no prior year. Do not interpret incomplete 2025 as a full-year comparison.
WITH ANNUAL_STRIKES AS (
    SELECT D.INCIDENT_YEAR, SUM(F.STRIKE_COUNT) AS TOTAL_STRIKES
    FROM FACT_STRIKE F JOIN DIM_DATE D ON F.DATE_KEY = D.DATE_KEY
    GROUP BY D.INCIDENT_YEAR
)
SELECT INCIDENT_YEAR, TOTAL_STRIKES,
    LAG(TOTAL_STRIKES) OVER (ORDER BY INCIDENT_YEAR) AS PREVIOUS_YEAR_STRIKES,
    ROUND(100 * (TOTAL_STRIKES - LAG(TOTAL_STRIKES) OVER
        (ORDER BY INCIDENT_YEAR)) / NULLIF(LAG(TOTAL_STRIKES) OVER
        (ORDER BY INCIDENT_YEAR),0),2) AS YOY_GROWTH_PCT
FROM ANNUAL_STRIKES ORDER BY INCIDENT_YEAR;

-- Coverage
-- 2025 ends August 18, with 195 distinct report dates. Exclude it from annual comparisons.
SELECT INCIDENT_YEAR, MIN(INCIDENT_DATE) AS FIRST_DATE,
    MAX(INCIDENT_DATE) AS LAST_DATE, COUNT(*) AS DAYS_WITH_REPORTS
FROM DIM_DATE GROUP BY INCIDENT_YEAR ORDER BY INCIDENT_YEAR;
-- Verified findings: 17,352 reports in 2019; 11,627 in 2020 (−32.99%); 22,362 in 2024 (+28.87% versus 2019). These are reported counts, not strike probability per flight.
