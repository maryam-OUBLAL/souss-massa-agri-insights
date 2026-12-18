DROP VIEW IF EXISTS marts.mart_meteo_production;
CREATE VIEW marts.mart_meteo_production AS
WITH par_ville AS (
  SELECT city,
         split_part(campagne, '-', 2)::int AS annee,
         SUM(precip_mm)         AS pluie_mm,
         SUM(bilan_hydrique_mm) AS bilan_mm,
         AVG(temp_moy)          AS temp_moy
  FROM staging.stg_weather_daily
  GROUP BY city, campagne
),
meteo AS (
  SELECT annee,
         ROUND(AVG(pluie_mm)::numeric, 1) AS pluie_campagne_mm,
         ROUND(AVG(bilan_mm)::numeric, 1) AS bilan_campagne_mm,
         ROUND(AVG(temp_moy)::numeric, 1) AS temp_moy_campagne
  FROM par_ville
  GROUP BY annee
),
meteo_lag AS (
  SELECT *,
         LAG(pluie_campagne_mm) OVER (ORDER BY annee) AS pluie_annee_precedente_mm
  FROM meteo
)
SELECT p.culture, p.annee, p.production_t, p.rendement_t_ha, p.evolution_pct,
       m.pluie_campagne_mm, m.pluie_annee_precedente_mm,
       m.bilan_campagne_mm, m.temp_moy_campagne
FROM marts.mart_production_annuelle p
JOIN meteo_lag m ON m.annee = p.annee
WHERE p.annee >= 2012;