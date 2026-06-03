CREATE SCHEMA IF NOT EXISTS stg;

CREATE TABLE IF NOT EXISTS stg.stg_heart_attack (
    age         SMALLINT NULL,
    sex         SMALLINT NULL,
    cp          SMALLINT NULL,
    trestbps    SMALLINT NULL,
    chol        SMALLINT NULL,
    fbs         SMALLINT NULL,
    restecg     SMALLINT NULL,
    thalach     SMALLINT NULL,
    exang       SMALLINT NULL,
    oldpeak     NUMERIC(5,2) NULL,
    slope       SMALLINT NULL,
    ca          SMALLINT NULL,
    thal        SMALLINT NULL,
    num         SMALLINT NULL
);