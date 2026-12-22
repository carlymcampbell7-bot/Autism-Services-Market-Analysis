-- what: lists every column name across the 5 raw IDEA tables and how many tables have it
-- result: all columns = 5, except Hispanic/Latino header (2 + 3, spelling difference)

SELECT column_name, data_type, COUNT(DISTINCT table_name) AS years_present
FROM `my-project-363636-516904.autism_market.INFORMATION_SCHEMA.COLUMNS`
WHERE table_name LIKE 'raw_idea_%'
GROUP BY column_name, data_type
ORDER BY years_present, column_name;
