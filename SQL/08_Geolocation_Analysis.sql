
USE olist_ecommerce;

-- =====================================================
-- 01. BASIC DATASET OVERVIEW
-- =====================================================

SELECT *
FROM geolocation
LIMIT 10;

DESCRIBE geolocation;

SELECT COUNT(*) AS total_records
FROM geolocation;


-- =====================================================
-- 02. UNIQUE ZIP CODE PREFIXES AND LOCATIONS
-- =====================================================

SELECT
    COUNT(DISTINCT geolocation_zip_code_prefix) AS unique_zip_prefixes,
    COUNT(DISTINCT geolocation_city) AS unique_cities,
    COUNT(DISTINCT geolocation_state) AS unique_states
FROM geolocation;


-- =====================================================
-- 03. MISSING VALUE ANALYSIS
-- =====================================================

SELECT
    SUM(geolocation_zip_code_prefix IS NULL) AS missing_zip_prefix,
    SUM(geolocation_lat IS NULL) AS missing_latitude,
    SUM(geolocation_lng IS NULL) AS missing_longitude,
    SUM(geolocation_city IS NULL) AS missing_city,
    SUM(geolocation_state IS NULL) AS missing_state
FROM geolocation;


-- =====================================================
-- 04. DUPLICATE LOCATION RECORDS
-- =====================================================

SELECT
    geolocation_zip_code_prefix,
    geolocation_lat,
    geolocation_lng,
    geolocation_city,
    geolocation_state,
    COUNT(*) AS duplicate_count
FROM geolocation
GROUP BY
    geolocation_zip_code_prefix,
    geolocation_lat,
    geolocation_lng,
    geolocation_city,
    geolocation_state
HAVING COUNT(*) > 1;


-- =====================================================
-- 05. STATE-WISE GEOLOCATION DISTRIBUTION
-- =====================================================

SELECT
    geolocation_state,
    COUNT(*) AS total_records
FROM geolocation
GROUP BY geolocation_state
ORDER BY total_records DESC;


-- =====================================================
-- 06. CITY-WISE GEOLOCATION DISTRIBUTION
-- =====================================================

SELECT
    geolocation_city,
    geolocation_state,
    COUNT(*) AS total_records
FROM geolocation
GROUP BY geolocation_city, geolocation_state
ORDER BY total_records DESC
LIMIT 15;


-- =====================================================
-- 07. ZIP CODE PREFIX VALIDATION
-- =====================================================

SELECT
    MIN(geolocation_zip_code_prefix) AS minimum_zip_prefix,
    MAX(geolocation_zip_code_prefix) AS maximum_zip_prefix,
    SUM(geolocation_zip_code_prefix < 10000) AS prefixes_below_10000,
    SUM(geolocation_zip_code_prefix > 99999) AS prefixes_above_99999
FROM geolocation;


-- =====================================================
-- 08. LATITUDE AND LONGITUDE RANGE
-- =====================================================

SELECT
    MIN(geolocation_lat) AS minimum_latitude,
    MAX(geolocation_lat) AS maximum_latitude,
    MIN(geolocation_lng) AS minimum_longitude,
    MAX(geolocation_lng) AS maximum_longitude
FROM geolocation;


-- =====================================================
-- 09. INVALID COORDINATE VALIDATION
-- =====================================================

SELECT
    SUM(geolocation_lat < -90 OR geolocation_lat > 90)
        AS invalid_latitude_records,
    SUM(geolocation_lng < -180 OR geolocation_lng > 180)
        AS invalid_longitude_records
FROM geolocation;


-- =====================================================
-- 10. STATE-WISE UNIQUE ZIP CODE PREFIXES
-- =====================================================

SELECT
    geolocation_state,
    COUNT(DISTINCT geolocation_zip_code_prefix) AS unique_zip_prefixes
FROM geolocation
GROUP BY geolocation_state
ORDER BY unique_zip_prefixes DESC;


-- =====================================================
-- 11. STATE-WISE CITY DISTRIBUTION
-- =====================================================

SELECT
    geolocation_state,
    COUNT(DISTINCT geolocation_city) AS unique_cities
FROM geolocation
GROUP BY geolocation_state
ORDER BY unique_cities DESC;


-- =====================================================
-- 12. ZIP CODE PREFIXES WITH MULTIPLE LOCATIONS
-- =====================================================

SELECT
    geolocation_zip_code_prefix,
    COUNT(*) AS location_records,
    COUNT(DISTINCT geolocation_city) AS unique_cities,
    COUNT(DISTINCT geolocation_state) AS unique_states
FROM geolocation
GROUP BY geolocation_zip_code_prefix
HAVING COUNT(DISTINCT geolocation_city) > 1
ORDER BY location_records DESC
LIMIT 15;


-- =====================================================
-- END OF GEOLOCATION ANALYSIS
-- =====================================================
