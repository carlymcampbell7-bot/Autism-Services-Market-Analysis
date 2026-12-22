-- what: rates per 1,00 residents using the clean population table
CREATE OR REPLACE TABLE `my-project-363636-516904.autism_market.autism_rates` AS
SELECT
  a.school_year_start,
  a.state_name,
  a.autism_students,
  a.autism_students_3_21,
  p.pop_5_21,
  p.pop_3_21,
  SAFE_DIVIDE(a.autism_students, p.pop_5_21) * 1000 AS autism_per_1000,
  SAFE_DIVIDE(a.autism_students_3_21, p.pop_3_21) * 1000 AS autism_per_1000_3_21
FROM `my-project-363636-516904.autism_market.idea_autism_state_year` AS a
JOIN `my-project-363636-516904.autism_market.stg_pop_3_21` AS p
  ON a.state_name = p.state_name
 AND a.school_year_start = p.school_year_start;
