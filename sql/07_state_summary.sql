-- what: growth and ranks with window functions (builds one row per state with its 2021-22 and 2024-25 rates, the growth between them, and two ranks)

CREATE OR REPLACE TABLE `my-project-363636-516904.autism_market.state_summary` AS
WITH wide AS (
  SELECT
    state_name,
    MAX(IF(school_year_start = 2021, autism_per_1000, NULL)) AS rate_2021_22,
    MAX(IF(school_year_start = 2024, autism_per_1000, NULL)) AS rate_2024_25,
    MAX(IF(school_year_start = 2024, autism_students, NULL)) AS students_2024_25
  FROM `my-project-363636-516904.autism_market.autism_rates`
  GROUP BY state_name
)
SELECT
  state_name,
  rate_2021_22,
  rate_2024_25,
  students_2024_25,
  SAFE_DIVIDE(rate_2024_25 - rate_2021_22, rate_2021_22) AS rate_growth_pct,
  IF(rate_2024_25 IS NULL, NULL, RANK() OVER (ORDER BY rate_2024_25 DESC)) AS rate_rank,
  IF(state_name = 'Arizona' OR SAFE_DIVIDE(rate_2024_25 - rate_2021_22, rate_2021_22) IS NULL, NULL, RANK() OVER (ORDER BY IF(state_name = 'Arizona', NULL, SAFE_DIVIDE(rate_2024_25 - rate_2021_22, rate_2021_22)) DESC)) AS growth_rank
FROM wide;

-- year-over-year change with LAG, for the trend chart:
SELECT
  state_name,
  school_year_start,
  autism_per_1000,
  autism_per_1000 - LAG(autism_per_1000) OVER (
    PARTITION BY state_name ORDER BY school_year_start
  ) AS change_vs_prior_year
FROM `my-project-363636-516904.autism_market.autism_rates`;

-- Simple screening score
SELECT
  state_name,
  PERCENT_RANK() OVER (ORDER BY rate_2024_25) AS need_percentile,
  PERCENT_RANK() OVER (ORDER BY rate_growth_pct) AS growth_percentile,
  (PERCENT_RANK() OVER (ORDER BY rate_2024_25)
   + PERCENT_RANK() OVER (ORDER BY rate_growth_pct)) / 2 AS need_score
FROM `my-project-363636-516904.autism_market.state_summary`
ORDER BY need_score DESC;
