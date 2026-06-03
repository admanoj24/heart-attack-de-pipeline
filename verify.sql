-- check raw
SELECT COUNT(*) FROM raw.raw_heart_attack;

-- check staging
SELECT COUNT(*) FROM stg.stg_heart_attack;

-- check dimensions
SELECT * FROM final.dim_patient LIMIT 5;
SELECT * FROM final.dim_chest_pain;
SELECT * FROM final.dim_thal;
SELECT * FROM final.dim_diagnosis;

-- check fact
SELECT COUNT(*) FROM final.fact_heart_attack;


-- check batch runs table
SELECT * FROM raw.batch_runs;

-- check new rows in raw (batch 5)
SELECT COUNT(*) FROM raw.raw_heart_attack WHERE batch_id = 5;

-- check total rows now
SELECT COUNT(*) FROM raw.raw_heart_attack;
SELECT COUNT(*) FROM stg.stg_heart_attack;
SELECT COUNT(*) FROM final.fact_heart_attack;