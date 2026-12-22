-- What: join check on stg_idea_autism
-- Results: only the 10 non-state entities are unmatched

-- 1, check what the join dropped
SELECT DISTINCT TRIM(`State Name`) AS unmatched_name
FROM `my-project-363636-516904.autism_market.raw_idea_2024_25`
WHERE UPPER(TRIM(`State Name`)) NOT IN (
  SELECT UPPER(state_name) FROM `my-project-363636-516904.autism_market.dim_state`
)
ORDER BY 1;
SELECT DISTINCT TRIM(`State Name`) AS unmatched_name
FROM `my-project-363636-516904.autism_market.raw_idea_2024_25`
WHERE UPPER(TRIM(`State Name`)) NOT IN (
  SELECT UPPER(state_name) FROM `my-project-363636-516904.autism_market.dim_state`
)
ORDER BY 1;

-- 2. for all years
WITH all_years AS (
  SELECT '2020_21' AS yr, TRIM(`State Name`) AS n FROM `my-project-363636-516904.autism_market.raw_idea_2020_21`
  UNION ALL SELECT '2021_22', TRIM(`State Name`) FROM `my-project-363636-516904.autism_market.raw_idea_2021_22`
  UNION ALL SELECT '2022_23', TRIM(`State Name`) FROM `my-project-363636-516904.autism_market.raw_idea_2022_23`
  UNION ALL SELECT '2023_24', TRIM(`State Name`) FROM `my-project-363636-516904.autism_market.raw_idea_2023_24`
  UNION ALL SELECT '2024_25', TRIM(`State Name`) FROM `my-project-363636-516904.autism_market.raw_idea_2024_25`
)
SELECT n AS unmatched_name, COUNT(DISTINCT yr) AS years_present
FROM all_years
WHERE n IS NOT NULL
  AND UPPER(n) NOT IN (SELECT UPPER(state_name) FROM `my-project-363636-516904.autism_market.dim_state`)
GROUP BY n
ORDER BY n;
