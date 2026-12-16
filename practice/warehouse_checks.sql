-- Adapted from my sales warehouse checks. All amounts are fictional.
WITH source_sales AS (
    SELECT 1 AS sale_id, 125 AS total_amount
    UNION ALL SELECT 2, 75
), fact_sales AS (
    SELECT 1 AS sale_id, 125 AS total_amount, 10 AS customer_key,
           30 AS product_key, 20261001 AS date_key
    UNION ALL SELECT 2, 75, 11, NULL, 20261002
)
SELECT 'Source' AS stage, COUNT(*) AS row_count,
       SUM(total_amount) AS revenue, NULL AS rows_missing_keys
FROM source_sales
UNION ALL
SELECT 'Warehouse', COUNT(*), SUM(total_amount),
       COUNT(CASE WHEN customer_key IS NULL OR product_key IS NULL
                       OR date_key IS NULL THEN 1 END)
FROM fact_sales;
