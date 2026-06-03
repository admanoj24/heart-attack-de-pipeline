-- HEART DISEASE COUNT BY AGE GROUP
SELECT
    p.age_group,
    COUNT(*) AS total_patients,
    SUM(f.num) AS heart_disease_count,
    ROUND(SUM(f.num) * 100.0 / COUNT(*), 2) AS heart_disease_percentage
FROM final.fact_heart_attack f
JOIN final.dim_patient p ON p.patient_id = f.patient_id
GROUP BY p.age_group
ORDER BY p.age_group;

-- AVERAGE CHOLESTEROL BY AGE GROUP
SELECT
    p.age_group,
    ROUND(AVG(f.chol), 2) AS avg_cholesterol
FROM final.fact_heart_attack f
JOIN final.dim_patient p ON p.patient_id = f.patient_id
WHERE f.chol IS NOT NULL
GROUP BY p.age_group
ORDER BY p.age_group;

-- AVERAGE MAX HEART RATE BY AGE GROUP
SELECT
    p.age_group,
    ROUND(AVG(f.thalach), 2) AS avg_max_heart_rate
FROM final.fact_heart_attack f
JOIN final.dim_patient p ON p.patient_id = f.patient_id
WHERE f.thalach IS NOT NULL
GROUP BY p.age_group
ORDER BY p.age_group;