-- DIMENSIONS
INSERT INTO final.dim_patient (age, sex, age_group)
SELECT DISTINCT
    age,
    sex,
    CASE
        WHEN age < 40 THEN '<40'
        WHEN age BETWEEN 40 AND 49 THEN '40-50'
        WHEN age BETWEEN 50 AND 59 THEN '50-60'
        ELSE '60+'
    END AS age_group
FROM stg.stg_heart_attack
WHERE age IS NOT NULL
AND sex IS NOT NULL
ON CONFLICT DO NOTHING;

INSERT INTO final.dim_chest_pain (cp_code, cp_label)
SELECT DISTINCT
    cp,
    CASE
        WHEN cp = 1 THEN 'Typical Angina'
        WHEN cp = 2 THEN 'Atypical Angina'
        WHEN cp = 3 THEN 'Non-Anginal Pain'
        WHEN cp = 4 THEN 'Asymptomatic'
    END AS cp_label
FROM stg.stg_heart_attack
WHERE cp IS NOT NULL
ON CONFLICT DO NOTHING;

INSERT INTO final.dim_thal (thal_code, thal_label)
SELECT DISTINCT
    thal,
    CASE
        WHEN thal = 3 THEN 'Normal'
        WHEN thal = 6 THEN 'Fixed Defect'
        WHEN thal = 7 THEN 'Reversible Defect'
    END AS thal_label
FROM stg.stg_heart_attack
WHERE thal IS NOT NULL
ON CONFLICT DO NOTHING;

INSERT INTO final.dim_diagnosis (num, diagnosis_label)
SELECT DISTINCT
    num,
    CASE
        WHEN num = 0 THEN 'No Heart Disease'
        WHEN num = 1 THEN 'Heart Disease Present'
    END AS diagnosis_label
FROM stg.stg_heart_attack
WHERE num IS NOT NULL
ON CONFLICT DO NOTHING;

-- FACT
INSERT INTO final.fact_heart_attack (
    patient_id,
    cp_id,
    thal_id,
    diagnosis_id,
    trestbps,
    chol,
    fbs,
    restecg,
    thalach,
    exang,
    oldpeak,
    slope,
    num
)
SELECT
    p.patient_id,
    cp.cp_id,
    t.thal_id,
    d.diagnosis_id,
    s.trestbps,
    s.chol,
    s.fbs,
    s.restecg,
    s.thalach,
    s.exang,
    s.oldpeak,
    s.slope,
    s.num
FROM stg.stg_heart_attack s
JOIN final.dim_patient p
    ON p.age = s.age
    AND p.sex = s.sex
JOIN final.dim_chest_pain cp
    ON cp.cp_code = s.cp
LEFT JOIN final.dim_thal t
    ON t.thal_code = s.thal
JOIN final.dim_diagnosis d
    ON d.num = s.num
WHERE s.num IS NOT NULL;