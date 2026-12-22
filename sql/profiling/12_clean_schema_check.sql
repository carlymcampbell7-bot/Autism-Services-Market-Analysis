-- what: check for columns and data types

SELECT table_name, column_name, data_type, ordinal_position 
FROM `my-project-363636-516904.autism_market.INFORMATION_SCHEMA.COLUMNS` 
WHERE table_name LIKE 'stg_%' OR table_name = 'dim_state' 
ORDER BY table_name, ordinal_position;
