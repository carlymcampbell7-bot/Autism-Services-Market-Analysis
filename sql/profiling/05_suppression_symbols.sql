-- what: non-numeric values in the two count columns, raw_idea_2024_25
-- expect only: -, x, * (suppression symbols), anything else = findings row
-- results: only - (7,875 early childhood, 8,699 school age) and * (130, 117). No x, no other values

WITH vals AS (
  SELECT 'early_childhood' AS col, CAST(`Age 3 to 5 _Early Childhood_` AS STRING) AS value
  FROM `my-project-363636-516904.autism_market.raw_idea_2024_25`
  UNION ALL
  SELECT 'school_age', CAST(`Age 5 _School Age_-21` AS STRING)
  FROM `my-project-363636-516904.autism_market.raw_idea_2024_25`
)
SELECT col, value, COUNT(*) AS n_rows
FROM vals
WHERE value IS NOT NULL
  AND SAFE_CAST(REPLACE(value, ',', '') AS INT64) IS NULL
GROUP BY col, value
ORDER BY n_rows DESC;
