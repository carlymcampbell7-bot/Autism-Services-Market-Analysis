-- what: explore results

-- step 1: the top 10 and the bottom 10 states by rank
SELECT state_name, rate_2024_25, rate_rank
FROM `my-project-363636-516904.autism_market.state_summary`
WHERE rate_rank <= 10
ORDER BY rate_rank;

SELECT state_name, rate_2024_25, rate_rank
FROM `my-project-363636-516904.autism_market.state_summary`
WHERE rate_rank >= 41
ORDER BY rate_rank DESC;

-- step 2: the top 10 and the bottom 10 by growth
SELECT state_name, rate_growth_pct, growth_rank
FROM `my-project-363636-516904.autism_market.state_summary`
WHERE growth_rank <= 10
ORDER BY growth_rank;

SELECT state_name, rate_growth_pct, growth_rank
FROM `my-project-363636-516904.autism_market.state_summary`
WHERE growth_rank >= 40
ORDER BY growth_rank DESC;

-- step 3: the states in Rising need, quieter hiring

SELECT state_name, rate_growth_pct, postings_per_1000_students
FROM `my-project-363636-516904.autism_market.opportunity_quadrants`
WHERE quadrant = 'Rising need, quieter hiring'
ORDER BY rate_growth_pct DESC;
