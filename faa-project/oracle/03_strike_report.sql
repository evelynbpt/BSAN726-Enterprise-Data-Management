-- BSAN 726 | Group 1 | Oracle 19c
-- 3. Relational database: incident table
-- The central operational table uses INDEX_NR to identify each report. Species and date references enforce referential integrity when present.

-- STRIKE_REPORT
-- Stores incident conditions, costs, damage and other measures. TIME and TIME_OF_DAY are incident-level attributes, not date-level attributes.
CREATE TABLE STRIKE_REPORT (
    INDEX_NR               NUMBER PRIMARY KEY,
    SPECIESID              VARCHAR2(20),
    INCIDENT_DATE          DATE,
    PHASE_OF_FLIGHT        VARCHAR2(100),
    HEIGHT                 NUMBER,
    SPEED                  NUMBER,
    DISTANCE               NUMBER,
    SKY                    VARCHAR2(100),
    PRECIPITATION          VARCHAR2(100),
    AOS                    NUMBER,
    COST_REPAIRS_INFL_ADJ NUMBER(12, 2),
    DAMAGE_LEVEL           VARCHAR2(100),
    REMARKS                CLOB,
     REMAINS_COLLECTED     NUMBER,
     WARNED                VARCHAR2(50),
     NUM_SEEN              VARCHAR2(50),
     NUM_STRUCK            VARCHAR2(50),
     SPECIES_SIZE          VARCHAR2(50),
     NR_INJURIES           VARCHAR2(50),
     NR_FATALITIES         VARCHAR2(50),
     PERSON                VARCHAR2(200),
     INCIDENT_TIME         VARCHAR2(50),
     TIME_OF_DAY           VARCHAR2(50),
     AIRCRAFT              VARCHAR(200),
     CONSTRAINT FK_STRIKE_SPECIES
         FOREIGN KEY (SPECIESID) REFERENCES SPECIES (SPECIESID),
     CONSTRAINT FK_STRIKE_DATE
         FOREIGN KEY (INCIDENT_DATE)
         REFERENCES INCIDENT_DATE_DIM (INCIDENT_DATE)
);
