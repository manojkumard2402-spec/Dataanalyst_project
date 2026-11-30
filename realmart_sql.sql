use realmart_analytics;
select * from realmart;
-- 1. KPI overview
SELECT COUNT(*) AS transactions, SUM(quantity) AS units_sold,
       SUM(total) AS total_sales, SUM(gross_income) AS gross_income,
       AVG(total) AS avg_transaction_value, AVG(rating) AS avg_rating
FROM realmart;
-- 2. Sales and income by city
SELECT city, COUNT(*) transactions, SUM(total) sales, SUM(gross_income) gross_income
FROM realmart GROUP BY city ORDER BY sales DESC;
-- 3. Product line ranking
SELECT product_line, SUM(quantity) units_sold, SUM(total) sales, SUM(gross_income) income
FROM realmart GROUP BY product_line ORDER BY sales DESC;
-- 4. Branch performance
SELECT branch, city, SUM(total) sales, COUNT(*) transactions
FROM realmart GROUP BY branch, city ORDER BY sales DESC;
-- 5. Payment preference
SELECT payment, COUNT(*) transactions, SUM(total) sales,
       COUNT(*)*100.0/(SELECT COUNT(*) FROM realmart) transaction_share_pct
FROM realmart GROUP BY payment ORDER BY transactions DESC;
-- 6. Customer segment
SELECT customer_type, COUNT(*) transactions, SUM(total) sales, AVG(rating) avg_rating
FROM realmart GROUP BY customer_type;
-- 7. Gender sales split
SELECT gender, COUNT(*) transactions, SUM(total) sales, AVG(rating) avg_rating
FROM realmart GROUP BY gender;
-- 8. Monthly trend
SELECT year, month_num, month_name, COUNT(*) transactions, SUM(total) sales, SUM(gross_income) income
FROM realmart GROUP BY year, month_num, month_name ORDER BY year, month_num;
-- 9. Hourly performance
SELECT hour, COUNT(*) transactions, SUM(total) sales
FROM realmart GROUP BY hour ORDER BY hour;
-- 10. Rating quality check: source data includes ratings above 10; investigate, don't delete.
SELECT invoice_id, rating FROM realmart
WHERE rating < 0 OR rating > 10 ORDER BY rating DESC;
-- 11. Reconciliation check
SELECT invoice_id, total, cogs, tax_5_percent, total_calculated,
       ABS(total-total_calculated) AS difference
FROM realmart WHERE ABS(total-(cogs+tax_5_percent)) > 0.01;
-- 12. Top 10 invoices by sales value
SELECT invoice_id, city, product_line, quantity, total
FROM realmart ORDER BY total DESC LIMIT 10;

