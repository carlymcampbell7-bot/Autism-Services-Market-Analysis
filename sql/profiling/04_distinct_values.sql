-- What: finding distinct values of every category column

-- 1. Distinct environment values, all 5 years, expect 19 values + 1 NULL, years_present = 5
WITH all_years AS (
  SELECT '2020_21' AS yr, TRIM(`SEA Education Environment`) AS v FROM `my-project-363636-516904.autism_market.raw_idea_2020_21`
  UNION ALL SELECT '2021_22', TRIM(`SEA Education Environment`) FROM `my-project-363636-516904.autism_market.raw_idea_2021_22`
  UNION ALL SELECT '2022_23', TRIM(`SEA Education Environment`) FROM `my-project-363636-516904.autism_market.raw_idea_2022_23`
  UNION ALL SELECT '2023_24', TRIM(`SEA Education Environment`) FROM `my-project-363636-516904.autism_market.raw_idea_2023_24`
  UNION ALL SELECT '2024_25', TRIM(`SEA Education Environment`) FROM `my-project-363636-516904.autism_market.raw_idea_2024_25`
)
SELECT v AS value, COUNT(DISTINCT yr) AS years_present, COUNT(*) AS n_rows
FROM all_years
GROUP BY v
ORDER BY years_present, v;

-- 2. Distinct disability values, expect 14, n_rows 5,795
WITH all_years AS (
  SELECT '2020_21' AS yr, TRIM(`SEA Disability Category`) AS v FROM `my-project-363636-516904.autism_market.raw_idea_2020_21`
  UNION ALL SELECT '2021_22', TRIM(`SEA Disability Category`) FROM `my-project-363636-516904.autism_market.raw_idea_2021_22`
  UNION ALL SELECT '2022_23', TRIM(`SEA Disability Category`) FROM `my-project-363636-516904.autism_market.raw_idea_2022_23`
  UNION ALL SELECT '2023_24', TRIM(`SEA Disability Category`) FROM `my-project-363636-516904.autism_market.raw_idea_2023_24`
  UNION ALL SELECT '2024_25', TRIM(`SEA Disability Category`) FROM `my-project-363636-516904.autism_market.raw_idea_2024_25`
)
SELECT v AS value, COUNT(DISTINCT yr) AS years_present, COUNT(*) AS n_rows
FROM all_years
GROUP BY v
ORDER BY years_present, v;

-- 3. Distinct state values, expect 61, n_rows 1,330
 WITH all_years AS (
  SELECT '2020_21' AS yr, TRIM(`State Name`) AS v FROM `my-project-363636-516904.autism_market.raw_idea_2020_21`
  UNION ALL SELECT '2021_22', TRIM(`State Name`) FROM `my-project-363636-516904.autism_market.raw_idea_2021_22`
  UNION ALL SELECT '2022_23', TRIM(`State Name`) FROM `my-project-363636-516904.autism_market.raw_idea_2022_23`
  UNION ALL SELECT '2023_24', TRIM(`State Name`) FROM `my-project-363636-516904.autism_market.raw_idea_2023_24`
  UNION ALL SELECT '2024_25', TRIM(`State Name`) FROM `my-project-363636-516904.autism_market.raw_idea_2024_25`
)
SELECT v AS value, COUNT(DISTINCT yr) AS years_present, COUNT(*) AS n_rows
FROM all_years
GROUP BY v
