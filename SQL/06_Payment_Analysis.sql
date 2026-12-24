
USE olist_ecommerce;

-- =====================================================
-- 01. BASIC DATASET OVERVIEW
-- =====================================================

SELECT *
FROM order_payments
LIMIT 10;

DESCRIBE order_payments;

SELECT COUNT(*) AS total_payment_records
FROM order_payments;


-- =====================================================
-- 02. PAYMENT RECORD AND ORDER COUNTS
-- =====================================================

SELECT
    COUNT(*) AS total_payment_records,
    COUNT(DISTINCT order_id) AS unique_orders,
    COUNT(DISTINCT payment_type) AS payment_methods
FROM order_payments;


-- =====================================================
-- 03. DUPLICATE PAYMENT VALIDATION
-- =====================================================

SELECT
    order_id,
    payment_sequential,
    COUNT(*) AS duplicate_count
FROM order_payments
GROUP BY order_id, payment_sequential
HAVING COUNT(*) > 1;


-- =====================================================
-- 04. MISSING VALUE ANALYSIS
-- =====================================================

SELECT
    SUM(order_id IS NULL) AS missing_order_id,
    SUM(payment_sequential IS NULL) AS missing_payment_sequential,
    SUM(payment_type IS NULL) AS missing_payment_type,
    SUM(payment_installments IS NULL) AS missing_installments,
    SUM(payment_value IS NULL) AS missing_payment_value
FROM order_payments;


-- =====================================================
-- 05. PAYMENT METHOD DISTRIBUTION
-- =====================================================

SELECT
    payment_type,
    COUNT(*) AS total_payment_records,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM order_payments),
        2
    ) AS record_percentage
FROM order_payments
GROUP BY payment_type
ORDER BY total_payment_records DESC;


-- =====================================================
-- 06. PAYMENT VALUE BY PAYMENT METHOD
-- =====================================================

SELECT
    payment_type,
    ROUND(SUM(payment_value), 2) AS total_payment_value,
    ROUND(AVG(payment_value), 2) AS average_payment_value
FROM order_payments
GROUP BY payment_type
ORDER BY total_payment_value DESC;


-- =====================================================
-- 07. PAYMENT VALUE CONTRIBUTION PERCENTAGE
-- =====================================================

SELECT
    payment_type,
    ROUND(SUM(payment_value), 2) AS total_payment_value,
    ROUND(
        SUM(payment_value) * 100.0 /
        (SELECT SUM(payment_value) FROM order_payments),
        2
    ) AS payment_value_percentage
FROM order_payments
GROUP BY payment_type
ORDER BY total_payment_value DESC;


-- =====================================================
-- 08. PAYMENT INSTALLMENT DISTRIBUTION
-- =====================================================

SELECT
    payment_installments,
    COUNT(*) AS total_payment_records
FROM order_payments
GROUP BY payment_installments
ORDER BY payment_installments;


-- =====================================================
-- 09. AVERAGE INSTALLMENTS BY PAYMENT METHOD
-- =====================================================

SELECT
    payment_type,
    ROUND(AVG(payment_installments), 2) AS average_installments,
    MAX(payment_installments) AS maximum_installments
FROM order_payments
GROUP BY payment_type
ORDER BY average_installments DESC;


-- =====================================================
-- 10. PAYMENT VALUE STATISTICS
-- =====================================================

SELECT
    ROUND(SUM(payment_value), 2) AS total_payment_value,
    ROUND(AVG(payment_value), 2) AS average_payment_value,
    MIN(payment_value) AS minimum_payment_value,
    MAX(payment_value) AS maximum_payment_value
FROM order_payments;


-- =====================================================
-- 11. PAYMENT VALUE BY ORDER
-- =====================================================

SELECT
    order_id,
    COUNT(*) AS payment_records,
    ROUND(SUM(payment_value), 2) AS total_order_payment
FROM order_payments
GROUP BY order_id
ORDER BY total_order_payment DESC
LIMIT 15;


-- =====================================================
-- 12. MULTIPLE PAYMENT RECORD ANALYSIS
-- =====================================================

SELECT
    payment_record_count,
    COUNT(*) AS total_orders
FROM (
    SELECT
        order_id,
        COUNT(*) AS payment_record_count
    FROM order_payments
    GROUP BY order_id
) AS payment_summary
GROUP BY payment_record_count
ORDER BY payment_record_count;


-- =====================================================
-- 13. ZERO AND NEGATIVE PAYMENT VALIDATION
-- =====================================================

SELECT
    SUM(payment_value = 0) AS zero_payment_records,
    SUM(payment_value < 0) AS negative_payment_records,
    SUM(payment_installments = 0) AS zero_installment_records,
    SUM(payment_installments < 0) AS negative_installment_records
FROM order_payments;


-- =====================================================
-- 14. ORDERS WITHOUT PAYMENT RECORDS
-- =====================================================

SELECT
    COUNT(*) AS orders_without_payment
FROM orders o
LEFT JOIN order_payments p
    ON o.order_id = p.order_id
WHERE p.order_id IS NULL;


-- =====================================================
-- 15. MONTHLY PAYMENT VALUE TREND
-- =====================================================

SELECT
    DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m') AS year_month,
    ROUND(SUM(p.payment_value), 2) AS total_payment_value,
    COUNT(DISTINCT o.order_id) AS total_orders
FROM orders o
JOIN order_payments p
    ON o.order_id = p.order_id
GROUP BY DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m')
ORDER BY year_month;


-- =====================================================
-- 16. PAYMENT METHOD BY ORDER STATUS
-- =====================================================

SELECT
    o.order_status,
    p.payment_type,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(p.payment_value), 2) AS total_payment_value
FROM orders o
JOIN order_payments p
    ON o.order_id = p.order_id
GROUP BY
    o.order_status,
    p.payment_type
ORDER BY o.order_status, total_payment_value DESC;


-- =====================================================
-- END OF PAYMENT ANALYSIS
-- =====================================================
