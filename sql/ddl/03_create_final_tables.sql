CREATE SCHEMA IF NOT EXISTS final;

-- Dimension: Patient Demographics
CREATE TABLE IF NOT EXISTS final.dim_patient (
    patient_id      SERIAL PRIMARY KEY,
    age             SMALLINT NOT NULL,
    sex             SMALLINT NOT NULL,
    age_group       VARCHAR(10) NOT NULL
);

-- Dimension: Chest Pain Type
CREATE TABLE IF NOT EXISTS final.dim_chest_pain (
    cp_id       SERIAL PRIMARY KEY,
    cp_code     SMALLINT NOT NULL UNIQUE,
    cp_label    VARCHAR(50) NOT NULL
);

-- Dimension: Thalassemia
CREATE TABLE IF NOT EXISTS final.dim_thal (
    thal_id     SERIAL PRIMARY KEY,
    thal_code   SMALLINT NOT NULL UNIQUE,
    thal_label  VARCHAR(50) NOT NULL
);

-- Dimension: Diagnosis
CREATE TABLE IF NOT EXISTS final.dim_diagnosis (
    diagnosis_id    SERIAL PRIMARY KEY,
    num             SMALLINT NOT NULL UNIQUE,
    diagnosis_label VARCHAR(50) NOT NULL
);

-- Fact Table: Heart Attack Events
CREATE TABLE IF NOT EXISTS final.fact_heart_attack (
    fact_id         SERIAL PRIMARY KEY,
    patient_id      INT REFERENCES final.dim_patient(patient_id),
    cp_id           INT REFERENCES final.dim_chest_pain(cp_id),
    thal_id         INT REFERENCES final.dim_thal(thal_id),
    diagnosis_id    INT REFERENCES final.dim_diagnosis(diagnosis_id),
    trestbps        SMALLINT NULL,
    chol            SMALLINT NULL,
    fbs             SMALLINT NULL,
    restecg         SMALLINT NULL,
    thalach         SMALLINT NULL,
    exang           SMALLINT NULL,
    oldpeak         NUMERIC(5,2) NULL,
    slope           SMALLINT NULL,
    num             SMALLINT NULL
);