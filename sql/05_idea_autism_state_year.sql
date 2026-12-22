-- what: autism counts by state and year (script 05_idea_autism_state_year.sql) built from stg_idea_autism
CREATE OR REPLACE TABLE `my-project-363636-516904.autism_market.idea_autism_state_year` AS
SELECT
  school_year_start,
  state_name,
  SUM(students_sa) AS autism_students,
  SUM(students) AS autism_students_3_21,
  COUNTIF(is_missing) AS n_missing_rows
FROM `my-project-363636-516904.autism_market.stg_idea_autism`
GROUP BY school_year_start, state_name;

-- lists the n_missing_rows column
SELECT * FROM `my-project-363636-516904.autism_market.idea_autism_state_year`
WHERE n_missing_rows > 0
ORDER BY school_year_start, state_name;
