# 🌱 Souss-Massa Agri Insights

Tableau de bord décisionnel sur l'agriculture de la région Souss-Massa (Maroc) : production, exportations, météo et irrigation, de 2010 à 2025.

## 🎯 Objectif
Aider les acteurs agricoles d'Agadir à suivre la production, les exportations et l'effet du climat sur les cultures.

## 🛠️ Technologies
- **Python** (pandas, requests) : collecte des données ouvertes (HCP, FAO, Open-Meteo)
- **PostgreSQL** : entrepôt de données en schéma en étoile
- **dbt** : transformations et tests
- **Docker** : environnement reproductible
- **Power BI / Metabase** : tableau de bord

## 📁 Structure
​```
ingestion/   scripts de collecte Python
dbt/         modèles de transformation
dashboard/   fichier .pbix et captures
docker/      scripts d'initialisation SQL
docs/        documentation et KPI
​```

## 🚀 Lancer le projet
​```bash
docker compose up -d
python -m venv .venv
.venv\Scripts\activate
pip install -r requirements.txt
​```

## 📊 KPI
Voir [docs/kpi.md](docs/kpi.md).

## 👤 Auteur
Maryam Oublal