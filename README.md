# 🌾 Souss-Massa Agri Insights

Tableau de bord décisionnel sur l'agriculture du Souss-Massa : **météo, production et impact de la sécheresse**.

## 🎯 Problématique
Le Souss-Massa est la 1ère région maraîchère et agrumicole du Maroc, mais aussi l'une des plus sèches.
**Question :** comment la pluie influence-t-elle la production agricole ?

## 🏗️ Architecture
```
API Open-Meteo ─┐
                ├─► Python (ingestion) ─► PostgreSQL ─► Metabase
CSV FAOSTAT  ───┘      raw ─► staging ─► marts
```
- **Ingestion** : Python (`requests`, `pandas`, `psycopg2`, `SQLAlchemy`)
- **Entrepôt** : PostgreSQL 16 sous Docker, en 3 couches (`raw`, `staging`, `marts`)
- **Transformations** : vues SQL (agrégations, pivot, fonctions de fenêtre `LAG`, `CORR`)
- **Visualisation** : Metabase (2 tableaux de bord, KPI, filtres interactifs)

## 📊 Données
| Source | Contenu | Période |
|---|---|---|
| Open-Meteo | Pluie, température, ET0 quotidiennes (Agadir, Taroudant, Tiznit) | 2010-2026 |
| FAOSTAT | Production, superficie, rendement de 7 cultures (Maroc) | 2010-2024 |

## 💡 Insights clés
1. **Déficit hydrique permanent** : en 2024, l'évaporation (ET0) a dépassé la pluie tous les mois, soit environ **-1 500 mm/an** par ville. L'agriculture dépend entièrement de l'irrigation.
2. **Les agrumes réagissent à la pluie avec un an de retard** : corrélation de **+0,54** (clémentines) et **+0,47** (oranges) avec la pluie de la campagne précédente, contre environ -0,2 pour l'année en cours.
3. **Les cultures sous serre résistent** : tomates, poivrons et pommes de terre ont une corrélation proche de 0 avec la pluie. La tomate est passée de **70 à 103 t/ha** entre 2010 et 2024.
4. **Recul des cultures gourmandes en eau** : fraises **-41 %** depuis 2010, et forte chute des agrumes en 2023-2024 après plusieurs années sèches.

## 🖼️ Aperçu
<img width="1407" height="812" alt="image" src="https://github.com/user-attachments/assets/4afdbc39-a581-4d3b-b590-de803b06061a" />
<img width="1390" height="750" alt="Capture d&#39;écran 2026-12-18 204618" src="https://github.com/user-attachments/assets/0df0286e-a930-4246-ac1e-3543b42187da" />
<img width="662" height="353" alt="image" src="https://github.com/user-attachments/assets/ec6287f6-eae7-4da2-b871-0a7e7f77a2f5" />
<img width="677" height="362" alt="image" src="https://github.com/user-attachments/assets/076ec0de-2f31-4fe2-afcc-e02a2a843537" />
<img width="687" height="360" alt="image" src="https://github.com/user-attachments/assets/0b1cf263-fac8-4c03-8fba-e2acdbd4ab6e" />



## ⚠️ Limites
- La production FAO est **nationale**, alors que la météo concerne 3 villes du Souss.
- Avec 13 années, les corrélations indiquent une **tendance**, pas une causalité.
- L'irrigation dépend aussi des barrages et des nappes, alimentés par la pluie de l'Atlas.

## 🚀 Lancer le projet
```bash
git clone https://github.com/maryam-OUBLAL/souss-massa-agri-insights.git
cd souss-massa-agri-insights
cp .env.example .env
docker compose up -d
python -m venv .venv && .venv\Scripts\activate
pip install -r requirements.txt
python ingestion/open_meteo.py
python ingestion/fao_production.py   # après avoir placé data/fao_production.csv
# Puis exécuter les fichiers du dossier sql/ dans l'ordre : stg_*, puis mart_*
```
Metabase : http://localhost:3000

## 👩‍💻 Auteure
Maryam Oublal, projet BI et data engineering.
