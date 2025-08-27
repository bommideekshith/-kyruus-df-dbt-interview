import duckdb
import pandas as pd

def query_duckdb():
    con = duckdb.connect("/tmp/dev.duckdb")
    print("Available tables:", con.execute("SHOW TABLES").fetchall())
    df = con.execute("SELECT * FROM main.provider_address_agg").fetchdf()
    return df

if __name__ == "__main__":
    result = query_duckdb()
    print(result)