<div align="center">

# ❤️ Heart Attack Prediction — Data Engineering Pipeline

<img src="https://img.shields.io/badge/Records-294-red?style=for-the-badge&logo=databricks&logoColor=white"/>
<img src="https://img.shields.io/badge/PostgreSQL-4169E1?style=for-the-badge&logo=postgresql&logoColor=white"/>
<img src="https://img.shields.io/badge/Apache_Airflow-017CEE?style=for-the-badge&logo=Apache%20Airflow&logoColor=white"/>
<img src="https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white"/>
<img src="https://img.shields.io/badge/Docker-2496ED?style=for-the-badge&logo=docker&logoColor=white"/>

<br/>
<br/>

> **An end-to-end ETL pipeline** that ingests, transforms, and warehouses 294 patient records of heart attack prediction data into a star-schema data warehouse — orchestrated with Apache Airflow and Docker.

</div>

---

## 📌 Table of Contents

- [📊 Project Overview](#-project-overview)
- [🔢 Key Metrics at a Glance](#-key-metrics-at-a-glance)
- [🗂️ Project Structure](#️-project-structure)
- [🧹 Data Profiling Findings](#-data-profiling-findings)
- [⭐ Star Schema Design](#-star-schema-design)
- [⚙️ ETL Pipeline](#️-etl-pipeline)
- [🚀 How to Run](#-how-to-run)
- [📈 Key Findings & Insights](#-key-findings--insights)
- [🌬️ Airflow Orchestration](#️-airflow-orchestration)

---

## 📊 Project Overview

This project builds an **end-to-end ETL data pipeline** for Heart Attack Prediction data. It follows the **Medallion Architecture** (Raw → Staging → Warehouse) and uses a **Star Schema** optimized for fast analytical queries.

| Property         | Value                                    |
| ---------------- | ---------------------------------------- |
| 📁 Source        | Heart Attack Prediction Dataset (Kaggle) |
| 🗄️ Database      | PostgreSQL                               |
| 🔢 Total Records | 294                                      |
| 🧱 Architecture  | Medallion (Raw → Staging → Warehouse)    |
| 🌐 Orchestration | Apache Airflow (Dockerized)              |
| 🐍 Language      | Python + SQL                             |

---

## 🔢 Key Metrics at a Glance

<div align="center">

| 🧑‍⚕️ Total Patients | ❤️ Heart Disease | 💚 No Heart Disease |   📊 Avg Age   |
| :---------------: | :--------------: | :-----------------: | :------------: |
|      **293**      | **106 (36.18%)** |  **187 (63.82%)**   | **47.8 years** |

</div>

---

## 🗂️ Project Structure

```
heart_attack_de/
│
├── 📁 airflow/                     → Airflow + Docker
│   ├── dags/
│   │   └── heart_attack_dag.py    → Airflow DAG definition
│   ├── logs/                      → Airflow execution logs
│   ├── plugins/                   → Airflow plugins
│   ├── .env                       → Airflow UID config
│   └── docker-compose.yml         → Docker configuration
│
├── 📁 data/
│   ├── raw/                       → Full load CSV
│   │   └── data.csv
│   └── new/                       → Incremental CSV
│       └── data_new.csv
│
├── 📁 database/                   → Database connection
│   ├── __init__.py
│   └── postgresql.py
│
├── 📁 etl/                        → ETL pipeline logic
│   ├── __init__.py
│   ├── load_raw.py                → Extract CSV → Raw layer
│   ├── load_stg.py                → Transform → Staging layer
│   ├── load_final.py              → Load → Warehouse layer
│   └── load_incremental.py        → Incremental load + batch tracker
│
├── 📁 sql/
│   ├── ddl/                       → Table creation queries
│   │   ├── 01_create_raw_tables.sql
│   │   ├── 02_create_stg_tables.sql
│   │   ├── 03_create_final_tables.sql
│   │   └── 04_create_batch_tracker.sql
│   └── dml/                       → Data insertion queries
│       ├── 01_load_raw_tables.sql
│       ├── 02_load_stg_tables.sql
│       ├── 03_load_final_tables.sql
│       └── 04_load_incremental.sql
│
├── 📁 profiling/
│   └── profiling.py               → Data profiling script
│
├── 📁 analysis/                   → Analytical queries
│   ├── 01_kpi_metrics.sql
│   ├── 02_age_group_analysis.sql
│   ├── 03_gender_analysis.sql
│   ├── 04_chest_pain_analysis.sql
│   └── 05_blood_pressure_analysis.sql
│
├── 📁 src/                        → Utility functions
│   ├── __init__.py
│   └── sql_utils.py
│
├── main.py                        → Pipeline entry point
└── README.md                      → Project documentation
```

---

## 🧹 Data Profiling Findings

| Column       | Issue Found          | Action Taken                  |
| ------------ | -------------------- | ----------------------------- |
| `ca`         | 291 '?' values (99%) | Kept as NULL (too sparse)     |
| `thal`       | 266 '?' values (90%) | NULLIF → NULL                 |
| `slope`      | 190 '?' values (65%) | NULLIF → NULL                 |
| `chol`       | 23 '?' values (8%)   | NULLIF → NULL                 |
| `fbs`        | 8 '?' values (3%)    | NULLIF → NULL                 |
| `Duplicates` | 1 duplicate record   | Removed using SELECT DISTINCT |
| `num column` | Trailing whitespace  | Fixed using TRIM()            |

> 🔍 Run `profiling/profiling.py` for the complete data profiling report.

---

## ⭐ Star Schema Design

```
                    ┌─────────────────┐
                    │   dim_patient   │  → WHO
                    └────────┬────────┘
                             │
  ┌──────────────┐  ┌────────▼────────┐  ┌─────────────────┐
  │dim_chest_pain│─►│fact_heart_attack│◄─│  dim_diagnosis  │
  └──────────────┘  └────────┬────────┘  └─────────────────┘
    (WHAT type)              │               (WHAT result)
                             │
                    ┌────────▼────────┐
                    │    dim_thal     │
                    └─────────────────┘
                      (WHAT condition)
```

### Why Star Schema?

- ⚡ **Fast analytical queries** — minimal joins needed
- 🔁 **No data redundancy** — dimensions stored once
- 👁️ **Easy to understand** — business-friendly structure
- 🏭 **Industry standard** — battle-tested for data warehouses

---

## ⚙️ ETL Pipeline

```
┌──────────────────────────────────────────────────────────────┐
│                        ETL PIPELINE                          │
│                                                              │
│  📥 EXTRACT         🔄 TRANSFORM          📤 LOAD           │
│  ─────────          ───────────          ──────              │
│  CSV File     →    Replace ? with   →   dim tables first     │
│  294 rows          NULL values           fact table last     │
│  TEXT only         Type casting          Referential         │
│                    Dedup (DISTINCT)       integrity          │
│                    TRIM spaces           maintained          │
└──────────────────────────────────────────────────────────────┘
```

| Phase           | Source         | Destination            | Key Operations                          |
| --------------- | -------------- | ---------------------- | --------------------------------------- |
| **Extract**     | CSV (294 rows) | `raw.raw_heart_attack` | Load as TEXT, no transforms             |
| **Transform**   | Raw layer      | `stg.stg_heart_attack` | Type casting, NULLIF, dedup, TRIM       |
| **Load**        | Staging layer  | Final warehouse tables | Star schema load, referential integrity |
| **Incremental** | New CSV files  | Warehouse              | Batch tracking, ON CONFLICT DO NOTHING  |

---

## 🛠️ Technologies Used

| Tool           | Purpose                      |
| -------------- | ---------------------------- |
| Python         | ETL pipeline development     |
| PostgreSQL     | Data warehouse storage       |
| psycopg2       | Python-PostgreSQL connection |
| Apache Airflow | Pipeline orchestration       |
| Docker         | Airflow containerization     |
| pgAdmin        | Database management          |

---

## 🚀 How to Run

### 1️⃣ Prerequisites

```bash
pip install psycopg2 pandas
```

### 2️⃣ Setup Database

1. Open **pgAdmin**
2. Create a database named: `heart_attack_db`
3. Update your credentials in `database/postgresql.py`

### 3️⃣ Place CSV Files

```
data/raw/data.csv          ← full load
data/new/data_new.csv      ← incremental load
```

### 4️⃣ Run Full Load Pipeline

```bash
# Activate virtual environment
venv\Scripts\activate        # Windows
source venv/bin/activate     # macOS / Linux

# Run the ETL pipeline
python main.py
```

### ✅ Expected Output

```
Database Connected Successfully
Loading CSV...
Raw layer loaded!
RAW layer loaded successfully
Staging layer loaded!
STAGING layer loaded successfully
Final layer loaded!
WAREHOUSE layer loaded successfully
Batch tracker initialized!
Batch 1 started!
Incremental raw loaded for batch 1!
Incremental staging loaded!
Incremental final loaded!
Batch 1 completed successfully!
```

### 5️⃣ Run Data Profiling

```bash
python profiling/profiling.py
```

### 6️⃣ Run Analysis Queries

```
Open analysis/ folder in pgAdmin
Run each .sql file one by one
```

---

## 🌬️ Airflow Orchestration

### Prerequisites

- ✅ Docker Desktop installed and running

### Start Airflow

```bash
cd airflow
docker-compose up -d
```

### Access Airflow UI

| Setting     | Value                   |
| ----------- | ----------------------- |
| 🌐 URL      | `http://localhost:8080` |
| 👤 Username | `airflow`               |
| 🔑 Password | `airflow`               |

### DAG Overview

| Property  | Value                                         |
| --------- | --------------------------------------------- |
| DAG ID    | `heart_attack_pipeline`                       |
| Schedule  | `@daily`                                      |
| Task 1    | `extract_raw_layer` — Load CSV to raw table   |
| Task 2    | `transform_stg_layer` — Clean data in staging |
| Task 3    | `load_warehouse_layer` — Load star schema     |
| Task 4    | `incremental_load` — Load new records only    |
| Task Flow | `extract → transform → load → incremental`    |

### Stop Airflow

```bash
docker-compose down
```

---

## 📈 Key Findings & Insights

| Insight               | Detail                                                        |
| --------------------- | ------------------------------------------------------------- |
| 🏥 Heart Disease Rate | 36.18% of patients have heart disease                         |
| 👴 Age Risk           | Heart disease patients avg 49.5 years vs 46.9 healthy         |
| 💓 Heart Rate         | Heart disease patients have lower max heart rate (128 vs 144) |
| 🩸 Cholesterol        | High cholesterol alone is not a reliable indicator            |
| 👨 Gender             | Males are more represented in the dataset (72%)               |

### 📊 Summary KPIs

```
🧑‍⚕️ Total Patients       →  293
❤️  Heart Disease         →  106 (36.18%)
💚  No Heart Disease      →  187 (63.82%)
📊  Avg Age (Disease)     →  49.48 years
📊  Avg Age (No Disease)  →  46.88 years
💓  Avg Max HR (Disease)  →  128.76 bpm
💓  Avg Max HR (Healthy)  →  144.92 bpm
```

---

## 📦 Dataset

- **Source:** [Heart Attack Prediction Dataset — Kaggle](https://www.kaggle.com/datasets)
- **Records:** 294
- **Columns:** 14

---

<div align="center">

**Built with ❤️ by Manoj Adhikari using Python · PostgreSQL · Apache Airflow · Docker**

</div>
