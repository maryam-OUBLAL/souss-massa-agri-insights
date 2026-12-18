CREATE OR REPLACE VIEW staging.stg_fao_production AS
SELECT
  produit,
  annee::int AS annee,
  MAX(valeur) FILTER (WHERE element = 'Production')     AS production_t,
  MAX(valeur) FILTER (WHERE element LIKE 'Superficie%') AS superficie_ha,
  ROUND((MAX(valeur) FILTER (WHERE element = 'Rendement') / 1000)::numeric, 1) AS rendement_t_ha
FROM raw.fao_production
GROUP BY produit, annee;