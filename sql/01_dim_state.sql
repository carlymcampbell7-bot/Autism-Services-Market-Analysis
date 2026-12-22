-- What: build dim_state, one row per state (50 states +DC) from the Census file
-- Results: 51 rows where name is not null drops junk lines at the end of the file


CREATE OR REPLACE TABLE `my-project-363636-516904.autism_market.dim_state` AS
SELECT DISTINCT
  CAST(STATE AS INT64) AS state_fips,
  NAME AS state_name,
  CASE REGION
    WHEN 1 THEN 'Northeast'
    WHEN 2 THEN 'Midwest'
    WHEN 3 THEN 'South'
    WHEN 4 THEN 'West'
  END AS census_region
FROM `my-project-363636-516904.autism_market.raw_census_alldata6_2025`
WHERE NAME IS NOT NULL;

SELECT COUNT(*) AS n_rows FROM `my-project-363636-516904.autism_market.dim_state`;
SELECT * FROM `my-project-363636-516904.autism_market.dim_state` ORDER BY state_name;
