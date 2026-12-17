import os, requests, psycopg2
from dotenv import load_dotenv

load_dotenv()  # lit ton fichier .env

# Villes du Souss-Massa : (latitude, longitude)
CITIES = {"Agadir": (30.42, -9.60), "Taroudant": (30.47, -8.88), "Tiznit": (29.70, -9.73)}
URL = "https://archive-api.open-meteo.com/v1/archive"

# Connexion à Postgres
conn = psycopg2.connect(host="localhost", port=5432,
    dbname=os.getenv("POSTGRES_DB"), user=os.getenv("POSTGRES_USER"),
    password=os.getenv("POSTGRES_PASSWORD"))
cur = conn.cursor()

for city, (lat, lon) in CITIES.items():
    # 1) Appel de l'API météo
    r = requests.get(URL, params={"latitude": lat, "longitude": lon,
        "start_date": "2024-01-01", "end_date": "2026-12-01",
        "daily": "temperature_2m_max,temperature_2m_min,precipitation_sum,et0_fao_evapotranspiration",
        "timezone": "Africa/Casablanca"}, timeout=60)
    r.raise_for_status()
    d = r.json()["daily"]

    # 2) Mise en forme : une ligne par jour
    rows = list(zip([city]*len(d["time"]), d["time"], d["temperature_2m_max"],
        d["temperature_2m_min"], d["precipitation_sum"], d["et0_fao_evapotranspiration"]))

    # 3) Insertion (sans doublons grâce à la clé primaire)
    cur.executemany("""INSERT INTO raw.weather_daily (city,date,temp_max,temp_min,precip_mm,et0_mm)
        VALUES (%s,%s,%s,%s,%s,%s) ON CONFLICT (city,date) DO NOTHING""", rows)
    print(f"{city}: {len(rows)} lignes")

conn.commit()  # valide l'enregistrement
conn.close()