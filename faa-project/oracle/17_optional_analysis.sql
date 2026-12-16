-- BSAN 726 | Group 1 | Oracle 19c
-- 17. Optional analysis and design comparison
-- The star schema was implemented. The snowflake alternative was not implemented or benchmarked, per our decision to focus on presentation comparison.

-- Flight phase frequency
-- LEFT JOIN retains unknown phases. This measures frequency, not risk per flight phase.
SELECT NVL(P.PHASE_OF_FLIGHT,'Unknown') AS FLIGHT_PHASE,
    SUM(F.STRIKE_COUNT) AS TOTAL_STRIKES
FROM FACT_STRIKE F LEFT JOIN DIM_FLIGHT_PHASE P ON F.PHASE_KEY=P.PHASE_KEY
JOIN DIM_DATE D ON F.DATE_KEY=D.DATE_KEY
WHERE D.INCIDENT_YEAR BETWEEN 2016 AND 2024
GROUP BY NVL(P.PHASE_OF_FLIGHT,'Unknown') ORDER BY TOTAL_STRIKES DESC;

-- Geographic redundancy diagnostic
-- Optional read-only query to count repeated state and region values; not a storage benchmark.
SELECT COUNT(*) AS AIRPORT_RECORDS, COUNT(STATE) AS NON_NULL_STATE_VALUES,
    COUNT(DISTINCT STATE) AS UNIQUE_STATES,
    COUNT(FAA_REGION) AS NON_NULL_REGION_VALUES,
    COUNT(DISTINCT FAA_REGION) AS UNIQUE_REGIONS,
    COUNT(STATE)-COUNT(DISTINCT STATE) AS REPEATED_STATE_VALUES,
    COUNT(FAA_REGION)-COUNT(DISTINCT FAA_REGION) AS REPEATED_REGION_VALUES
FROM DIM_AIRPORT;

-- Star vs. snowflake example
-- Star: one join for state and region
SELECT A.STATE,A.FAA_REGION,SUM(F.STRIKE_COUNT) AS TOTAL_STRIKES
FROM FACT_STRIKE F JOIN DIM_AIRPORT A ON F.AIRPORT_KEY=A.AIRPORT_KEY
GROUP BY A.STATE,A.FAA_REGION;
