
-- =====================================================
-- PROJECT: Digital Media Content Performance & Audience Insights
-- DATABASE: digital_media_analytics
-- PURPOSE: Business Analysis using PostgreSQL
-- =====================================================


-- 1. TOP 10 ARTICLES BY PAGE VIEWS

SELECT
    a.title,
    a.category,
    COUNT(pv.id) AS total_views,
    ROUND(AVG(pv.view_time), 2) AS avg_read_time
FROM articles a
JOIN page_views pv
    ON a.id = pv.article_id
GROUP BY a.id, a.title, a.category
ORDER BY total_views DESC
LIMIT 10;


-- 2. CATEGORY-WISE PERFORMANCE

SELECT
    a.category,
    COUNT(pv.id) AS total_views,
    ROUND(AVG(pv.view_time), 2) AS avg_read_time
FROM articles a
JOIN page_views pv
    ON a.id = pv.article_id
GROUP BY a.category
ORDER BY total_views DESC;


-- 3. TRAFFIC SOURCE ANALYSIS

SELECT
    referrer,
    COUNT(*) AS total_views,
    ROUND(AVG(view_time), 2) AS avg_read_time,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM page_views), 2
    ) AS traffic_percentage
FROM page_views
GROUP BY referrer
ORDER BY total_views DESC;


-- 4. AUDIENCE AGE GROUP ANALYSIS

SELECT
    r.age_group,
    COUNT(pv.id) AS total_views,
    COUNT(DISTINCT r.id) AS unique_readers
FROM page_views pv
JOIN readers r
    ON pv.reader_id = r.id
GROUP BY r.age_group
ORDER BY total_views DESC;


-- 5. COUNTRY-WISE AUDIENCE ANALYSIS

SELECT
    r.country,
    COUNT(pv.id) AS total_views,
    COUNT(DISTINCT r.id) AS unique_readers
FROM page_views pv
JOIN readers r
    ON pv.reader_id = r.id
GROUP BY r.country
ORDER BY total_views DESC
LIMIT 10;


-- 6. SUBSCRIPTION TYPE ANALYSIS

SELECT
    subscription_type,
    COUNT(*) AS total_subscribers,
    COUNT(*) FILTER (WHERE is_active = TRUE) AS active_subscribers,
    COUNT(*) FILTER (WHERE is_active = FALSE) AS inactive_subscribers
FROM subscriptions
GROUP BY subscription_type
ORDER BY total_subscribers DESC;


-- 7. PAYMENT METHOD ANALYSIS

SELECT
    payment_method,
    COUNT(*) AS total_subscriptions,
    COUNT(*) FILTER (WHERE is_active = TRUE) AS active_subscriptions
FROM subscriptions
GROUP BY payment_method
ORDER BY total_subscriptions DESC;


-- 8. ANONYMOUS VS REGISTERED READERS

SELECT
    CASE
        WHEN r.is_anonymous = TRUE THEN 'Anonymous'
        WHEN r.is_anonymous = FALSE THEN 'Registered'
        ELSE 'Unknown'
    END AS reader_type,
    COUNT(pv.id) AS total_views,
    ROUND(AVG(pv.view_time), 2) AS avg_read_time
FROM page_views pv
LEFT JOIN readers r
    ON pv.reader_id = r.id
GROUP BY reader_type
ORDER BY total_views DESC;
