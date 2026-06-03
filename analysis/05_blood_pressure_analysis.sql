-- HEART DISEASE BY BLOOD PRESSURE CATEGORY
SELECT
    CASE
        WHEN f.trestbps < 120 THEN 'Normal'
        WHEN f.trestbps BETWEEN 120 AND 129 THEN 'Elevated'
        WHEN f.trestbps BETWEEN 130 AND 139 THEN 'Stage1 Hypertension'
        ELSE 'Stage2 Hypertension'
    END AS bp_category,
    COUNT(*) AS total_patients,
    SUM(f.num) AS heart_disease_count,
    ROUND(SUM(f.num) * 100.0 / COUNT(*), 2) AS heart_disease_percentage
FROM final.fact_heart_attack f
WHERE f.trestbps IS NOT NULL
GROUP BY bp_category
ORDER BY heart_disease_percentage DESC;

-- AVERAGE CHOLESTEROL BY BLOOD PRESSURE CATEGORY
SELECT
    CASE
        WHEN f.trestbps < 120 THEN 'Normal'
        WHEN f.trestbps BETWEEN 120 AND 129 THEN 'Elevated'
        WHEN f.trestbps BETWEEN 130 AND 139 THEN 'Stage1 Hypertension'
        ELSE 'Stage2 Hypertension'
    END AS bp_category,
    ROUND(AVG(f.chol), 2) AS avg_cholesterol,
    ROUND(AVG(f.thalach), 2) AS avg_max_heart_rate
FROM final.fact_heart_attack f
WHERE f.trestbps IS NOT NULL
AND f.chol IS NOT NULL
GROUP BY bp_category
ORDER BY avg_cholesterol DESC;