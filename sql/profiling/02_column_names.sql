-- what: checks the two count columns exist in all 5 IDEA tables
-- result: 10 rows, 2 per table;


SELECT table_name, column_name
FROM my-project-363636-516904.autism_market.INFORMATION_SCHEMA.COLUMNS
WHERE table_name LIKE 'raw_idea_%'
AND (column_name LIKE '%Age_3_to_5%'
OR column_name LIKE '%Age_5__School_Age__21%')
ORDER BY table_name;
