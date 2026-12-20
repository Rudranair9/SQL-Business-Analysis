import sqlite3
import pandas as pd

# Connect to a local SQLite database file (created automatically)
conn = sqlite3.connect("business_sales.db")

# 1. Load schema and insert sample data
with open("schema_and_data.sql", "r") as f:
    conn.executescript(f.read())

print("Database created and sample data loaded successfully!\n")

# 2. Read and execute each query in business_queries.sql
with open("business_queries.sql", "r") as f:
    sql_content = f.read()

queries = [q.strip() for q in sql_content.split(";") if q.strip()]

for i, query in enumerate(queries, 1):
    print(f"=== QUERY {i} ===")
    df = pd.read_sql_query(query, conn)
    print(df.to_string(index=False))
    print()

conn.close()