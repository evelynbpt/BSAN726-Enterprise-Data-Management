-- BSAN 726 | Group 1 | Oracle 19c
-- 2. Relational database: parent tables

-- Species: one row per species ID
-- Stores species labels and out-of-range flag.
CREATE TABLE SPECIES (
    SPECIESID              VARCHAR2(20) PRIMARY KEY,
    SPECIES                VARCHAR2(200),
    OUT_OF_RANGE_SPECIES   NUMBER
);

-- Airport: one row per airport ID
-- Stores geographic attributes for mapping.
CREATE TABLE AIRPORT (
    AIRPORTID          VARCHAR2(20) PRIMARY KEY,
    AIRPORT            VARCHAR2(200),
    AIRPORT_LATITUDE   NUMBER(9, 6),
    AIRPORT_LONGITUDE NUMBER(9, 6),
    STATE              VARCHAR2(50),
    FAAREGION          VARCHAR2(50)
);

-- Operator: one row per operator ID
-- Stores operator labels; aircraft is not populated by the original load.
CREATE TABLE OPERATOR (
    OPID      VARCHAR2(20) PRIMARY KEY,
    OPERATOR VARCHAR2(200),
    AIRCRAFT VARCHAR2(200)
);

-- Date: one row per calendar date
-- Separates calendar attributes from incident-specific time.
CREATE TABLE INCIDENT_DATE_DIM (
    INCIDENT_DATE   DATE PRIMARY KEY,
    INCIDENT_MONTH NUMBER(2),
    INCIDENT_YEAR NUMBER(4)
);
