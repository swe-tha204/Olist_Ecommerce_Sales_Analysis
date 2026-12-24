
USE olist_ecommerce;

-- =====================================================
-- 01. BASIC DATASET OVERVIEW
-- =====================================================

SELECT *
FROM order_items
LIMIT 10;

DESCRIBE order_items;

SELECT COUNT(*) AS total_records
FROM order_items;


-- =====================================================
-- 02. TOTAL AND UNIQUE ORDERS
-- =====================================================

SELECT
    COUNT(*) AS total_order_items,
    COUNT(DISTINCT order_id) AS unique_orders,
    COUNT(DISTINCT product_id) AS unique_products,
    COUNT(DISTINCT seller_id) AS unique_sellers
FROM order_items;


-- =====================================================
-- 03. DUPLICATE VALIDATION
-- =====================================================

SELECT
    order_id,
    order_item_id,
    COUNT(*) AS duplicate_count
FROM order_items
GROUP BY order_id, order_item_id
HAVING COUNT(*) > 1;


-- =====================================================
-- 04. MISSING VALUE ANALYSIS
-- =====================================================

SELECT
    SUM(order_id IS NULL) AS missing_order_id,
    SUM(order_item_id IS NULL) AS missing_order_item_id,
    SUM(product_id IS NULL) AS missing_product_id,
    SUM(seller_id IS NULL) AS missing_seller_id,
    SUM(shipping_limit_date IS NULL) AS missing_shipping_limit_date,
    SUM(price IS NULL) AS missing_price,
    SUM(freight_value IS NULL) AS missing_freight_value
FROM order_items;


-- =====================================================
-- 05. TOTAL QUANTITY AND REVENUE
-- =====================================================

SELECT
    COUNT(*) AS total_order_items,
    SUM(price) AS total_product_revenue,
    SUM(freight_value) AS total_freight_value,
    SUM(price + freight_value) AS total_item_value
FROM order_items;


-- =====================================================
-- 06. AVERAGE PRODUCT PRICE AND FREIGHT
-- =====================================================

SELECT
    ROUND(AVG(price), 2) AS average_product_price,
    ROUND(AVG(freight_value), 2) AS average_freight_value,
    ROUND(AVG(price + freight_value), 2) AS average_item_value
FROM order_items;


-- =====================================================
-- 07. TOP 15 PRODUCTS BY REVENUE
-- =====================================================

SELECT
    product_id,
    COUNT(*) AS items_sold,
    ROUND(SUM(price), 2) AS total_revenue
FROM order_items
GROUP BY product_id
ORDER BY total_revenue DESC
LIMIT 15;


-- =====================================================
-- 08. TOP 15 PRODUCTS BY QUANTITY
-- =====================================================

SELECT
    product_id,
    COUNT(*) AS quantity_sold
FROM order_items
GROUP BY product_id
ORDER BY quantity_sold DESC
LIMIT 15;


-- =====================================================
-- 09. TOP 15 SELLERS BY REVENUE
-- =====================================================

SELECT
    seller_id,
    COUNT(*) AS total_items_sold,
    ROUND(SUM(price), 2) AS total_revenue
FROM order_items
GROUP BY seller_id
ORDER BY total_revenue DESC
LIMIT 15;


-- =====================================================
-- 10. TOP 15 SELLERS BY ITEM VOLUME
-- =====================================================

SELECT
    seller_id,
    COUNT(*) AS total_items_sold
FROM order_items
GROUP BY seller_id
ORDER BY total_items_sold DESC
LIMIT 15;


-- =====================================================
-- 11. REVENUE DISTRIBUTION BY PRICE RANGE
-- =====================================================

SELECT
    CASE
        WHEN price < 50 THEN 'Below 50'
        WHEN price < 100 THEN '50 - 99'
        WHEN price < 250 THEN '100 - 249'
        WHEN price < 500 THEN '250 - 499'
        ELSE '500 and above'
    END AS price_range,
    COUNT(*) AS total_items,
    ROUND(SUM(price), 2) AS total_revenue
FROM order_items
GROUP BY price_range
ORDER BY MIN(price);


-- =====================================================
-- 12. FREIGHT VALUE ANALYSIS
-- =====================================================

SELECT
    ROUND(SUM(freight_value), 2) AS total_freight,
    ROUND(AVG(freight_value), 2) AS average_freight,
    ROUND(MIN(freight_value), 2) AS minimum_freight,
    ROUND(MAX(freight_value), 2) AS maximum_freight
FROM order_items;


-- =====================================================
-- 13. ZERO VALUE AND NEGATIVE VALUE VALIDATION
-- =====================================================

SELECT
    SUM(price = 0) AS zero_price_records,
    SUM(price < 0) AS negative_price_records,
    SUM(freight_value = 0) AS zero_freight_records,
    SUM(freight_value < 0) AS negative_freight_records
FROM order_items;


-- =====================================================
-- 14. SHIPPING LIMIT DATE ANALYSIS
-- =====================================================

SELECT
    COUNT(*) AS total_records,
    MIN(shipping_limit_date) AS earliest_shipping_limit,
    MAX(shipping_limit_date) AS latest_shipping_limit
FROM order_items;


-- =====================================================
-- 15. MONTHLY ORDER ITEM TREND
-- =====================================================

SELECT
    DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m') AS year_month,
    COUNT(oi.order_item_id) AS total_items,
    ROUND(SUM(oi.price), 2) AS total_revenue
FROM order_items oi
JOIN orders o
    ON oi.order_id = o.order_id
GROUP BY DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m')
ORDER BY year_month;


-- =====================================================
-- 16. SELLER REVENUE CONTRIBUTION
-- =====================================================

SELECT
    seller_id,
    ROUND(SUM(price), 2) AS seller_revenue,
    ROUND(
        SUM(price) * 100.0 /
        (SELECT SUM(price) FROM order_items),
        2
    ) AS revenue_contribution_percentage
FROM order_items
GROUP BY seller_id
ORDER BY seller_revenue DESC;


-- =====================================================
-- 17. SHIPPING LIMIT DATE VALIDATION
-- =====================================================

SELECT
    COUNT(*) AS shipping_limit_before_purchase
FROM order_items oi
JOIN orders o
    ON oi.order_id = o.order_id
WHERE oi.shipping_limit_date < o.order_purchase_timestamp;


-- =====================================================
-- END OF ORDER ITEMS ANALYSIS
-- =====================================================
