
USE olist_ecommerce;

-- =====================================================
-- 01. BASIC DATASET OVERVIEW
-- =====================================================

SELECT *
FROM sellers
LIMIT 10;

DESCRIBE sellers;

SELECT COUNT(*) AS total_sellers
FROM sellers;


-- =====================================================
-- 02. TOTAL AND UNIQUE SELLERS
-- =====================================================

SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT seller_id) AS unique_sellers
FROM sellers;


-- =====================================================
-- 03. DUPLICATE SELLER VALIDATION
-- =====================================================

SELECT
    seller_id,
    COUNT(*) AS duplicate_count
FROM sellers
GROUP BY seller_id
HAVING COUNT(*) > 1;


-- =====================================================
-- 04. MISSING VALUE ANALYSIS
-- =====================================================

SELECT
    SUM(seller_id IS NULL) AS missing_seller_id,
    SUM(seller_zip_code_prefix IS NULL) AS missing_zip_code,
    SUM(seller_city IS NULL) AS missing_city,
    SUM(seller_state IS NULL) AS missing_state
FROM sellers;


-- =====================================================
-- 05. SELLER DISTRIBUTION BY STATE
-- =====================================================

SELECT
    seller_state,
    COUNT(*) AS total_sellers
FROM sellers
GROUP BY seller_state
ORDER BY total_sellers DESC;


-- =====================================================
-- 06. SELLER STATE-WISE PERCENTAGE
-- =====================================================

SELECT
    seller_state,
    COUNT(*) AS total_sellers,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM sellers),
        2
    ) AS seller_percentage
FROM sellers
GROUP BY seller_state
ORDER BY total_sellers DESC;


-- =====================================================
-- 07. TOP 15 SELLER CITIES
-- =====================================================

SELECT
    seller_city,
    seller_state,
    COUNT(*) AS total_sellers
FROM sellers
GROUP BY seller_city, seller_state
ORDER BY total_sellers DESC
LIMIT 15;


-- =====================================================
-- 08. SELLER CITY DISTRIBUTION
-- =====================================================

SELECT
    COUNT(DISTINCT seller_city) AS unique_seller_cities,
    COUNT(DISTINCT seller_state) AS unique_seller_states
FROM sellers;


-- =====================================================
-- 09. SELLER REVENUE ANALYSIS
-- =====================================================

SELECT
    s.seller_id,
    s.seller_city,
    s.seller_state,
    COUNT(oi.order_item_id) AS total_items_sold,
    ROUND(SUM(oi.price), 2) AS total_revenue
FROM sellers s
JOIN order_items oi
    ON s.seller_id = oi.seller_id
JOIN orders o
    ON oi.order_id = o.order_id
WHERE o.order_status = 'delivered'
GROUP BY
    s.seller_id,
    s.seller_city,
    s.seller_state
ORDER BY total_revenue DESC;


-- =====================================================
-- 10. TOP 15 SELLERS BY DELIVERED REVENUE
-- =====================================================

SELECT
    s.seller_id,
    s.seller_city,
    s.seller_state,
    ROUND(SUM(oi.price), 2) AS delivered_revenue
FROM sellers s
JOIN order_items oi
    ON s.seller_id = oi.seller_id
JOIN orders o
    ON oi.order_id = o.order_id
WHERE o.order_status = 'delivered'
GROUP BY
    s.seller_id,
    s.seller_city,
    s.seller_state
ORDER BY delivered_revenue DESC
LIMIT 15;


-- =====================================================
-- 11. SELLER REVENUE BY STATE
-- =====================================================

SELECT
    s.seller_state,
    COUNT(DISTINCT s.seller_id) AS total_sellers,
    ROUND(SUM(oi.price), 2) AS delivered_revenue
FROM sellers s
JOIN order_items oi
    ON s.seller_id = oi.seller_id
JOIN orders o
    ON oi.order_id = o.order_id
WHERE o.order_status = 'delivered'
GROUP BY s.seller_state
ORDER BY delivered_revenue DESC;


-- =====================================================
-- 12. SELLER REVENUE BY CITY
-- =====================================================

SELECT
    s.seller_city,
    s.seller_state,
    COUNT(DISTINCT s.seller_id) AS total_sellers,
    ROUND(SUM(oi.price), 2) AS delivered_revenue
FROM sellers s
JOIN order_items oi
    ON s.seller_id = oi.seller_id
JOIN orders o
    ON oi.order_id = o.order_id
WHERE o.order_status = 'delivered'
GROUP BY
    s.seller_city,
    s.seller_state
ORDER BY delivered_revenue DESC
LIMIT 15;


-- =====================================================
-- 13. SELLER REVENUE CONTRIBUTION PERCENTAGE
-- =====================================================

SELECT
    seller_id,
    ROUND(SUM(price), 2) AS seller_revenue,
    ROUND(
        SUM(price) * 100.0 /
        (
            SELECT SUM(oi.price)
            FROM order_items oi
            JOIN orders o
                ON oi.order_id = o.order_id
            WHERE o.order_status = 'delivered'
        ),
        2
    ) AS revenue_contribution_percentage
FROM order_items oi
JOIN orders o
    ON oi.order_id = o.order_id
WHERE o.order_status = 'delivered'
GROUP BY seller_id
ORDER BY seller_revenue DESC;


-- =====================================================
-- 14. SELLER ITEM VOLUME ANALYSIS
-- =====================================================

SELECT
    seller_id,
    COUNT(*) AS total_items_sold,
    COUNT(DISTINCT order_id) AS unique_orders
FROM order_items
GROUP BY seller_id
ORDER BY total_items_sold DESC;


-- =====================================================
-- 15. AVERAGE SELLER ORDER VALUE
-- =====================================================

SELECT
    seller_id,
    COUNT(DISTINCT order_id) AS unique_orders,
    ROUND(SUM(price), 2) AS total_revenue,
    ROUND(
        SUM(price) / COUNT(DISTINCT order_id),
        2
    ) AS seller_average_order_value
FROM order_items oi
JOIN orders o
    ON oi.order_id = o.order_id
WHERE o.order_status = 'delivered'
GROUP BY seller_id
ORDER BY seller_average_order_value DESC;


-- =====================================================
-- 16. SELLER STATE VALIDATION
-- =====================================================

SELECT
    COUNT(DISTINCT seller_state) AS unique_states,
    COUNT(*) AS total_sellers
FROM sellers;


-- =====================================================
-- END OF SELLER ANALYSIS
-- =====================================================
