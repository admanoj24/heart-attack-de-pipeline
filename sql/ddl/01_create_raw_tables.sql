CREATE SCHEMA IF NOT EXISTS raw;

CREATE TABLE IF NOT EXISTS raw.raw_heart_attack (
    age         TEXT NULL,
    sex         TEXT NULL,
    cp          TEXT NULL,
    trestbps    TEXT NULL,
    chol        TEXT NULL,
    fbs         TEXT NULL,
    restecg     TEXT NULL,
    thalach     TEXT NULL,
    exang       TEXT NULL,
    oldpeak     TEXT NULL,
    slope       TEXT NULL,
    ca          TEXT NULL,
    thal        TEXT NULL,
    num         TEXT NULL,
    raw_loaded_at TIMESTAMP NOT NULL DEFAULT NOW()
);