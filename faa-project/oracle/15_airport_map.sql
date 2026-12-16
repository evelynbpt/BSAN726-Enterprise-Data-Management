-- BSAN 726 | Group 1 | Oracle 19c
-- 15. Proof of concept: geography
-- Question: Where are wildlife strikes reported most often? Group by airport ID as well as name and coordinates to avoid combining distinct airports with the same name. The version below consolidates our earlier map queries.

-- Airport map export
-- Use 2016–2024, the complete calendar years. Coordinate checks exclude NULL and out-of-range coordinates; airport coordinates are not necessarily exact strike locations.
SELECT A.AIRPORT_ID, A.AIRPORT_NAME, A.STATE, A.FAA_REGION,
    A.AIRPORT_LATITUDE, A.AIRPORT_LONGITUDE, D.INCIDENT_YEAR,
    SUM(F.STRIKE_COUNT) AS TOTAL_STRIKES,
    SUM(F.REPAIR_COST) AS TOTAL_KNOWN_REPAIR_COST,
    COUNT(F.REPAIR_COST) AS KNOWN_COST_RECORDS
FROM FACT_STRIKE F
JOIN DIM_AIRPORT A ON F.AIRPORT_KEY = A.AIRPORT_KEY
JOIN DIM_DATE D ON F.DATE_KEY = D.DATE_KEY
WHERE D.INCIDENT_YEAR BETWEEN 2016 AND 2024
    AND A.AIRPORT_LATITUDE BETWEEN -90 AND 90
    AND A.AIRPORT_LONGITUDE BETWEEN -180 AND 180
GROUP BY A.AIRPORT_ID, A.AIRPORT_NAME, A.STATE, A.FAA_REGION,
    A.AIRPORT_LATITUDE, A.AIRPORT_LONGITUDE, D.INCIDENT_YEAR
ORDER BY TOTAL_STRIKES DESC;
-- Export as CSV from Query Result → Download. In Tableau, put AVG(AIRPORT_LONGITUDE) on Columns, AVG(AIRPORT_LATITUDE) on Rows, AIRPORT_ID on Detail, SUM(TOTAL_STRIKES) on Size and Color, and AIRPORT_NAME on Tooltip. Use Circle marks. Filter by year as needed. The geographic chart created earlier from export.csv is a static chart, not a native Tableau workbook.

-- Top ten airports
-- Rank by reported incident volume, not risk per flight.
SELECT A.AIRPORT_ID,A.AIRPORT_NAME,A.STATE,
    SUM(F.STRIKE_COUNT) AS TOTAL_STRIKES
FROM FACT_STRIKE F JOIN DIM_AIRPORT A ON F.AIRPORT_KEY=A.AIRPORT_KEY
JOIN DIM_DATE D ON F.DATE_KEY=D.DATE_KEY
WHERE D.INCIDENT_YEAR BETWEEN 2016 AND 2024
GROUP BY A.AIRPORT_ID,A.AIRPORT_NAME,A.STATE
ORDER BY TOTAL_STRIKES DESC FETCH FIRST 10 ROWS ONLY;
