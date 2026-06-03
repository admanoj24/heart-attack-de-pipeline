import csv
import os
from src.sql_utils import read_sql_file

BASE_DIR = os.getenv("PROJECT_DIR", os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

def initialize_raw_layer(cur):
    raw_ddl_query = read_sql_file("sql/ddl/01_create_raw_tables.sql")
    cur.execute(raw_ddl_query)
    cur.execute("TRUNCATE TABLE raw.raw_heart_attack;")

def load_raw_layer(cur):
    raw_dml_query = read_sql_file("sql/dml/01_load_raw_tables.sql")
    csv_path = os.path.join(BASE_DIR, "data/raw/data.csv")
    print("Loading CSV...")
    with open(csv_path, "r") as file:
        rows = csv.DictReader(file)
        for row in rows:
            row = {k.strip(): v.strip() for k, v in row.items()}
            cur.execute(raw_dml_query, (
                row["age"],
                row["sex"],
                row["cp"],
                row["trestbps"],
                row["chol"],
                row["fbs"],
                row["restecg"],
                row["thalach"],
                row["exang"],
                row["oldpeak"],
                row["slope"],
                row["ca"],
                row["thal"],
                row["num"]
            ))
    print("Raw layer loaded!")