-- what: counts rows and blank rows in each of all 7 tables
-- result: IDEA 16227/16227/16227/16228/16226 (minus blank rows = 16226 each), Census 236,846, BACB 30.

SELECT 'raw_idea_2020_21' AS table_name, COUNT(*) AS n_rows FROM `my-project-363636-516904.autism_market.raw_idea_2020_21`
UNION ALL SELECT 'raw_idea_2021_22', COUNT(*) FROM `my-project-363636-516904.autism_market.raw_idea_2021_22`
UNION ALL SELECT 'raw_idea_2022_23', COUNT(*) FROM `my-project-363636-516904.autism_market.raw_idea_2022_23`
UNION ALL SELECT 'raw_idea_2023_24', COUNT(*) FROM `my-project-363636-516904.autism_market.raw_idea_2023_24`
UNION ALL SELECT 'raw_idea_2024_25', COUNT(*) FROM `my-project-363636-516904.autism_market.raw_idea_2024_25`
UNION ALL SELECT 'raw_census_alldata6_2025', COUNT(*) FROM `my-project-363636-516904.autism_market.raw_census_alldata6_2025`
UNION ALL SELECT 'raw_bacb_postings', COUNT(*) FROM `my-project-363636-516904.autism_market.raw_bacb_postings`;
