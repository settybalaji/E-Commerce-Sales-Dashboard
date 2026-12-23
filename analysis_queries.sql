-- E-Commerce Sales Analysis: SQL practice queries
-- Works with PostgreSQL after importing data/ecommerce_sales.csv
-- Table name assumed: ecommerce_sales

-- 1. Overall business KPIs
SELECT
    ROUND(SUM(revenue), 2) AS total_revenue,
    ROUND(SUM(profit), 2) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(quantity) AS units_sold,
    ROUND(SUM(revenue) / COUNT(DISTINCT order_id), 2) AS avg_order_value
FROM ecommerce_sales;

-- 2. Monthly revenue and profit trend
SELECT
    DATE_TRUNC('month', order_date)::date AS sales_month,
    ROUND(SUM(revenue), 2) AS revenue,
    ROUND(SUM(profit), 2) AS profit,
    COUNT(DISTINCT order_id) AS orders
FROM ecommerce_sales
GROUP BY 1
ORDER BY 1;

-- 3. Category performance
SELECT
    category,
    ROUND(SUM(revenue), 2) AS revenue,
    ROUND(SUM(profit), 2) AS profit,
    SUM(quantity) AS units_sold
FROM ecommerce_sales
GROUP BY category
ORDER BY revenue DESC;

-- 4. Best-selling products
SELECT
    product,
    SUM(quantity) AS units_sold,
    ROUND(SUM(revenue), 2) AS revenue
FROM ecommerce_sales
GROUP BY product
ORDER BY units_sold DESC
LIMIT 10;

-- 5. Regional performance
SELECT
    region,
    ROUND(SUM(revenue), 2) AS revenue,
    ROUND(SUM(profit), 2) AS profit
FROM ecommerce_sales
GROUP BY region
ORDER BY profit DESC;

-- 6. Sales channel contribution
SELECT
    sales_channel,
    COUNT(DISTINCT order_id) AS orders,
    ROUND(SUM(revenue), 2) AS revenue,
    ROUND(100.0 * SUM(revenue) / SUM(SUM(revenue)) OVER (), 2) AS revenue_pct
FROM ecommerce_sales
GROUP BY sales_channel
ORDER BY revenue DESC;

-- 7. Repeat customers
SELECT
    customer_id,
    COUNT(DISTINCT order_id) AS order_count,
    ROUND(SUM(revenue), 2) AS lifetime_revenue
FROM ecommerce_sales
GROUP BY customer_id
HAVING COUNT(DISTINCT order_id) > 1
ORDER BY lifetime_revenue DESC;

-- 8. Discount impact
SELECT
    CASE
        WHEN discount = 0 THEN 'No discount'
        WHEN discount <= 0.10 THEN '1-10%'
        WHEN discount <= 0.15 THEN '11-15%'
        ELSE '16-20%'
    END AS discount_band,
    COUNT(*) AS orders,
    ROUND(AVG(profit), 2) AS avg_profit_per_order,
    ROUND(SUM(revenue), 2) AS revenue
FROM ecommerce_sales
GROUP BY 1
ORDER BY 1;
