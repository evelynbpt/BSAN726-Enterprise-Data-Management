-- SQLite demonstration inspired by our FAA wildlife strike group project.
-- Fictional records only. Each report has one ID. Costs are in adjusted USD.
DROP TABLE IF EXISTS temp.strike_demo;
CREATE TEMP TABLE strike_demo (
    report_id INTEGER PRIMARY KEY,
    incident_date TEXT NOT NULL,
    species TEXT,
    repair_cost_usd REAL CHECK (repair_cost_usd >= 0)
);
INSERT INTO strike_demo VALUES
(1,'2019-07-01','Canada goose',6000),
(2,'2019-07-05','Canada goose',0),
(3,'2019-09-08','Turkey vulture',12000),
(4,'2020-07-09','Canada goose',NULL),
(5,'2020-07-11','Great blue heron',NULL),
(6,'2020-09-05',NULL,400),
(7,'2021-07-18','Turkey vulture',3000);

-- Keep unknown costs in the report count. A recorded zero counts as known.
SELECT COALESCE(species,'Unidentified') AS species_group,
       COUNT(*) AS reports,
       COUNT(repair_cost_usd) AS reports_with_cost,
       ROUND(100.0 * COUNT(repair_cost_usd) / COUNT(*),1) AS pct_with_cost,
       SUM(repair_cost_usd) AS known_cost_usd,
       ROUND(AVG(repair_cost_usd),2) AS mean_known_cost_usd
FROM strike_demo
GROUP BY COALESCE(species,'Unidentified')
ORDER BY known_cost_usd DESC;

-- Example of comparing the same month across years. These are counts.
SELECT substr(incident_date,1,4) AS report_year, COUNT(*) AS july_reports
FROM strike_demo
WHERE substr(incident_date,6,2) = '07'
GROUP BY substr(incident_date,1,4)
ORDER BY report_year;
