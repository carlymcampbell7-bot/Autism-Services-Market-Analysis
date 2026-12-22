-- what: opportunity quadrants
CREATE OR REPLACE TABLE `my-project-363636-516904.autism_market.opportunity_quadrants` AS
WITH medians AS (
  SELECT
    APPROX_QUANTILES(rate_growth_pct, 2)[OFFSET(1)] AS med_growth,
    APPROX_QUANTILES(postings_per_1000_students, 2)[OFFSET(1)] AS med_hiring
  FROM `my-project-363636-516904.autism_market.opportunity_summary`
  WHERE postings_per_1000_students IS NOT NULL
    AND state_name <> 'Arizona'
)
SELECT
  o.*,
  CASE
    WHEN o.postings_per_1000_students IS NULL THEN 'No posting data'
    WHEN o.rate_growth_pct IS NULL THEN 'No rate data'
    WHEN o.state_name = 'Arizona' THEN 'Definition change'
    WHEN o.rate_growth_pct >= m.med_growth AND o.postings_per_1000_students <  m.med_hiring THEN 'Rising need, quieter hiring'
    WHEN o.rate_growth_pct >= m.med_growth AND o.postings_per_1000_students >= m.med_hiring THEN 'Rising need, busy hiring'
    WHEN o.rate_growth_pct <  m.med_growth AND o.postings_per_1000_students <  m.med_hiring THEN 'Slower need, quieter hiring'
    ELSE 'Slower need, busy hiring'
  END AS quadrant
FROM `my-project-363636-516904.autism_market.opportunity_summary` AS o
CROSS JOIN medians AS m;
