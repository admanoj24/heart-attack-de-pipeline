-- HEART DISEASE BY CHEST PAIN TYPE
SELECT
    cp.cp_label,
    COUNT(*) AS total_patients,
    SUM(f.num) AS heart_disease_count,
    ROUND(SUM(f.num) * 100.0 / COUNT(*), 2) AS heart_disease_percentage
FROM final.fact_heart_attack f
JOIN final.dim_chest_pain cp ON cp.cp_id = f.cp_id
GROUP BY cp.cp_label
ORDER BY heart_disease_percentage DESC;

-- AVERAGE CHOLESTEROL BY CHEST PAIN TYPE
SELECT
    cp.cp_label,
    ROUND(AVG(f.chol), 2) AS avg_cholesterol
FROM final.fact_heart_attack f
JOIN final.dim_chest_pain cp ON cp.cp_id = f.cp_id
WHERE f.chol IS NOT NULL
GROUP BY cp.cp_label
ORDER BY avg_cholesterol DESC;

-- AVERAGE MAX HEART RATE BY CHEST PAIN TYPE
SELECT
    cp.cp_label,
    ROUND(AVG(f.thalach), 2) AS avg_max_heart_rate
FROM final.fact_heart_attack f
JOIN final.dim_chest_pain cp ON cp.cp_id = f.cp_id
WHERE f.thalach IS NOT NULL
GROUP BY cp.cp_label
ORDER BY avg_max_heart_rate DESC;