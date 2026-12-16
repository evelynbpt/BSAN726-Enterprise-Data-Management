-- Oracle Sales History (SH) | Worked examples from the study guide
-- Requires read access to the SH sample schema. Run one SELECT or WITH statement at a time.

-- 01. List customers in Barcelona with full names.
SELECT cust_first_name || ' ' || cust_last_name AS full_name,
       cust_city
FROM SH.CUSTOMERS
WHERE cust_city = 'Barcelona';

-- 02. Find customers born from 1960 to 1970.
SELECT cust_id, cust_year_of_birth
FROM SH.CUSTOMERS
WHERE cust_year_of_birth BETWEEN 1960 AND 1970;

-- 03. Promotions starting in March 1999.
SELECT promo_id, promo_name, promo_begin_date
FROM SH.PROMOTIONS
WHERE promo_begin_date >= DATE '1999-03-01'
  AND promo_begin_date < DATE '1999-04-01'
ORDER BY promo_begin_date DESC;

-- 04. Count expensive products in each category, keeping categories with at least two.
SELECT prod_category, COUNT(*) AS product_count
FROM SH.PRODUCTS
WHERE prod_list_price > 500
GROUP BY prod_category
HAVING COUNT(*) >= 2;

-- 05. Total amount and quantity per customer.
SELECT cust_id, ROUND(SUM(amount_sold), 2) AS total_sales,
       SUM(quantity_sold) AS total_qty
FROM SH.SALES
GROUP BY cust_id;

-- 06. Total sales per country, largest first.
SELECT co.country_name, SUM(s.amount_sold) AS total_sales
FROM SH.SALES s
JOIN SH.CUSTOMERS c ON s.cust_id = c.cust_id
JOIN SH.COUNTRIES co ON c.country_id = co.country_id
GROUP BY co.country_name
ORDER BY total_sales DESC;

-- 07. Count distinct promotions per country.
SELECT co.country_name, COUNT(DISTINCT s.promo_id) AS n
FROM SH.SALES s
JOIN SH.CUSTOMERS c ON s.cust_id = c.cust_id
JOIN SH.COUNTRIES co ON c.country_id = co.country_id
GROUP BY co.country_name
ORDER BY n DESC;

-- 08. Electronics quantity per city, at least 1000 units.
SELECT c.cust_city, SUM(s.quantity_sold) AS total_qty
FROM SH.SALES s
JOIN SH.CUSTOMERS c ON s.cust_id = c.cust_id
JOIN SH.PRODUCTS p ON s.prod_id = p.prod_id
WHERE p.prod_category = 'Electronics'
GROUP BY c.cust_city
HAVING SUM(s.quantity_sold) >= 1000
ORDER BY total_qty DESC;

-- 09. Include customers with no purchases.
SELECT c.cust_id, COUNT(s.cust_id) AS sale_rows
FROM SH.CUSTOMERS c
LEFT JOIN SH.SALES s ON c.cust_id = s.cust_id
GROUP BY c.cust_id;

-- 10. Sales below 5% of the maximum transaction amount.
SELECT *
FROM SH.SALES
WHERE amount_sold < 0.05 * (
    SELECT MAX(amount_sold) FROM SH.SALES
);

-- 11. Products whose total quantity exceeds the average product total.
SELECT prod_id, SUM(quantity_sold) AS total_qty
FROM SH.SALES
GROUP BY prod_id
HAVING SUM(quantity_sold) > (
    SELECT AVG(total_qty)
    FROM (SELECT SUM(quantity_sold) AS total_qty
          FROM SH.SALES GROUP BY prod_id)
);

-- 12. Customers who have never purchased.
SELECT COUNT(*)
FROM SH.CUSTOMERS c
WHERE NOT EXISTS (
    SELECT 1 FROM SH.SALES s
    WHERE s.cust_id = c.cust_id
);

-- 13. Which channel had the highest sales in fiscal year 2000?
WITH channel_sales AS (
    SELECT ch.channel_desc, SUM(s.amount_sold) AS total_sales
    FROM SH.SALES s
    JOIN SH.CHANNELS ch ON s.channel_id = ch.channel_id
    JOIN SH.TIMES t ON s.time_id = t.time_id
    WHERE t.fiscal_year = 2000
    GROUP BY ch.channel_desc
)
SELECT channel_desc, total_sales
FROM channel_sales
WHERE total_sales = (SELECT MAX(total_sales) FROM channel_sales);

-- 14. Top 10 customers by total purchase amount.
SELECT c.cust_id, c.cust_first_name || ' ' ||
       c.cust_last_name AS full_name,
       ROUND(SUM(s.amount_sold)) AS total_sales,
       SUM(s.quantity_sold) AS total_qty
FROM SH.SALES s
JOIN SH.CUSTOMERS c ON s.cust_id = c.cust_id
GROUP BY c.cust_id, c.cust_first_name, c.cust_last_name
ORDER BY SUM(s.amount_sold) DESC, c.cust_id
FETCH FIRST 10 ROWS ONLY;
