# Autism Services Market Opportunity by State

**Carly Campbell** · December 2026 · [Live dashboard](https://public.tableau.com/views/AutismServicesMarketOpportunitybyState/Dashboard1) · [GitHub repository](https://github.com/carlymcampbell7-bot/Autism-Services-Market-Analysis) · [LinkedIn](https://www.linkedin.com/in/carly-campbell333/)

## The question

Where is the need for autism services growing fastest, and where is hiring for Board Certified Behavior Analysts (BCBAs) already busy? I work as a behavioral technician, so I built a state-level screening tool to compare the two.

## My approach

- **Data:** IDEA Section 618 child counts for autism (2020-21 to 2024-25), Census Vintage 2025 population estimates, and BACB/Lightcast BCBA job postings for the top 30 states.
- **Method:** I loaded seven raw tables into BigQuery, cleaned them with SQL, and built a rate of autism students per 1,000 residents ages 5 to 21, its growth from 2021-22 to 2024-25, and BCBA postings per 1,000 autism students. I split the states at the medians into four groups and showed the results in a Tableau Public dashboard.
- **Quality checks:** 12 documented tests, a rebuild of every clean and analysis table from the SQL files, and three stress tests (different base year, different cut-offs, one outlier state removed).
- **Judgment calls:** I kept suppressed counts as missing, never zero. I used school age (5 to 21) as the main measure because Arizona and New Jersey report ages 3 to 5 differently. I left Arizona out of the growth ranking and the medians because it changed how it classifies disabilities in 2024-25.

## What I found

- **Rates differ a lot by state.** In 2024-25 Massachusetts (21.43 per 1,000), Minnesota (21.32) and Pennsylvania (20.06) were highest, and Montana (5.61) was lowest. These are rates of identified students, not true prevalence, because states set their own criteria.
- **The rate grew almost everywhere.** All 49 ranked states grew at least 20.7% from 2021-22 to 2024-25. The District of Columbia grew fastest (66.3%).
- **Nine states show rising need with quieter hiring:** Texas, Alabama, New York, California, Oregon, Illinois, Pennsylvania, Oklahoma and Ohio. Six of them stayed in that group in every stress test: Texas, Alabama, New York, California, Pennsylvania and Oklahoma.

## Limits

This is a screening tool, not a recommendation of where to work. Postings are a proxy for hiring, not jobs filled, and 21 jurisdictions have no posting data because the report covers only the top 30 states.

## What I would do next

- Add BCBA supply (certificants per state) to compare postings with the number of certified analysts.
- Break postings down by metro area and by remote roles.
- Check the school-identified rates against a second measure, such as CDC prevalence estimates.
- Refresh the analysis when the 2025-26 IDEA data is released.
