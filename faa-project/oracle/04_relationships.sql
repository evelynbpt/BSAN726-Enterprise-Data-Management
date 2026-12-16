-- BSAN 726 | Group 1 | Oracle 19c
-- 4. Relational database: relationships
-- The two associative tables preserve the teammate’s original design.

-- STRIKE_REPORTED_AT
-- Links airport IDs to report IDs. Composite primary key prevents repeating the same pair.
CREATE TABLE STRIKE_REPORTED_AT (
    AIRPORTID VARCHAR2(20) NOT NULL,
    INDEX_ID   NUMBER NOT NULL,
     CONSTRAINT PK_STRIKE_REPORTED_AT
         PRIMARY KEY (AIRPORTID, INDEX_ID),
     CONSTRAINT FK_SRA_AIRPORT
         FOREIGN KEY (AIRPORTID) REFERENCES AIRPORT (AIRPORTID),
     CONSTRAINT FK_SRA_STRIKE
         FOREIGN KEY (INDEX_ID) REFERENCES STRIKE_REPORT (INDEX_NR)
);

-- OPERATOR_FLIES_AT
-- Links operators to airports observed in strike reports; it does not represent all actual routes or identify the operator of a specific strike.
CREATE TABLE OPERATOR_FLIES_AT (
    OPID       VARCHAR2(20) NOT NULL,
    AIRPORTID VARCHAR2(20) NOT NULL,
     CONSTRAINT PK_OPERATOR_FLIES_AT
         PRIMARY KEY (OPID, AIRPORTID),
     CONSTRAINT FK_OFA_OPERATOR
         FOREIGN KEY (OPID) REFERENCES OPERATOR (OPID),
     CONSTRAINT FK_OFA_AIRPORT
         FOREIGN KEY (AIRPORTID) REFERENCES AIRPORT (AIRPORTID)
);

-- Verify structure
-- Expect seven target tables plus the raw table.
SELECT table_name FROM user_tables ORDER BY table_name;
