
USE olist_ecommerce;

-- =====================================================
-- 01. BASIC DATASET OVERVIEW
-- =====================================================

SELECT *
FROM customers
LIMIT 10;

DESCRIBE customers;

SELECT COUNT(*) AS total_customer_records
FROM customers;


-- =====================================================
-- 02. TOTAL AND UNIQUE CUSTOMERS
-- =====================================================

SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT customer_id) AS unique_customer_ids,
    COUNT(DISTINCT customer_unique_id) AS unique_customers
FROM customers;


-- =====================================================
-- 03. DUPLICATE CUSTOMER VALIDATION
-- =====================================================

SELECT
    customer_id,
    COUNT(*) AS duplicate_count
FROM customers
GROUP BY customer_id
HAVING COUNT(*) > 1;


-- =====================================================
-- 04. MISSING VALUE ANALYSIS
-- =====================================================

SELECT
    SUM(customer_id IS NULL) AS missing_customer_id,
    SUM(customer_unique_id IS NULL) AS missing_unique_customer_id,
    SUM(customer_zip_code_prefix IS NULL) AS missing_zip_code,
    SUM(customer_city IS NULL) AS missing_city,
    SUM(customer_state IS NULL) AS missing_state
FROM customers;


-- =====================================================
-- 05. CUSTOMER DISTRIBUTION BY STATE
-- =====================================================

SELECT
    customer_state,
    COUNT(*) AS total_customer_records
FROM customers
GROUP BY customer_state
ORDER BY total_customer_records DESC;


-- =====================================================
-- 06. CUSTOMER STATE-WISE PERCENTAGE
-- =====================================================

SELECT
    customer_state,
    COUNT(*) AS total_customer_records,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM customers),
        2
    ) AS customer_percentage
FROM customers
GROUP BY customer_state
ORDER BY total_customer_records DESC;


-- =====================================================
-- 07. TOP 15 CUSTOMER CITIES
-- =====================================================

SELECT
    customer_city,
    customer_state,
    COUNT(*) AS total_customers
FROM customers
GROUP BY customer_city, customer_state
ORDER BY total_customers DESC
LIMIT 15;


-- =====================================================
-- 08. UNIQUE CUSTOMER LOCATION ANALYSIS
-- =====================================================

SELECT
    COUNT(DISTINCT customer_city) AS unique_customer_cities,
    COUNT(DISTINCT customer_state) AS unique_customer_states
FROM customers;


-- =====================================================
-- 09. CUSTOMER ORDER DISTRIBUTION
-- =====================================================

SELECT
    COUNT(DISTINCT c.customer_unique_id) AS unique_customers,
    COUNT(o.order_id) AS total_orders,
    ROUND(
        COUNT(o.order_id) * 1.0 /
        COUNT(DISTINCT c.customer_unique_id),
        2
    ) AS average_orders_per_customer
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id;


-- =====================================================
-- 10. TOP CUSTOMERS BY NUMBER OF ORDERS
-- =====================================================

SELECT
    c.customer_unique_id,
    COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_unique_id
ORDER BY total_orders DESC
LIMIT 15;


-- =====================================================
-- 11. CUSTOMER ORDER DISTRIBUTION BY STATE
-- =====================================================

SELECT
    c.customer_state,
    COUNT(o.order_id) AS total_orders,
    COUNT(DISTINCT c.customer_unique_id) AS unique_customers
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_state
ORDER BY total_orders DESC;


-- =====================================================
-- 12. CUSTOMER REVENUE BY STATE
-- =====================================================

SELECT
    c.customer_state,
    COUNT(DISTINCT c.customer_unique_id) AS unique_customers,
    ROUND(SUM(oi.price), 2) AS delivered_product_revenue
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered'
GROUP BY c.customer_state
ORDER BY delivered_product_revenue DESC;


-- =====================================================
-- 13. CUSTOMER REVENUE BY CITY
-- =====================================================

SELECT
    c.customer_city,
    c.customer_state,
    COUNT(DISTINCT c.customer_unique_id) AS unique_customers,
    ROUND(SUM(oi.price), 2) AS delivered_product_revenue
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered'
GROUP BY
    c.customer_city,
    c.customer_state
ORDER BY delivered_product_revenue DESC
LIMIT 15;


-- =====================================================
-- 14. CUSTOMER AVERAGE ORDER VALUE
-- =====================================================

SELECT
    c.customer_unique_id,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(oi.price), 2) AS total_product_revenue,
    ROUND(
        SUM(oi.price) / COUNT(DISTINCT o.order_id),
        2
    ) AS average_order_value
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered'
GROUP BY c.customer_unique_id
ORDER BY total_product_revenue DESC
LIMIT 15;


-- =====================================================
-- 15. REPEAT CUSTOMER ANALYSIS
-- =====================================================

SELECT
    customer_order_count AS total_orders,
    COUNT(*) AS total_customers
FROM (
    SELECT
        c.customer_unique_id,
        COUNT(o.order_id) AS customer_order_count
    FROM customers c
    JOIN orders o
        ON c.customer_id = o.customer_id
    GROUP BY c.customer_unique_id
) AS customer_orders
GROUP BY customer_order_count
ORDER BY total_orders;


-- =====================================================
-- 16. END OF CUSTOMER ANALYSIS
-- =====================================================
