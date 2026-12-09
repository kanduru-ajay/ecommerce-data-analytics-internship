-- Primeor Solutions | E-Commerce Data Analytics Internship
-- SQL dialect: SQLite. Import Cleaned_Dataset.csv into a table named ecommerce.
-- Recommended import settings: first row contains headers; empty profit cells remain NULL.
-- order_date should be stored as YYYY-MM-DD text.

-- 1. Top 10 profitable products
SELECT product_name, ROUND(SUM(profit),2) AS total_profit
FROM ecommerce GROUP BY product_name ORDER BY total_profit DESC LIMIT 10;

-- 2. Top 10 customers by sales
SELECT customer_name, ROUND(SUM(sales),2) AS total_sales
FROM ecommerce GROUP BY customer_name ORDER BY total_sales DESC LIMIT 10;

-- 3. Region-wise total sales
SELECT region, ROUND(SUM(sales),2) AS total_sales
FROM ecommerce GROUP BY region ORDER BY total_sales DESC;

-- 4. Category-wise average profit per record
SELECT category, ROUND(AVG(profit),2) AS average_profit
FROM ecommerce GROUP BY category ORDER BY average_profit DESC;

-- 5. Highest average discount category
SELECT category, ROUND(AVG(discount),4) AS average_discount
FROM ecommerce GROUP BY category ORDER BY average_discount DESC LIMIT 1;

-- 6. Orders with negative profit (order-level aggregation)
SELECT order_id, ROUND(SUM(profit),2) AS order_profit
FROM ecommerce GROUP BY order_id HAVING SUM(profit)<0
ORDER BY order_profit ASC;

-- 7. Monthly sales trend
SELECT strftime('%Y-%m', order_date) AS sales_month, ROUND(SUM(sales),2) AS monthly_sales
FROM ecommerce GROUP BY sales_month ORDER BY sales_month;

-- 8. Market-wise revenue analysis
SELECT market, ROUND(SUM(sales),2) AS revenue
FROM ecommerce GROUP BY market ORDER BY revenue DESC;

-- 9. Top-performing sub-categories by sales
SELECT sub_category, ROUND(SUM(sales),2) AS total_sales,
       ROUND(SUM(profit),2) AS total_profit
FROM ecommerce GROUP BY sub_category ORDER BY total_sales DESC LIMIT 10;

-- 10. Ship mode usage analysis
SELECT ship_mode, COUNT(DISTINCT order_id) AS order_count,
       ROUND(100.0*COUNT(DISTINCT order_id)/(SELECT COUNT(DISTINCT order_id) FROM ecommerce),2) AS order_share_pct
FROM ecommerce GROUP BY ship_mode ORDER BY order_count DESC;

-- Additional validation queries
SELECT COUNT(*) AS row_count, COUNT(DISTINCT order_id) AS distinct_orders,
       SUM(sales) AS total_sales, SUM(profit) AS total_profit FROM ecommerce;
SELECT COUNT(*) AS negative_profit_rows FROM ecommerce WHERE profit<0;