-- what: NULL counts in key columns, raw_idea_2024_25
-- results: total_rows = 16226, all NULL counts = 0

SELECT
  COUNT(*) AS total_rows,
  COUNTIF(`State Name` IS NULL) AS null_state,
  COUNTIF(`SEA Disability Category` IS NULL) AS null_disability,
  COUNTIF(`Age 3 to 5 _Early Childhood_` IS NULL) AS null_early_childhood,
  COUNTIF(`Age 5 _School Age_-21` IS NULL) AS null_school_age
FROM `my-project-363636-516904.autism_market.raw_idea_2024_25`;
