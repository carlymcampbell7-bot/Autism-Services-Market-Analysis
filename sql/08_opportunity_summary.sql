-- what: adds the job posting data with LEFT JOIN (LEFT JOIN keeps all 51 rows and shows NULL for the 21 jurisdictions without posting data, INNER JOIN would drop them)
CREATE OR REPLACE TABLE `my-project-363636-516904.autism_market.opportunity_summary` AS
SELECT
  s.*,
  b.postings_2024,
  b.postings_2025,
  SAFE_DIVIDE(b.postings_2025, s.students_2024_25) * 1000 AS postings_per_1000_students,
  SAFE_DIVIDE(b.postings_2025 - b.postings_2024, b.postings_2024) AS posting_growth_pct
FROM `my-project-363636-516904.autism_market.state_summary` AS s
LEFT JOIN `my-project-363636-516904.autism_market.stg_bacb_postings` AS b
  ON s.state_name = b.state_name;
