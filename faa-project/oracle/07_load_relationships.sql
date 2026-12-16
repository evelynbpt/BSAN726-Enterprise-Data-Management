-- BSAN 726 | Group 1 | Oracle 19c
-- 7. Load relationships and verify
-- Populate both associative tables after the parent and strike tables exist. COMMIT saves successful inserts.

-- Airport and operator relationships
-- DISTINCT removes duplicate pairs; missing IDs are excluded from these bridge tables.
INSERT INTO STRIKE_REPORTED_AT (AIRPORTID, INDEX_ID)
SELECT DISTINCT TRIM(AIRPORT_ID), INDEX_NR
FROM FAA2025_RAW
WHERE TRIM(AIRPORT_ID) IS NOT NULL;

INSERT INTO OPERATOR_FLIES_AT (OPID, AIRPORTID)
SELECT DISTINCT TRIM(OPID), TRIM(AIRPORT_ID)
FROM FAA2025_RAW
WHERE TRIM(OPID) IS NOT NULL
  AND TRIM(AIRPORT_ID) IS NOT NULL;
COMMIT;

-- Validate all seven tables
-- Raw and strike reports should both contain 155,457 rows. Species and airport counts observed: 859 and 1,888.
SELECT 'FAA2025_RAW' AS table_name, COUNT(*) AS row_count FROM FAA2025_RAW
UNION ALL
SELECT 'SPECIES' AS table_name, COUNT(*) AS row_count FROM SPECIES
UNION ALL
SELECT 'AIRPORT' AS table_name, COUNT(*) AS row_count FROM AIRPORT
UNION ALL
SELECT 'OPERATOR' AS table_name, COUNT(*) AS row_count FROM OPERATOR
UNION ALL
SELECT 'INCIDENT_DATE_DIM' AS table_name, COUNT(*) AS row_count FROM INCIDENT_DATE_DIM
UNION ALL
SELECT 'STRIKE_REPORT' AS table_name, COUNT(*) AS row_count FROM STRIKE_REPORT
UNION ALL
SELECT 'STRIKE_REPORTED_AT' AS table_name, COUNT(*) AS row_count FROM STRIKE_REPORTED_AT
UNION ALL
SELECT 'OPERATOR_FLIES_AT' AS table_name, COUNT(*) AS row_count FROM OPERATOR_FLIES_AT;

-- Inspect data
-- Use FETCH FIRST to preview rows without returning the entire table.
SELECT * FROM SPECIES FETCH FIRST 10 ROWS ONLY;
SELECT * FROM AIRPORT FETCH FIRST 10 ROWS ONLY;
SELECT * FROM STRIKE_REPORT FETCH FIRST 10 ROWS ONLY;
