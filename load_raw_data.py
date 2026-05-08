import pandas as pd
from sqlalchemy import create_engine
import urllib

params = urllib.parse.quote_plus(
    "DRIVER={ODBC Driver 17 for SQL Server};"
    "SERVER=ASHISH\\SQLEXPRESS;"
    "DATABASE=movie_analytics_db;"
    "Trusted_Connection=yes;"
)

engine = create_engine(f"mssql+pyodbc:///?odbc_connect={params}")

base_path = "ml-latest-small"

files = {
    "movies.csv": "raw_movies",
    "ratings.csv": "raw_ratings",
    "tags.csv": "raw_tags",
    "links.csv": "raw_links"
}

for file, table in files.items():
    df = pd.read_csv(f"{base_path}/{file}")
    print(f"Loading {file} into raw.{table}...")
    df.to_sql(table, engine, schema="raw", if_exists="replace", index=False)
    print(f"Done: raw.{table}")

print("All raw tables loaded successfully!")