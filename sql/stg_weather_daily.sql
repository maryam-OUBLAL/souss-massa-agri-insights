CREATE OR REPLACE VIEW staging.stg_weather_daily AS
SELECT
  city,
  date,
  EXTRACT(YEAR  FROM date)::int  AS year,
  EXTRACT(MONTH FROM date)::int  AS month,
  CASE WHEN EXTRACT(MONTH FROM date) >= 9
       THEN EXTRACT(YEAR FROM date)::int || '-' || (EXTRACT(YEAR FROM date)::int + 1)
       ELSE (EXTRACT(YEAR FROM date)::int - 1) || '-' || EXTRACT(YEAR FROM date)::int
  END                                  AS campagne,
  temp_min,
  temp_max,
  ROUND((temp_min + temp_max) / 2, 1)  AS temp_moy,
  precip_mm,
  et0_mm,
  ROUND(precip_mm - et0_mm, 2)         AS bilan_hydrique_mm
FROM raw.weather_daily
WHERE temp_max IS NOT NULL;