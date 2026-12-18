import os, re, unicodedata
import pandas as pd
from dotenv import load_dotenv
from sqlalchemy import create_engine

load_dotenv()

# 1) Lire le CSV téléchargé sur FAOSTAT
df = pd.read_csv("data/fao_production.csv", encoding="utf-8-sig")
print("Colonnes d'origine :", list(df.columns))

# 2) Nettoyer les noms de colonnes : "Code Élément" -> "code_element"
def clean(col):
    col = unicodedata.normalize("NFKD", col).encode("ascii", "ignore").decode()
    return re.sub(r"[^a-z0-9]+", "_", col.lower()).strip("_")
df.columns = [clean(c) for c in df.columns]

# 3) Se connecter à Postgres et écrire la table raw.fao_production
url = (f"postgresql+psycopg2://{os.getenv('POSTGRES_USER')}:{os.getenv('POSTGRES_PASSWORD')}"
       f"@localhost:5432/{os.getenv('POSTGRES_DB')}")
engine = create_engine(url)
df.to_sql("fao_production", engine, schema="raw", if_exists="replace", index=False)

print(f"{len(df)} lignes chargées dans raw.fao_production")
print(df.head())