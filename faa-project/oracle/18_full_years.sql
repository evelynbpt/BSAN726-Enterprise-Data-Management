-- Additional comparison restricted to complete calendar years.
WITH yearly AS (
    SELECT d.incident_year AS yr, SUM(f.strike_count) AS reports
    FROM fact_strike f JOIN dim_date d ON d.date_key = f.date_key
    WHERE d.incident_year BETWEEN 2016 AND 2024
    GROUP BY d.incident_year
)
SELECT a.yr, a.reports, b.reports AS prior_reports,
       ROUND(100 * (a.reports - b.reports) / NULLIF(b.reports, 0), 2) AS change_pct
FROM yearly a LEFT JOIN yearly b ON b.yr = a.yr - 1
ORDER BY a.yr;
