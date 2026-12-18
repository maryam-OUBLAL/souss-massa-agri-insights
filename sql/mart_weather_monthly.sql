CREATE OR REPLACE VIEW marts.mart_weather_monthly AS
SELECT
  city,
  year,
  month,
  campagne,
  ROUND(AVG(temp_moy), 1)            AS temp_moy,
  MAX(temp_max)                      AS temp_max_record,
  ROUND(SUM(precip_mm), 1)           AS pluie_totale_mm,
  COUNT(*) FILTER (WHERE precip_mm >= 1) AS jours_de_pluie,
  ROUND(SUM(et0_mm), 1)              AS et0_total_mm,
  ROUND(SUM(bilan_hydrique_mm), 1)   AS bilan_hydrique_mm
FROM staging.stg_weather_daily
GROUP BY city, year, month, campagne;