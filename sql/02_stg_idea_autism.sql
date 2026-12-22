-- What: build stg_idea_autism, autism students per state per year, 2020-21 to 2024-25
-- Results: expect 255 rows (51 x 5)

-- 1, build stg_idea_autism (stacks the 5 years, keeps only autism rows, turns the count into a real number, flags missing values, and keeps only the 50 statesand DC by joining to dim_state)
CREATE OR REPLACE TABLE `my-project-363636-516904.autism_market.stg_idea_autism` AS
WITH combined AS (
  -- One row per state per year. The early-childhood part comes from the
  -- 'Total, Early Childhood' row and the school-age part from the
  -- 'Total, School Age' row. The 17 detail environment rows are NOT used,
  -- because they add up to these two totals and would double count.
  SELECT 2020 AS school_year_start,
         TRIM(`State Name`) AS state_raw,
         MAX(IF(TRIM(`SEA Education Environment`) = 'Total, Early Childhood',
                `Age 3 to 5 _Early Childhood_`, NULL)) AS ec_raw,
         MAX(IF(TRIM(`SEA Education Environment`) = 'Total, School Age',
                `Age 5 _School Age_-21`, NULL)) AS sa_raw
  FROM `my-project-363636-516904.autism_market.raw_idea_2020_21`
  WHERE TRIM(`SEA Disability Category`) = 'Autism'
  GROUP BY 1, 2
  UNION ALL
  SELECT 2021, TRIM(`State Name`),
         MAX(IF(TRIM(`SEA Education Environment`) = 'Total, Early Childhood', `Age 3 to 5 _Early Childhood_`, NULL)),
         MAX(IF(TRIM(`SEA Education Environment`) = 'Total, School Age', `Age 5 _School Age_-21`, NULL))
  FROM `my-project-363636-516904.autism_market.raw_idea_2021_22`
  WHERE TRIM(`SEA Disability Category`) = 'Autism'
  GROUP BY 1, 2
  UNION ALL
  SELECT 2022, TRIM(`State Name`),
         MAX(IF(TRIM(`SEA Education Environment`) = 'Total, Early Childhood', `Age 3 to 5 _Early Childhood_`, NULL)),
         MAX(IF(TRIM(`SEA Education Environment`) = 'Total, School Age', `Age 5 _School Age_-21`, NULL))
  FROM `my-project-363636-516904.autism_market.raw_idea_2022_23`
  WHERE TRIM(`SEA Disability Category`) = 'Autism'
  GROUP BY 1, 2
  UNION ALL
  SELECT 2023, TRIM(`State Name`),
         MAX(IF(TRIM(`SEA Education Environment`) = 'Total, Early Childhood', `Age 3 to 5 _Early Childhood_`, NULL)),
         MAX(IF(TRIM(`SEA Education Environment`) = 'Total, School Age', `Age 5 _School Age_-21`, NULL))
  FROM `my-project-363636-516904.autism_market.raw_idea_2023_24`
  WHERE TRIM(`SEA Disability Category`) = 'Autism'
  GROUP BY 1, 2
  UNION ALL
  SELECT 2024, TRIM(`State Name`),
         MAX(IF(TRIM(`SEA Education Environment`) = 'Total, Early Childhood', `Age 3 to 5 _Early Childhood_`, NULL)),
         MAX(IF(TRIM(`SEA Education Environment`) = 'Total, School Age', `Age 5 _School Age_-21`, NULL))
  FROM `my-project-363636-516904.autism_market.raw_idea_2024_25`
  WHERE TRIM(`SEA Disability Category`) = 'Autism'
  GROUP BY 1, 2
),
parsed AS (
  SELECT school_year_start, state_raw, ec_raw, sa_raw,
         SAFE_CAST(REPLACE(TRIM(ec_raw), ',', '') AS INT64) AS students_ec,
         SAFE_CAST(REPLACE(TRIM(sa_raw), ',', '') AS INT64) AS students_sa
  FROM combined
)
SELECT
  p.school_year_start,
  d.state_name,
  p.students_ec,
  p.students_sa,
  -- If either part is suppressed (-, x or *), the total is unknown: NULL, never 0.
  IF(p.students_ec IS NULL OR p.students_sa IS NULL, NULL, p.students_ec + p.students_sa) AS students,
  CONCAT(IFNULL(p.ec_raw, 'NULL'), ' + ', IFNULL(p.sa_raw, 'NULL')) AS students_raw,
  (p.students_ec IS NULL OR p.students_sa IS NULL) AS is_missing
FROM parsed AS p
JOIN `my-project-363636-516904.autism_market.dim_state` AS d
  ON UPPER(TRIM(p.state_raw)) = UPPER(d.state_name);

-- 2. checking result
  SELECT school_year_start,
       COUNT(DISTINCT state_name) AS n_states,
       COUNT(*) AS n_rows,
       COUNTIF(is_missing) AS n_missing,
       SUM(students) AS total_students
FROM `my-project-363636-516904.autism_market.stg_idea_autism`
GROUP BY school_year_start
ORDER BY school_year_start;

-- 3. lists every zero
SELECT school_year_start, state_name, students_ec, students_sa, students_raw
FROM `my-project-363636-516904.autism_market.stg_idea_autism`
WHERE students_ec = 0 OR students_sa = 0
ORDER BY state_name, school_year_start;

-- 4. lists missing rows to see what states and years they are
SELECT school_year_start, state_name, students_ec, students_sa, students_raw
FROM `my-project-363636-516904.autism_market.stg_idea_autism`
WHERE is_missing
ORDER BY school_year_start, state_name;

-- 5. zero list check
SELECT
  TRIM(`SEA Disability Category`) AS disability,
  TRIM(`State Name`) AS state_name,
  `Age 3 to 5 _Early Childhood_` AS early_childhood
FROM `my-project-363636-516904.autism_market.raw_idea_2022_23`
WHERE TRIM(`State Name`) IN ('Arizona', 'New Jersey', 'Oregon')
  AND TRIM(`SEA Education Environment`) = 'Total, Early Childhood'
ORDER BY disability, state_name;
