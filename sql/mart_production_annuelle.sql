CREATE OR REPLACE VIEW marts.mart_production_annuelle AS
WITH base AS (
  SELECT
    CASE
      WHEN produit LIKE 'Tomates%'    THEN 'Tomates'
      WHEN produit LIKE 'Tangerines%' THEN 'Clementines'
      WHEN produit LIKE 'Piments%'    THEN 'Poivrons'
      ELSE produit
    END AS culture,
    annee, production_t, superficie_ha, rendement_t_ha
  FROM staging.stg_fao_production
)
SELECT
  culture,
  annee,
  production_t,
  superficie_ha,
  rendement_t_ha,
  LAG(production_t) OVER (PARTITION BY culture ORDER BY annee) AS production_n_1,
  ROUND(((production_t - LAG(production_t) OVER (PARTITION BY culture ORDER BY annee))
        / NULLIF(LAG(production_t) OVER (PARTITION BY culture ORDER BY annee), 0) * 100)::numeric, 1) AS evolution_pct
FROM base;