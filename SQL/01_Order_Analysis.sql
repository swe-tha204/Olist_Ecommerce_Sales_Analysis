
USE olist_ecommerce;

-- =====================================================
-- 01. BASIC DATASET OVERVIEW
-- =====================================================

SELECT *
FROM orders
LIMIT 10;

DESCRIBE orders;

SELECT COUNT(*) AS total_records
FROM orders;


-- =====================================================
-- 02. TOTAL AND UNIQUE ORDERS
-- =====================================================

SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT order_id) AS unique_orders
FROM orders;


-- =====================================================
-- 03. DUPLICATE ORDER VALIDATION
-- =====================================================

SELECT
    order_id,
    COUNT(*) AS duplicate_count
FROM orders
GROUP BY order_id
HAVING COUNT(*) > 1;


-- =====================================================
-- 04. MISSING VALUE ANALYSIS
-- =====================================================

SELECT
    SUM(order_id IS NULL) AS missing_order_id,
    SUM(customer_id IS NULL) AS missing_customer_id,
    SUM(order_status IS NULL) AS missing_order_status,
    SUM(order_purchase_timestamp IS NULL) AS missing_purchase_date,
    SUM(order_approved_at IS NULL) AS missing_approval_date,
    SUM(order_delivered_carrier_date IS NULL) AS missing_carrier_date,
    SUM(order_delivered_customer_date IS NULL) AS missing_delivery_date,
    SUM(order_estimated_delivery_date IS NULL) AS missing_estimated_date
FROM orders;


-- =====================================================
-- 05. ORDER STATUS DISTRIBUTION
-- =====================================================

SELECT
    order_status,
    COUNT(*) AS total_orders,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM orders),
        2
    ) AS percentage
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;


-- =====================================================
-- 06. YEARLY ORDER TREND
-- =====================================================

SELECT
    YEAR(order_purchase_timestamp) AS order_year,
    COUNT(*) AS total_orders
FROM orders
WHERE order_purchase_timestamp IS NOT NULL
GROUP BY YEAR(order_purchase_timestamp)
ORDER BY order_year;


-- =====================================================
-- 07. MONTHLY ORDER TREND
-- =====================================================

SELECT
    YEAR(order_purchase_timestamp) AS order_year,
    MONTH(order_purchase_timestamp) AS order_month,
    DATE_FORMAT(order_purchase_timestamp, '%Y-%m') AS year_month,
    COUNT(*) AS total_orders
FROM orders
WHERE order_purchase_timestamp IS NOT NULL
GROUP BY
    YEAR(order_purchase_timestamp),
    MONTH(order_purchase_timestamp),
    DATE_FORMAT(order_purchase_timestamp, '%Y-%m')
ORDER BY order_year, order_month;


-- =====================================================
-- 08. ORDER APPROVAL TIME ANALYSIS
-- =====================================================

SELECT
    COUNT(*) AS eligible_orders,
    ROUND(
        AVG(TIMESTAMPDIFF(
            MINUTE,
            order_purchase_timestamp,
            order_approved_at
        )) / 60,
        2
    ) AS average_approval_hours,
    ROUND(
        MAX(TIMESTAMPDIFF(
            MINUTE,
            order_purchase_timestamp,
            order_approved_at
        )) / 60,
        2
    ) AS maximum_approval_hours
FROM orders
WHERE order_purchase_timestamp IS NOT NULL
  AND order_approved_at IS NOT NULL;


-- =====================================================
-- 09. DELIVERY TIME ANALYSIS
-- =====================================================

SELECT
    COUNT(*) AS eligible_delivered_orders,
    ROUND(
        AVG(TIMESTAMPDIFF(
            SECOND,
            order_purchase_timestamp,
            order_delivered_customer_date
        )) / 86400,
        2
    ) AS average_delivery_days,
    ROUND(
        MAX(TIMESTAMPDIFF(
            SECOND,
            order_purchase_timestamp,
            order_delivered_customer_date
        )) / 86400,
        2
    ) AS maximum_delivery_days
FROM orders
WHERE order_status = 'delivered'
  AND order_purchase_timestamp IS NOT NULL
  AND order_delivered_customer_date IS NOT NULL;


-- =====================================================
-- 10. DELIVERY PERFORMANCE ANALYSIS
-- =====================================================

SELECT
    CASE
        WHEN DATE(order_delivered_customer_date)
             < order_estimated_delivery_date
            THEN 'Early'

        WHEN DATE(order_delivered_customer_date)
             = order_estimated_delivery_date
            THEN 'On-time'

        WHEN DATE(order_delivered_customer_date)
             > order_estimated_delivery_date
            THEN 'Delayed'
    END AS delivery_performance,

    COUNT(*) AS total_orders,

    ROUND(
        COUNT(*) * 100.0 /
        (
            SELECT COUNT(*)
            FROM orders
            WHERE order_status = 'delivered'
              AND order_delivered_customer_date IS NOT NULL
              AND order_estimated_delivery_date IS NOT NULL
        ),
        2
    ) AS percentage

FROM orders
WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL
  AND order_estimated_delivery_date IS NOT NULL

GROUP BY delivery_performance
ORDER BY total_orders DESC;


-- =====================================================
-- 11. DELIVERY PERFORMANCE VALIDATION
-- =====================================================

SELECT
    COUNT(*) AS eligible_delivered_orders,

    SUM(
        DATE(order_delivered_customer_date)
        < order_estimated_delivery_date
    ) AS early_orders,

    SUM(
        DATE(order_delivered_customer_date)
        = order_estimated_delivery_date
    ) AS on_time_orders,

    SUM(
        DATE(order_delivered_customer_date)
        > order_estimated_delivery_date
    ) AS delayed_orders

FROM orders
WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL
  AND order_estimated_delivery_date IS NOT NULL;


-- =====================================================
-- 12. DATE VALIDATION - PURCHASE AND APPROVAL
-- =====================================================

SELECT COUNT(*) AS approval_before_purchase
FROM orders
WHERE order_approved_at < order_purchase_timestamp;


-- =====================================================
-- 13. DATE VALIDATION - CARRIER AND APPROVAL
-- =====================================================

SELECT COUNT(*) AS carrier_before_approval
FROM orders
WHERE order_delivered_carrier_date < order_approved_at;


-- =====================================================
-- 14. DATE VALIDATION - DELIVERY AND CARRIER
-- =====================================================

SELECT COUNT(*) AS delivery_before_carrier
FROM orders
WHERE order_delivered_customer_date < order_delivered_carrier_date;


-- =====================================================
-- 15. ORDER STATUS WITH YEARLY DISTRIBUTION
-- =====================================================

SELECT
    YEAR(order_purchase_timestamp) AS order_year,
    order_status,
    COUNT(*) AS total_orders
FROM orders
WHERE order_purchase_timestamp IS NOT NULL
GROUP BY
    YEAR(order_purchase_timestamp),
    order_status
ORDER BY order_year, total_orders DESC;


-- =====================================================
-- 16. PEAK ORDER MONTH
-- =====================================================

SELECT
    DATE_FORMAT(order_purchase_timestamp, '%Y-%m') AS year_month,
    COUNT(*) AS total_orders
FROM orders
WHERE order_purchase_timestamp IS NOT NULL
GROUP BY DATE_FORMAT(order_purchase_timestamp, '%Y-%m')
ORDER BY total_orders DESC
LIMIT 1;


-- =====================================================
-- END OF ORDERS ANALYSIS
-- =====================================================
