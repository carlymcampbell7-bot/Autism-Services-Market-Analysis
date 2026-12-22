-- What: Profile the BACB table
-- Results: Expect 30 rows, 30 states, no NULLs; reported vs. calculated percent change
-- - raw_bacb_postings: reported percent change is rounded to whole numbers; calculated has 1 decimal. Largest gap 0.5, so no typos. Status: Closed.

SELECT COUNT(*) AS n_rows, COUNT(DISTINCT state_name) AS n_states,
       COUNTIF(postings_2025 IS NULL) AS null_2025
FROM `my-project-363636-516904.autism_market.raw_bacb_postings`;

SELECT state_name, postings_2024, postings_2025, pct_change_reported,
       ROUND(SAFE_DIVIDE(postings_2025 - postings_2024, postings_2024) * 100, 1) AS pct_change_calc
FROM `my-project-363636-516904.autism_market.raw_bacb_postings`
ORDER BY ABS(ROUND(SAFE_DIVIDE(postings_2025 - postings_2024, postings_2024) * 100, 1) - pct_change_reported) DESC;
