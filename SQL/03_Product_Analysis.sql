
USE olist_ecommerce;

-- =====================================================
-- 01. BASIC DATASET OVERVIEW
-- =====================================================

SELECT *
FROM products
LIMIT 10;

DESCRIBE products;

SELECT COUNT(*) AS total_products
FROM products;


-- =====================================================
-- 02. TOTAL AND UNIQUE PRODUCTS
-- =====================================================

SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT product_id) AS unique_products
FROM products;


-- =====================================================
-- 03. DUPLICATE PRODUCT VALIDATION
-- =====================================================

SELECT
    product_id,
    COUNT(*) AS duplicate_count
FROM products
GROUP BY product_id
HAVING COUNT(*) > 1;


-- =====================================================
-- 04. MISSING VALUE ANALYSIS
-- =====================================================

SELECT
    SUM(product_id IS NULL) AS missing_product_id,
    SUM(product_category_name IS NULL) AS missing_original_category,
    SUM(product_category_name_english IS NULL) AS missing_english_category,
    SUM(product_name_length IS NULL) AS missing_name_length,
    SUM(product_description_length IS NULL) AS missing_description_length,
    SUM(product_photos_qty IS NULL) AS missing_photo_quantity,
    SUM(product_weight_g IS NULL) AS missing_weight,
    SUM(product_length_cm IS NULL) AS missing_length,
    SUM(product_height_cm IS NULL) AS missing_height,
    SUM(product_width_cm IS NULL) AS missing_width
FROM products;


-- =====================================================
-- 05. PRODUCT CATEGORY DISTRIBUTION
-- =====================================================

SELECT
    product_category_name_english AS product_category,
    COUNT(*) AS total_products
FROM products
WHERE product_category_name_english IS NOT NULL
GROUP BY product_category_name_english
ORDER BY total_products DESC;


-- =====================================================
-- 06. TOP 15 PRODUCT CATEGORIES
-- =====================================================

SELECT
    product_category_name_english AS product_category,
    COUNT(*) AS total_products
FROM products
WHERE product_category_name_english IS NOT NULL
GROUP BY product_category_name_english
ORDER BY total_products DESC
LIMIT 15;


-- =====================================================
-- 07. CATEGORY DISTRIBUTION PERCENTAGE
-- =====================================================

SELECT
    product_category_name_english AS product_category,
    COUNT(*) AS total_products,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*)
         FROM products
         WHERE product_category_name_english IS NOT NULL),
        2
    ) AS category_percentage
FROM products
WHERE product_category_name_english IS NOT NULL
GROUP BY product_category_name_english
ORDER BY total_products DESC;


-- =====================================================
-- 08. PRODUCT WEIGHT ANALYSIS
-- =====================================================

SELECT
    COUNT(product_weight_g) AS available_weight_records,
    ROUND(AVG(product_weight_g), 2) AS average_weight,
    MIN(product_weight_g) AS minimum_weight,
    MAX(product_weight_g) AS maximum_weight
FROM products;


-- =====================================================
-- 09. PRODUCT DIMENSION ANALYSIS
-- =====================================================

SELECT
    ROUND(AVG(product_length_cm), 2) AS average_length,
    ROUND(AVG(product_height_cm), 2) AS average_height,
    ROUND(AVG(product_width_cm), 2) AS average_width,
    MAX(product_length_cm) AS maximum_length,
    MAX(product_height_cm) AS maximum_height,
    MAX(product_width_cm) AS maximum_width
FROM products;


-- =====================================================
-- 10. PRODUCT VOLUME ANALYSIS
-- =====================================================

SELECT
    COUNT(*) AS products_with_dimensions,
    ROUND(
        AVG(product_length_cm * product_height_cm * product_width_cm),
        2
    ) AS average_volume_cm3,
    MAX(
        product_length_cm * product_height_cm * product_width_cm
    ) AS maximum_volume_cm3
FROM products
WHERE product_length_cm IS NOT NULL
  AND product_height_cm IS NOT NULL
  AND product_width_cm IS NOT NULL;


-- =====================================================
-- 11. PRODUCT NAME LENGTH ANALYSIS
-- =====================================================

SELECT
    ROUND(AVG(product_name_length), 2) AS average_name_length,
    MIN(product_name_length) AS minimum_name_length,
    MAX(product_name_length) AS maximum_name_length
FROM products;


-- =====================================================
-- 12. PRODUCT DESCRIPTION LENGTH ANALYSIS
-- =====================================================

SELECT
    ROUND(AVG(product_description_length), 2) AS average_description_length,
    MIN(product_description_length) AS minimum_description_length,
    MAX(product_description_length) AS maximum_description_length
FROM products;


-- =====================================================
-- 13. PRODUCT PHOTO QUANTITY ANALYSIS
-- =====================================================

SELECT
    product_photos_qty,
    COUNT(*) AS total_products
FROM products
GROUP BY product_photos_qty
ORDER BY product_photos_qty;


-- =====================================================
-- 14. PRODUCT LISTING INFORMATION ANALYSIS
-- =====================================================

SELECT
    ROUND(AVG(product_name_length), 2) AS average_name_length,
    ROUND(AVG(product_description_length), 2) AS average_description_length,
    ROUND(AVG(product_photos_qty), 2) AS average_photo_quantity
FROM products;


-- =====================================================
-- 15. PRODUCT WEIGHT AND DIMENSION VALIDATION
-- =====================================================

SELECT
    SUM(product_weight_g <= 0) AS invalid_weight_records,
    SUM(product_length_cm <= 0) AS invalid_length_records,
    SUM(product_height_cm <= 0) AS invalid_height_records,
    SUM(product_width_cm <= 0) AS invalid_width_records
FROM products;


-- =====================================================
-- 16. CATEGORY TRANSLATION VALIDATION
-- =====================================================

SELECT
    COUNT(*) AS total_products,
    SUM(product_category_name IS NULL) AS missing_original_category,
    SUM(product_category_name_english IS NULL) AS missing_english_category
FROM products;


-- =====================================================
-- 17. PRODUCT CATEGORY WITH WEIGHT ANALYSIS
-- =====================================================

SELECT
    product_category_name_english AS product_category,
    COUNT(*) AS total_products,
    ROUND(AVG(product_weight_g), 2) AS average_weight
FROM products
WHERE product_category_name_english IS NOT NULL
GROUP BY product_category_name_english
ORDER BY total_products DESC;


-- =====================================================
-- END OF PRODUCTS ANALYSIS
-- =====================================================
