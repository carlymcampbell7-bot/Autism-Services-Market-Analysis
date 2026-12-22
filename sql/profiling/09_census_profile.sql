-- What: profile of raw_census_alldata6_2025
-- Results: 236,846 rows = 236,844 real (51 states x 4,644) + 2 junk rows with no state.
-- Ages 0 to 85. Every state has 4,644 rows. 2 junk rows are ignored by the filters

-- 1. Rows, states, age range, NULL 2024 population (with 1 NULL)
SELECT
  COUNT(*) AS n_rows,
  COUNT(DISTINCT NAME) AS n_states,
  MIN(AGE) AS min_age,
  MAX(AGE) AS max_age,
  COUNTIF(POPESTIMATE2024 IS NULL) AS null_pop_2024
FROM `my-project-363636-516904.autism_market.raw_census_alldata6_2025`;

-- 2. SEX x ORIGIN (expect 9 combinations of 26,316 rows + 1 NULL row of 2)
SELECT SEX, ORIGIN, COUNT(*) AS n_rows
FROM `my-project-363636-516904.autism_market.raw_census_alldata6_2025`
GROUP BY SEX, ORIGIN
ORDER BY SEX, ORIGIN;

-- 3. RACE (expect values 1 to 6 with 39,474 rows each + 1 NULL row of 2)
SELECT RACE, COUNT(*) AS n_rows
FROM `my-project-363636-516904.autism_market.raw_census_alldata6_2025`
GROUP BY RACE
ORDER BY RACE;

-- 4. The row with a NULL 2024 population (all columns NULL)
SELECT *
FROM `my-project-363636-516904.autism_market.raw_census_alldata6_2025`
WHERE POPESTIMATE2024 IS NULL;

-- 5. States without exactly 4.644 rows (expect 0 rows back)
SELECT NAME, COUNT(*) AS n_rows
FROM `my-project-363636-516904.autism_market.raw_census_alldata6_2025`
WHERE NAME IS NOT NULL
GROUP BY NAME
HAVING COUNT(*) != 4644
ORDER BY NAME;

-- 6.Rows with no state name (found 2 junk rows: one all NULL, one with POPESTIMATE2024 = 0)
SELECT *
FROM `my-project-363636-516904.autism_market.raw_census_alldata6_2025`
WHERE NAME IS NULL;
