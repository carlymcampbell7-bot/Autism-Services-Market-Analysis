-- 03_stg_pop_3_21.sql
-- Purpose: build stg_pop_3_21, the population per state per school year.
-- Source: raw_census_alldata6_2025 (Census Vintage 2025, SC-EST2025-ALLDATA6).
-- Output: 255 rows (51 states x 5 school years).
-- Columns: school_year_start, state_name, pop_3_21 (ages 3 to 21), pop_5_21 (ages 5 to 21).
-- Decisions: D6 (denominator) and D11 (main measure = school age, ages 5 to 21).
-- Run date: 2026-12-14
--
-- How it works:
-- 1. SEX = 0 and ORIGIN = 0 are the total rows, so no group is counted twice.
--    The 2 junk rows at the end of the file have no SEX or ORIGIN, so this filter drops them.
-- 2. AGE BETWEEN 3 AND 21 keeps the ages the IDEA counts cover.
-- 3. SUM adds all ages and the six race groups for each state.
-- 4. SUM(IF(AGE >= 5, ...)) adds only ages 5 to 21 (pop_5_21).
-- 5. Each year has its own July 1 estimate column. POPESTIMATE2020 is used for school year 2020-21, and so on.
-- 6. UNION ALL stacks the five years into one table.

CREATE OR REPLACE TABLE `my-project-363636-516904.autism_market.stg_pop_3_21` AS
SELECT 2020 AS school_year_start, NAME AS state_name, SUM(POPESTIMATE2020) AS pop_3_21, SUM(IF(AGE >= 5, POPESTIMATE2020, 0)) AS pop_5_21
FROM `my-project-363636-516904.autism_market.raw_census_alldata6_2025`
WHERE SEX = 0 AND ORIGIN = 0 AND AGE BETWEEN 3 AND 21
GROUP BY NAME
UNION ALL
SELECT 2021, NAME, SUM(POPESTIMATE2021), SUM(IF(AGE >= 5, POPESTIMATE2021, 0))
FROM `my-project-363636-516904.autism_market.raw_census_alldata6_2025`
WHERE SEX = 0 AND ORIGIN = 0 AND AGE BETWEEN 3 AND 21
GROUP BY NAME
UNION ALL
SELECT 2022, NAME, SUM(POPESTIMATE2022), SUM(IF(AGE >= 5, POPESTIMATE2022, 0))
FROM `my-project-363636-516904.autism_market.raw_census_alldata6_2025`
WHERE SEX = 0 AND ORIGIN = 0 AND AGE BETWEEN 3 AND 21
GROUP BY NAME
UNION ALL
SELECT 2023, NAME, SUM(POPESTIMATE2023), SUM(IF(AGE >= 5, POPESTIMATE2023, 0))
FROM `my-project-363636-516904.autism_market.raw_census_alldata6_2025`
WHERE SEX = 0 AND ORIGIN = 0 AND AGE BETWEEN 3 AND 21
GROUP BY NAME
UNION ALL
SELECT 2024, NAME, SUM(POPESTIMATE2024), SUM(IF(AGE >= 5, POPESTIMATE2024, 0))
FROM `my-project-363636-516904.autism_market.raw_census_alldata6_2025`
WHERE SEX = 0 AND ORIGIN = 0 AND AGE BETWEEN 3 AND 21
GROUP BY NAME;

-- Check 1: states and US totals per year.
-- Result 2026-12-14: 51 states every year; ages 3 to 21 from 80,640,960 (2020) to 79,313,168 (2024);
-- ages 5 to 21 from 72,776,133 (2020) to 71,812,742 (2024).
SELECT school_year_start, COUNT(*) AS n_states, SUM(pop_3_21) AS us_pop_3_21, SUM(pop_5_21) AS us_pop_5_21
FROM `my-project-363636-516904.autism_market.stg_pop_3_21`
GROUP BY school_year_start
ORDER BY school_year_start;

-- Check 2: every year must have exactly 51 rows. Expect 0 rows.
SELECT school_year_start, COUNT(*) AS n_rows
FROM `my-project-363636-516904.autism_market.stg_pop_3_21`
GROUP BY school_year_start
HAVING COUNT(*) != 51;

-- Check 3: no state appears twice in a year. Expect 0 rows.
SELECT school_year_start, state_name, COUNT(*) AS n_rows
FROM `my-project-363636-516904.autism_market.stg_pop_3_21`
GROUP BY school_year_start, state_name
HAVING COUNT(*) > 1;
