-- BSAN 726 | Group 1 | Oracle 19c
-- 8. Data warehouse: date dimension
-- Our new contribution begins here. Star schema = one fact table and six directly related dimensions. Identity keys are generated automatically by Oracle, while the source business keys remain unique.

-- Create DIM_DATE
-- Adds day, quarter and season for historical analysis.
CREATE TABLE DIM_DATE (
    DATE_KEY NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    INCIDENT_DATE DATE NOT NULL UNIQUE,
    DAY_OF_WEEK VARCHAR2(15), INCIDENT_MONTH NUMBER(2),
    INCIDENT_QUARTER NUMBER(1), INCIDENT_YEAR NUMBER(4),
    SEASON VARCHAR2(20)
);

-- Load DIM_DATE
-- Derive calendar attributes from the existing relational date table. Seasons use Northern Hemisphere meteorological groupings.
INSERT INTO DIM_DATE (INCIDENT_DATE, DAY_OF_WEEK, INCIDENT_MONTH,
    INCIDENT_QUARTER, INCIDENT_YEAR, SEASON)
SELECT INCIDENT_DATE,
    TO_CHAR(INCIDENT_DATE, 'FMDay', 'NLS_DATE_LANGUAGE=ENGLISH'),
    INCIDENT_MONTH, TO_NUMBER(TO_CHAR(INCIDENT_DATE, 'Q')),
    INCIDENT_YEAR,
    CASE WHEN INCIDENT_MONTH IN (12,1,2) THEN 'Winter'
         WHEN INCIDENT_MONTH IN (3,4,5) THEN 'Spring'
         WHEN INCIDENT_MONTH IN (6,7,8) THEN 'Summer'
         WHEN INCIDENT_MONTH IN (9,10,11) THEN 'Fall' END
FROM INCIDENT_DATE_DIM;
COMMIT;
SELECT * FROM DIM_DATE ORDER BY INCIDENT_DATE FETCH FIRST 10 ROWS ONLY;
SELECT 'INCIDENT_DATE_DIM' AS table_name, COUNT(*) AS row_count
FROM INCIDENT_DATE_DIM UNION ALL SELECT 'DIM_DATE', COUNT(*) FROM DIM_DATE;
