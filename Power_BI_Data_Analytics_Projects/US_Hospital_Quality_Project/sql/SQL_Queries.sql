-- ============================================================
-- US Hospital Quality and Patient Experience (CMS Care Compare, 2025-26)
-- 10 beginner-friendly SQL queries on the clean table: hospitals
-- Table = hospital_data_clean.csv (one row per hospital).
-- Works in SQLite, MySQL, PostgreSQL and SQL Server (small syntax changes for LIMIT/TOP).
-- The notebook runs all of these automatically (Section 7).
-- ============================================================

-- Q1: How many hospitals of each type are there?
SELECT hospital_type, COUNT(*) AS hospitals
FROM hospitals
GROUP BY hospital_type
ORDER BY hospitals DESC;

-- Q2: How are the star ratings spread? (only hospitals that have a rating)
SELECT overall_star_rating AS stars,
       COUNT(*) AS hospitals,
       ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 1) AS pct_of_rated
FROM hospitals
WHERE overall_star_rating IS NOT NULL
GROUP BY overall_star_rating
ORDER BY overall_star_rating;

-- Q3: Do for-profit, non-profit and government hospitals differ in stars?
SELECT ownership_group,
       COUNT(overall_star_rating) AS rated_hospitals,
       ROUND(AVG(overall_star_rating), 2) AS avg_stars,
       ROUND(100.0 * SUM(CASE WHEN overall_star_rating >= 4 THEN 1 ELSE 0 END) / COUNT(overall_star_rating), 1) AS pct_4_or_5_stars
FROM hospitals
WHERE overall_star_rating IS NOT NULL
GROUP BY ownership_group
ORDER BY avg_stars DESC;

-- Q4: Top 10 states by average star rating (states with at least 15 rated hospitals)
SELECT state_name, COUNT(overall_star_rating) AS rated_hospitals,
       ROUND(AVG(overall_star_rating), 2) AS avg_stars
FROM hospitals
WHERE overall_star_rating IS NOT NULL
GROUP BY state_name
HAVING COUNT(overall_star_rating) >= 15
ORDER BY avg_stars DESC, rated_hospitals DESC
LIMIT 10;

-- Q5: Bottom 10 states by average star rating (same rule)
SELECT state_name, COUNT(overall_star_rating) AS rated_hospitals,
       ROUND(AVG(overall_star_rating), 2) AS avg_stars
FROM hospitals
WHERE overall_star_rating IS NOT NULL
GROUP BY state_name
HAVING COUNT(overall_star_rating) >= 15
ORDER BY avg_stars ASC, rated_hospitals DESC
LIMIT 10;

-- Q6: Do better-rated hospitals have happier patients?
SELECT overall_star_rating AS stars,
       COUNT(recommend_definitely_pct) AS hospitals_with_survey,
       ROUND(AVG(recommend_definitely_pct), 1) AS avg_would_definitely_recommend_pct,
       ROUND(AVG(nurse_always_pct), 1) AS avg_nurse_always_pct
FROM hospitals
WHERE overall_star_rating IS NOT NULL
GROUP BY overall_star_rating
ORDER BY overall_star_rating;

-- Q7: Does having emergency services change the rating?
SELECT emergency_services, COUNT(overall_star_rating) AS rated_hospitals,
       ROUND(AVG(overall_star_rating), 2) AS avg_stars
FROM hospitals
WHERE overall_star_rating IS NOT NULL
GROUP BY emergency_services;

-- Q8: Birthing-friendly designation and rating (acute care hospitals only)
SELECT birthing_friendly, COUNT(overall_star_rating) AS rated_hospitals,
       ROUND(AVG(overall_star_rating), 2) AS avg_stars
FROM hospitals
WHERE overall_star_rating IS NOT NULL AND hospital_type = 'Acute Care Hospitals'
GROUP BY birthing_friendly;

-- Q9: Readmissions - what share of hospitals is WORSE than the national rate, by ownership?
SELECT ownership_group,
       COUNT(*) AS hospitals_with_readmission_data,
       ROUND(AVG(readmission_rate_pct), 2) AS avg_readmission_rate_pct,
       ROUND(100.0 * SUM(CASE WHEN readmission_vs_national = 'Worse' THEN 1 ELSE 0 END) / COUNT(*), 1) AS pct_worse_than_national
FROM hospitals
WHERE readmission_vs_national IN ('Better', 'No different', 'Worse')
GROUP BY ownership_group
ORDER BY pct_worse_than_national DESC;

-- Q10: 10 hospitals with the lowest "would definitely recommend" score (at least 300 completed surveys)
SELECT hospital_name, city, state, overall_star_rating AS stars,
       recommend_definitely_pct, completed_surveys
FROM hospitals
WHERE recommend_definitely_pct IS NOT NULL AND completed_surveys >= 300
ORDER BY recommend_definitely_pct ASC, completed_surveys DESC
LIMIT 10;
