
USE olist_ecommerce;

-- =====================================================
-- 01. BASIC DATASET OVERVIEW
-- =====================================================

SELECT *
FROM product_category_translation
LIMIT 10;

DESCRIBE product_category_translation;

SELECT COUNT(*) AS total_translation_records
FROM product_category_translation;


-- =====================================================
-- 02. TOTAL AND UNIQUE CATEGORIES
-- =====================================================

SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT product_category_name) AS unique_original_categories,
    COUNT(DISTINCT product_category_name_english) AS unique_english_categories
FROM product_category_translation;


-- =====================================================
-- 03. DUPLICATE CATEGORY VALIDATION
-- =====================================================

SELECT
    product_category_name,
    COUNT(*) AS duplicate_count
FROM product_category_translation
GROUP BY product_category_name
HAVING COUNT(*) > 1;


-- =====================================================
-- 04. MISSING VALUE ANALYSIS
-- =====================================================

SELECT
    SUM(product_category_name IS NULL) AS missing_original_categories,
    SUM(product_category_name_english IS NULL) AS missing_english_categories
FROM product_category_translation;


-- =====================================================
-- 05. ORIGINAL AND ENGLISH CATEGORY MAPPING
-- =====================================================

SELECT
    product_category_name,
    product_category_name_english
FROM product_category_translation
ORDER BY product_category_name;


-- =====================================================
-- 06. CATEGORY NAME LENGTH ANALYSIS
-- =====================================================

SELECT
    ROUND(AVG(CHAR_LENGTH(product_category_name)), 2)
        AS average_original_name_length,
    ROUND(AVG(CHAR_LENGTH(product_category_name_english)), 2)
        AS average_english_name_length
FROM product_category_translation;


-- =====================================================
-- 07. CATEGORY TRANSLATION VALIDATION
-- =====================================================

SELECT
    p.product_category_name,
    COUNT(*) AS total_products
FROM products p
LEFT JOIN product_category_translation t
    ON p.product_category_name = t.product_category_name
WHERE p.product_category_name IS NOT NULL
  AND t.product_category_name IS NULL
GROUP BY p.product_category_name
ORDER BY total_products DESC;


-- =====================================================
-- 08. PRODUCT CATEGORY COUNTS AFTER TRANSLATION
-- =====================================================

SELECT
    COALESCE(
        t.product_category_name_english,
        'Untranslated / Missing'
    ) AS product_category,
    COUNT(*) AS total_products
FROM products p
LEFT JOIN product_category_translation t
    ON p.product_category_name = t.product_category_name
GROUP BY product_category
ORDER BY total_products DESC;


-- =====================================================
-- 09. ORIGINAL CATEGORY COUNT VS TRANSLATION COUNT
-- =====================================================

SELECT
    COUNT(DISTINCT product_category_name) AS original_categories,
    (
        SELECT COUNT(DISTINCT product_category_name)
        FROM product_category_translation
    ) AS translated_original_categories,
    (
        SELECT COUNT(DISTINCT product_category_name_english)
        FROM product_category_translation
    ) AS english_categories
FROM products
WHERE product_category_name IS NOT NULL;


-- =====================================================
-- 10. CATEGORY TRANSLATION COVERAGE
-- =====================================================

SELECT
    COUNT(DISTINCT p.product_category_name) AS total_original_categories,
    COUNT(DISTINCT t.product_category_name) AS matched_categories,
    COUNT(DISTINCT p.product_category_name)
      - COUNT(DISTINCT t.product_category_name) AS unmatched_categories
FROM products p
LEFT JOIN product_category_translation t
    ON p.product_category_name = t.product_category_name
WHERE p.product_category_name IS NOT NULL;


-- =====================================================
-- END OF PRODUCT CATEGORY TRANSLATION ANALYSIS
-- =====================================================
