import csv
from src.sql_utils import read_sql_file
import os
BASE_DIR = os.getenv("PROJECT_DIR", os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
def initialize_batch_tracker(cur):
    batch_ddl_query = read_sql_file("sql/ddl/04_create_batch_tracker.sql")
    cur.execute(batch_ddl_query)
    print("Batch tracker initialized!")

def start_batch(cur):
    cur.execute("""
        INSERT INTO raw.batch_runs (status, start_time)
        VALUES ('running', NOW())
        RETURNING batch_id;
    """)
    batch_id = cur.fetchone()[0]
    return batch_id

def end_batch(cur, batch_id, status, error_message=None):
    cur.execute("""
        UPDATE raw.batch_runs
        SET status = %s,
            end_time = NOW(),
            error_message = %s
        WHERE batch_id = %s;
    """, (status, error_message, batch_id))

def load_incremental_raw(cur, batch_id, file_path):
    incremental_dml_query = read_sql_file("sql/dml/04_load_incremental.sql")
    full_path = os.path.join(BASE_DIR, file_path)
    print(f"Loading new CSV for batch {batch_id}...")
    with open(full_path, "r") as file:
        rows = csv.DictReader(file)
        for row in rows:
            row = {k.strip(): v.strip() for k, v in row.items()}
            cur.execute(incremental_dml_query, (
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
                row["num"],
                batch_id
            ))
    print(f"Incremental raw loaded for batch {batch_id}!")

def load_incremental_stg(cur):
    stg_dml_query = read_sql_file("sql/dml/02_load_stg_tables.sql")
    cur.execute(stg_dml_query)
    print("Incremental staging loaded!")

def load_incremental_final(cur):
    final_dml_query = read_sql_file("sql/dml/03_load_final_tables.sql")
    cur.execute(final_dml_query)
    print("Incremental final loaded!")