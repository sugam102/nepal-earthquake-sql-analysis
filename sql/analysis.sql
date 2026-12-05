-- name: damage_distribution
SELECT damage_grade,
       COUNT(*) AS buildings,
       ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM buildings), 1) AS pct
FROM buildings
GROUP BY damage_grade
ORDER BY damage_grade;

-- name: severe_by_material
SELECT 'Mud mortar - stone' AS material, COUNT(*) AS buildings,
       ROUND(100.0 * AVG(damage_grade = 3), 1) AS pct_severe
FROM buildings WHERE has_superstructure_mud_mortar_stone = 1
UNION ALL
SELECT 'Adobe / mud', COUNT(*), ROUND(100.0 * AVG(damage_grade = 3), 1)
FROM buildings WHERE has_superstructure_adobe_mud = 1
UNION ALL
SELECT 'Cement mortar - brick', COUNT(*), ROUND(100.0 * AVG(damage_grade = 3), 1)
FROM buildings WHERE has_superstructure_cement_mortar_brick = 1
UNION ALL
SELECT 'Timber', COUNT(*), ROUND(100.0 * AVG(damage_grade = 3), 1)
FROM buildings WHERE has_superstructure_timber = 1
UNION ALL
SELECT 'RC non-engineered', COUNT(*), ROUND(100.0 * AVG(damage_grade = 3), 1)
FROM buildings WHERE has_superstructure_rc_non_engineered = 1
UNION ALL
SELECT 'RC engineered', COUNT(*), ROUND(100.0 * AVG(damage_grade = 3), 1)
FROM buildings WHERE has_superstructure_rc_engineered = 1
ORDER BY pct_severe DESC;

-- name: severe_by_floors
SELECT count_floors_pre_eq AS floors,
       COUNT(*) AS buildings,
       ROUND(100.0 * AVG(damage_grade = 3), 1) AS pct_severe
FROM buildings
GROUP BY count_floors_pre_eq
HAVING COUNT(*) >= 100
ORDER BY floors;

-- name: severe_by_age
SELECT CASE
         WHEN age <= 10 THEN '0-10'
         WHEN age <= 30 THEN '11-30'
         WHEN age <= 60 THEN '31-60'
         WHEN age < 995 THEN '61+'
         ELSE '995 (placeholder)'
       END AS age_group,
       COUNT(*) AS buildings,
       ROUND(100.0 * AVG(damage_grade = 3), 1) AS pct_severe
FROM buildings
GROUP BY age_group
ORDER BY MIN(age);

-- name: severe_by_region
SELECT geo_level_1_id AS region_id,
       COUNT(*) AS buildings,
       ROUND(100.0 * AVG(damage_grade = 3), 1) AS pct_severe
FROM buildings
GROUP BY geo_level_1_id
HAVING COUNT(*) >= 2000
ORDER BY pct_severe DESC
LIMIT 10;
