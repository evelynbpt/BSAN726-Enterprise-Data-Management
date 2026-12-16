-- BSAN 726 | Group 1 | Oracle 19c
-- 6. Load incident records
-- Use the corrected version below. Our imported file used SIZE instead of SIZE_RW and TIME was TIMESTAMP(6). The destination table is unchanged.

-- Check source column
-- Use this if Oracle reports an invalid identifier.
SELECT column_name, data_type FROM user_tab_columns
WHERE table_name = 'FAA2025_RAW' AND column_name LIKE '%SIZE%';

-- Load STRIKE_REPORT
-- TO_CHAR explicitly preserves the clock time; the report ID remains the primary key. Do not run the older failed INSERT again.
INSERT INTO STRIKE_REPORT (
    INDEX_NR, SPECIESID, INCIDENT_DATE, PHASE_OF_FLIGHT,
    HEIGHT, SPEED, DISTANCE, SKY, PRECIPITATION, AOS,
    COST_REPAIRS_INFL_ADJ, DAMAGE_LEVEL, REMARKS,
    REMAINS_COLLECTED, WARNED, NUM_SEEN, NUM_STRUCK,
    SPECIES_SIZE, NR_INJURIES, NR_FATALITIES, PERSON,
    INCIDENT_TIME, TIME_OF_DAY, AIRCRAFT
)
SELECT r.INDEX_NR,
       TRIM(r.SPECIES_ID),
       TRUNC(r.INCIDENT_DATE),
       r.PHASE_OF_FLIGHT,
       r.HEIGHT,
       r.SPEED,
       r.DISTANCE,
       r.SKY,
       r.PRECIPITATION,
       r.AOS,
       r.COST_REPAIRS_INFL_ADJ,
       r.DAMAGE_LEVEL,
       r.REMARKS,
       r.REMAINS_COLLECTED,
       r.WARNED,
       TRIM(r.NUM_SEEN),
       TRIM(r.NUM_STRUCK),
       r."SIZE",
       TRIM(r.NR_INJURIES),
       TRIM(r.NR_FATALITIES),
       r.PERSON,
       TO_CHAR(r."TIME", 'HH24:MI:SS'),
       r.TIME_OF_DAY,
       r.AIRCRAFT
FROM FAA2025_RAW r;
