INSERT INTO stg.stg_heart_attack
SELECT DISTINCT
    TRIM(age)::SMALLINT,
    TRIM(sex)::SMALLINT,
    TRIM(cp)::SMALLINT,
    NULLIF(TRIM(trestbps), '?')::SMALLINT,
    NULLIF(TRIM(chol), '?')::SMALLINT,
    NULLIF(TRIM(fbs), '?')::SMALLINT,
    NULLIF(TRIM(restecg), '?')::SMALLINT,
    NULLIF(TRIM(thalach), '?')::SMALLINT,
    NULLIF(TRIM(exang), '?')::SMALLINT,
    TRIM(oldpeak)::NUMERIC(5,2),
    NULLIF(TRIM(slope), '?')::SMALLINT,
    NULLIF(TRIM(ca), '?')::SMALLINT,
    NULLIF(TRIM(thal), '?')::SMALLINT,
    TRIM(num)::SMALLINT
FROM raw.raw_heart_attack;