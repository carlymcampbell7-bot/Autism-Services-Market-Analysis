-- what: built stg_bacb_postings, BCBA postings for the top 30 states
-- results: 30 rows

CREATE OR REPLACE TABLE `my-project-363636-516904.autism_market.stg_bacb_postings` AS
SELECT
  d.state_name,
  SAFE_CAST(b.postings_2024 AS INT64) AS postings_2024,
  SAFE_CAST(b.postings_2025 AS INT64) AS postings_2025,
  SAFE_CAST(b.pct_change_reported AS FLOAT64) AS pct_change_reported
FROM `my-project-363636-516904.autism_market.raw_bacb_postings` AS b
JOIN `my-project-363636-516904.autism_market.dim_state` AS d
  ON UPPER(TRIM(b.state_name)) = UPPER(d.state_name);

SELECT COUNT(*) AS n_rows FROM `my-project-363636-516904.autism_market.stg_bacb_postings`;

-- check: every year has exactlu 51 rows
SELECT school_year_start, COUNT(*) AS n_rows
FROM `my-project-363636-516904.autism_market.stg_pop_3_21`
GROUP BY school_year_start
HAVING COUNT(*) != 51;

-- check: no state appears twice in a year
SELECT school_year_start, state_name, COUNT(*) AS n_rows
FROM `my-project-363636-516904.autism_market.stg_pop_3_21`
GROUP BY school_year_start, state_name
HAVING COUNT(*) > 1;
