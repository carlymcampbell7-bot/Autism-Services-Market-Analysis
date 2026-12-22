-- What: count and list of distinct State Name values, raw_idea_2024_25
-- Results: 61 (50 states, DC, BIE, 8 territories/freely associated states, 1 national row)

SELECT COUNT(DISTINCT `State Name`) AS n_entities
FROM `my-project-363636-516904.autism_market.raw_idea_2024_25`;

SELECT DISTINCT `State Name`
FROM `my-project-363636-516904.autism_market.raw_idea_2024_25`
ORDER BY `State Name`;
