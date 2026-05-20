import pandas as pd
from sqlalchemy import create_engine

# ====================================
# LOAD IPL DATASET
# ====================================

df = pd.read_csv(
    "data/raw/matches.csv",
    encoding="latin1"
)

# ====================================
# BASIC VALIDATION
# ====================================

print("Dataset Shape:")
print(df.shape)

print("\nColumns:")
print(df.columns)

print("\nFirst 5 Rows:")
print(df.head())

# ====================================
# SQL SERVER CONNECTION
# ====================================

server = r"MSI\SQLEXPRESS"
database = "IPLDB"

connection_string = (
    f"mssql+pyodbc://@{server}/{database}"
    "?driver=ODBC+Driver+17+for+SQL+Server"
    "&trusted_connection=yes"
)

engine = create_engine(connection_string)

# ====================================
# LOAD DATA INTO SQL SERVER
# ====================================

print("\nLoading IPL data into SQL Server...")

df.to_sql(
    name="ipl_matches",
    con=engine,
    if_exists="replace",
    index=False,
    chunksize=1000
)

print("\nData loaded successfully!")