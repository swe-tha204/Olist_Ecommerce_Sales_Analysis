
USE olist_ecommerce;

-- =====================================================
-- 01. BASIC DATASET OVERVIEW
-- =====================================================

SELECT *
FROM order_reviews
LIMIT 10;

DESCRIBE order_reviews;

SELECT COUNT(*) AS total_review_records
FROM order_reviews;


-- =====================================================
-- 02. TOTAL AND UNIQUE REVIEW COUNTS
-- =====================================================

SELECT
    COUNT(*) AS total_reviews,
    COUNT(DISTINCT review_id) AS unique_review_ids,
    COUNT(DISTINCT order_id) AS reviewed_orders
FROM order_reviews;


-- =====================================================
-- 03. DUPLICATE REVIEW VALIDATION
-- =====================================================

SELECT
    review_id,
    COUNT(*) AS duplicate_count
FROM order_reviews
GROUP BY review_id
HAVING COUNT(*) > 1;


-- =====================================================
-- 04. MISSING VALUE ANALYSIS
-- =====================================================

SELECT
    SUM(review_id IS NULL) AS missing_review_id,
    SUM(order_id IS NULL) AS missing_order_id,
    SUM(review_score IS NULL) AS missing_review_score,
    SUM(review_comment_title IS NULL) AS missing_review_title,
    SUM(review_comment_message IS NULL) AS missing_review_message,
    SUM(review_creation_date IS NULL) AS missing_creation_date,
    SUM(review_answer_timestamp IS NULL) AS missing_answer_timestamp
FROM order_reviews;


-- =====================================================
-- 05. REVIEW SCORE DISTRIBUTION
-- =====================================================

SELECT
    review_score,
    COUNT(*) AS total_reviews,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM order_reviews),
        2
    ) AS review_percentage
FROM order_reviews
GROUP BY review_score
ORDER BY review_score;


-- =====================================================
-- 06. AVERAGE REVIEW SCORE
-- =====================================================

SELECT
    ROUND(AVG(review_score), 2) AS average_review_score,
    MIN(review_score) AS minimum_review_score,
    MAX(review_score) AS maximum_review_score
FROM order_reviews;


-- =====================================================
-- 07. POSITIVE, NEUTRAL AND NEGATIVE REVIEWS
-- =====================================================

SELECT
    CASE
        WHEN review_score IN (4, 5) THEN 'Positive'
        WHEN review_score = 3 THEN 'Neutral'
        WHEN review_score IN (1, 2) THEN 'Negative'
    END AS review_category,
    COUNT(*) AS total_reviews
FROM order_reviews
WHERE review_score BETWEEN 1 AND 5
GROUP BY review_category
ORDER BY total_reviews DESC;


-- =====================================================
-- 08. REVIEW COMMENT TITLE ANALYSIS
-- =====================================================

SELECT
    COUNT(review_comment_title) AS available_titles,
    COUNT(*) - COUNT(review_comment_title) AS missing_titles
FROM order_reviews;


-- =====================================================
-- 09. REVIEW COMMENT MESSAGE ANALYSIS
-- =====================================================

SELECT
    COUNT(review_comment_message) AS available_messages,
    COUNT(*) - COUNT(review_comment_message) AS missing_messages
FROM order_reviews;


-- =====================================================
-- 10. REVIEW RESPONSE TIME ANALYSIS
-- =====================================================

SELECT
    COUNT(*) AS eligible_reviews,
    ROUND(
        AVG(
            TIMESTAMPDIFF(
                MINUTE,
                review_creation_date,
                review_answer_timestamp
            )
        ) / 60,
        2
    ) AS average_response_hours,
    ROUND(
        MAX(
            TIMESTAMPDIFF(
                MINUTE,
                review_creation_date,
                review_answer_timestamp
            )
        ) / 60,
        2
    ) AS maximum_response_hours
FROM order_reviews
WHERE review_creation_date IS NOT NULL
  AND review_answer_timestamp IS NOT NULL;


-- =====================================================
-- 11. REVIEW SCORE BY ORDER STATUS
-- =====================================================

SELECT
    o.order_status,
    r.review_score,
    COUNT(*) AS total_reviews
FROM order_reviews r
JOIN orders o
    ON r.order_id = o.order_id
GROUP BY
    o.order_status,
    r.review_score
ORDER BY o.order_status, r.review_score;


-- =====================================================
-- 12. MONTHLY REVIEW TREND
-- =====================================================

SELECT
    DATE_FORMAT(review_creation_date, '%Y-%m') AS year_month,
    COUNT(*) AS total_reviews,
    ROUND(AVG(review_score), 2) AS average_review_score
FROM order_reviews
WHERE review_creation_date IS NOT NULL
GROUP BY DATE_FORMAT(review_creation_date, '%Y-%m')
ORDER BY year_month;


-- =====================================================
-- 13. REVIEW SCORE DISTRIBUTION BY YEAR
-- =====================================================

SELECT
    YEAR(review_creation_date) AS review_year,
    review_score,
    COUNT(*) AS total_reviews
FROM order_reviews
WHERE review_creation_date IS NOT NULL
GROUP BY
    YEAR(review_creation_date),
    review_score
ORDER BY review_year, review_score;


-- =====================================================
-- 14. REVIEW SCORE VALIDATION
-- =====================================================

SELECT
    SUM(review_score < 1 OR review_score > 5) AS invalid_review_scores,
    SUM(review_score IS NULL) AS missing_review_scores
FROM order_reviews;


-- =====================================================
-- 15. REVIEW RESPONSE DATE VALIDATION
-- =====================================================

SELECT
    COUNT(*) AS response_before_review_creation
FROM order_reviews
WHERE review_answer_timestamp < review_creation_date;


-- =====================================================
-- END OF REVIEW ANALYSIS
-- =====================================================
