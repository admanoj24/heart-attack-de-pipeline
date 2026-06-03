-- TOTAL PATIENTS
SELECT COUNT(*) AS total_patients
FROM final.fact_heart_attack;

-- TOTAL WITH HEART DISEASE VS WITHOUT
SELECT
    d.diagnosis_label,
    COUNT(*) AS total,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER(), 2) AS percentage
FROM final.fact_heart_attack f
JOIN final.dim_diagnosis d ON d.diagnosis_id = f.diagnosis_id
GROUP BY d.diagnosis_label;

-- AVERAGE AGE OF PATIENTS
SELECT
    d.diagnosis_label,
    ROUND(AVG(p.age), 2) AS avg_age
FROM final.fact_heart_attack f
JOIN final.dim_patient p ON p.patient_id = f.patient_id
JOIN final.dim_diagnosis d ON d.diagnosis_id = f.diagnosis_id
GROUP BY d.diagnosis_label;

-- AVERAGE CHOLESTEROL BY DIAGNOSIS
SELECT
    d.diagnosis_label,
    ROUND(AVG(f.chol), 2) AS avg_cholesterol
FROM final.fact_heart_attack f
JOIN final.dim_diagnosis d ON d.diagnosis_id = f.diagnosis_id
WHERE f.chol IS NOT NULL
GROUP BY d.diagnosis_label;

-- AVERAGE MAX HEART RATE BY DIAGNOSIS
SELECT
    d.diagnosis_label,
    ROUND(AVG(f.thalach), 2) AS avg_max_heart_rate
FROM final.fact_heart_attack f
JOIN final.dim_diagnosis d ON d.diagnosis_id = f.diagnosis_id
WHERE f.thalach IS NOT NULL
GROUP BY d.diagnosis_label;