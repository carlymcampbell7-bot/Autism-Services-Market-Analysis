-- 00_tests.sql
-- Purpose: tests on the clean tables (Phase 8).

-- Test 1: every year has 51 states (expect 0 rows)
SELECT school_year_start, COUNT(DISTINCT state_name) AS n_states
FROM `my-project-363636-516904.autism_market.stg_idea_autism`
GROUP BY school_year_start
HAVING COUNT(DISTINCT state_name) != 51;

-- Test 2: every year has exactly 51 population rows (expect 0 rows)
SELECT school_year_start, COUNT(*) AS n_rows
FROM `my-project-363636-516904.autism_market.stg_pop_3_21`
GROUP BY school_year_start
HAVING COUNT(*) != 51;

-- Test 3: no duplicate keys in the population table (expect 0 rows)
SELECT school_year_start, state_name, COUNT(*) AS n_rows
FROM `my-project-363636-516904.autism_market.stg_pop_3_21`
GROUP BY school_year_start, state_name
HAVING COUNT(*) > 1;

-- Test 4: the BACB table has 30 distinct states (expect n_rows = 30, n_states = 30)
SELECT COUNT(*) AS n_rows, COUNT(DISTINCT state_name) AS n_states
FROM `my-project-363636-516904.autism_market.stg_bacb_postings`;

-- Test 5: review every missing count (not pass or fail; see D10 and D11)
SELECT school_year_start, state_name, students_raw
FROM `my-project-363636-516904.autism_market.stg_idea_autism`
WHERE is_missing
ORDER BY school_year_start, state_name;

-- Test 6: yearly totals to compare with the published Department of Education tables
SELECT school_year_start, SUM(students) AS total_autism_students
FROM `my-project-363636-516904.autism_market.stg_idea_autism`
GROUP BY school_year_start
ORDER BY school_year_start;

-- test 8: spot sudden jumps
-- result: Arizona 2024-25 at -27.7%
WITH changes AS (
  SELECT state_name, school_year_start, autism_students,
         LAG(autism_students) OVER (PARTITION BY state_name ORDER BY school_year_start) AS prev_students
  FROM `my-project-363636-516904.autism_market.idea_autism_state_year`
)
SELECT state_name, school_year_start, prev_students, autism_students,
       ROUND(SAFE_DIVIDE(autism_students - prev_students, prev_students) * 100, 1) AS pct_change
FROM changes
WHERE prev_students IS NOT NULL
  AND ABS(SAFE_DIVIDE(autism_students - prev_students, prev_students)) > 0.25
ORDER BY ABS(pct_change) DESC;

-- test 9: are the rates plausible?
-- results: 255 rows and n_null_rates = 7

SELECT
  MIN(autism_per_1000) AS min_rate,
  APPROX_QUANTILES(autism_per_1000, 4)[OFFSET(2)] AS median_rate,
  MAX(autism_per_1000) AS max_rate,
  COUNT(*) AS n_rows,
  COUNTIF(autism_per_1000 IS NULL) AS n_null_rates
FROM `my-project-363636-516904.autism_market.autism_rates`;

-- test 10: JOINs did not drop or multiply rows
-- result: should return 0 rows
SELECT a.state_name, a.school_year_start
FROM `my-project-363636-516904.autism_market.idea_autism_state_year` AS a
LEFT JOIN `my-project-363636-516904.autism_market.stg_pop_3_21` AS p
  ON a.state_name = p.state_name AND a.school_year_start = p.school_year_start
WHERE p.state_name IS NULL;

-- test 11: the BACB percent changes match your typed numbers
-- result: expect 0 rows
SELECT state_name, postings_2024, postings_2025, pct_change_reported,
       ROUND(SAFE_DIVIDE(postings_2025 - postings_2024, postings_2024) * 100, 1) AS pct_change_calc
FROM `my-project-363636-516904.autism_market.stg_bacb_postings`
WHERE ABS(ROUND(SAFE_DIVIDE(postings_2025 - postings_2024, postings_2024) * 100, 1) - pct_change_reported) > 1;
