-- what: duplicate check on state + disability + environment, raw_idea_2024_25
-- results: 0 rows

SELECT `State Name`, `SEA Disability Category`, `SEA Education Environment`, COUNT(*) AS n_rows
FROM `my-project-363636-516904.autism_market.raw_idea_2024_25`
GROUP BY `State Name`, `SEA Disability Category`, `SEA Education Environment`
HAVING COUNT(*) > 1
ORDER BY n_rows DESC;
