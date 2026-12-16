-- BSAN 726 | Group 1 | Oracle 19c
-- 1. Import and inspect the source
-- Import CSV first. If already named FAA2025_RAW, skip the FAA2025_2 checks.
-- Uncomment the rename only after checking both names. Run the RAW checks afterward.

-- Inspect and rename
-- Read-only checks first; ALTER TABLE changes the table name, not its data.
SELECT table_name FROM user_tables ORDER BY table_name;
SELECT COUNT(*) FROM FAA2025_2;
SELECT * FROM FAA2025_2 FETCH FIRST 5 ROWS ONLY;
SELECT column_id, column_name, data_type, data_length
FROM user_tab_columns WHERE table_name = 'FAA2025_2'
ORDER BY column_id;
-- Only if FAA2025_RAW does not exist:
-- ALTER TABLE FAA2025_2 RENAME TO FAA2025_RAW;
SELECT COUNT(*) FROM FAA2025_RAW;
SELECT COUNT(*) AS total_rows, COUNT(index_nr) AS non_null_ids,
       COUNT(DISTINCT index_nr) AS unique_ids
FROM FAA2025_RAW;
-- Workflow: raw table → seven relational tables → six dimensions + fact → SQL business queries → CSV export → Tableau. The snowflake design is conceptual only.
