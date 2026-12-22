# Autism Services Market Opportunity by State

A state-level screening tool that shows where the need for autism services is growing fastest and where hiring for behavior analysts is already busy. Built with BigQuery SQL and Tableau Public.

**Live dashboard:** https://public.tableau.com/views/AutismServicesMarketOpportunitybyState/Dashboard1

<!-- Add a screenshot taken from the published page: ![Dashboard screenshot](docs/dashboard.png) -->

## Business question

Where is the need for autism services growing fastest, and where is hiring for Board Certified Behavior Analysts (BCBAs) already heating up? I work as a behavioral technician, so I wanted to look at this the way a provider or a workforce planner might: which states have rising need but quieter hiring?

## Key findings

1. **Rates differ a lot by state, and every state with data grew.** In 2024-25 the highest school-identified autism rate was Massachusetts (21.43 per 1,000 residents ages 5 to 21), followed by Minnesota (21.32) and Pennsylvania (20.06). The lowest was Montana (5.61). All 49 ranked states grew by at least 20.7% from 2021-22 to 2024-25, and the District of Columbia grew fastest (66.3%).
2. **Nine states show rising need with quieter hiring.** Using the medians of the 29 states with posting data (not counting Arizona), 9 of the 30 states with posting data grew faster than the median and have fewer BCBA job postings per 1,000 students than the median: Texas, Alabama, New York, California, Oregon, Illinois, Pennsylvania, Oklahoma and Ohio.
3. **Six of those nine held up in my stress tests.** Texas, Alabama, New York, California, Pennsylvania and Oklahoma stayed in the group when I changed the base year, moved the cut lines to the 40th and 60th percentiles, and left out the highest-hiring state (New Hampshire). Oregon, Illinois and Ohio are borderline, so I describe them with care.

This is a screening shortlist, not a ranking of the best places to work.

## Data sources

| Source | What I used | Link |
|---|---|---|
| U.S. Department of Education, IDEA Section 618 State Part B Child Count and Educational Environments | Autism child counts by state, school years 2020-21 to 2024-25 | https://catalog.data.gov/dataset/idea-section-618-state-part-b-child-count-and-educational-environments |
| U.S. Census Bureau, State Population by Characteristics 2020-2025 (Vintage 2025) | Resident population by age, used as the denominator | https://www.census.gov/data/datasets/time-series/demo/popest/2020s-state-detail.html |
| BACB / Lightcast, US Employment Demand for Behavior Analysts 2010-2025 (updated January 2026) | BCBA job postings in 2024 and 2025, top 30 states | https://www.bacb.com/wp-content/us_employmentdemand_ba/ |

The BACB report is a PDF table. I typed the 30 state rows into a spreadsheet by hand and checked my calculated percent changes against the reported ones (all within 0.5 points; the report rounds). That file is in `data/`. I did not upload the PDF.

## Method

1. Loaded the five IDEA files, the Census file and the BACB table into BigQuery as raw tables.
2. Checked the grain of the IDEA data (state x environment x disability category) and used only the two Total environment rows so nothing is counted twice.
3. Cleaned and joined the tables in SQL, keeping suppressed values as NULL instead of turning them into zeros.
4. Calculated the school-age autism rate per 1,000 residents ages 5 to 21, growth from 2021-22 to 2024-25, ranks and quadrant groups with CTEs, joins and window functions.
5. Validated the results (12 tests), ran stress tests on the quadrant groups, and built the Tableau Public dashboard.

The 12 tests include totals reconciled with the published Department of Education tables, three states (California, Ohio and Texas) checked by hand against the raw file, and a full rebuild of the tables from scratch.

## Limitations

- **Identified students, not true prevalence.** The counts are children served under the autism category of special education. Each state sets its own eligibility criteria, so rates are not directly comparable between states and are not true prevalence.
- **Postings are a proxy.** BACB/Lightcast postings cover only the top 30 states, and a posting is not a job filled. 21 jurisdictions have no posting data and are labeled "No posting data".
- **Arizona changed its reporting.** In 2024-25 Arizona updated its federal primary need indicator, and its school-age autism count dropped 27.7%. I kept Arizona in the tables but left it out of the growth ranking and the quadrant medians, and labeled it "Definition change". Its 2024-25 rate and growth are understated.
- **Iowa has no school-age count.** Its Total rows are marked as a data quality concern in all five years, so Iowa has no rate or rank. A few other state-years are also missing (Louisiana 2020-21, New Mexico 2023-24). Missing values stay NULL and are left out of rates, growth and medians.
- **School age is the main measure.** Arizona and New Jersey report children ages 3 to 5 as developmental delay, so their early-childhood autism counts are too low. I used school age (5 to 21) for every state so the comparison is fair. The 3-to-21 version is kept as a second column.
- **Puerto Rico and the other territories are not included.** The Census state file has 50 states and the District of Columbia only. The Bureau of Indian Education and the national row are also excluded.
- **2021-22 is the base year.** 2020-21 is distorted by the pandemic. Using 2020-21 would move two states (Oregon and Washington) between groups.
- **Growth is relative.** A state with a low starting rate can show high growth.

## How to reproduce

1. Create a BigQuery sandbox project and a dataset named `autism_market`.
2. Load the seven raw tables: five IDEA files, the Census file and `data/bacb_bcba_postings.csv`. The loading settings are in Decision D2 of the [project summary](docs/project_summary.md), and every column is described in the [data dictionary](docs/data_dictionary.md).
3. Run the scripts in `sql/` in this order:
   `01_dim_state.sql`, `02_stg_idea_autism.sql`, `03_stg_pop_3_21.sql`, `04_stg_bacb_postings.sql`, `05_idea_autism_state_year.sql`, `06_autism_rates.sql`, `07_state_summary.sql`, `08_opportunity_summary.sql`, `09_opportunity_quadrants.sql`
4. Run the checks in `sql/00_tests.sql`.
5. Export `opportunity_quadrants` and `autism_rates` to CSV (saved in `outputs/`) and connect them in Tableau.

BigQuery sandbox tables expire after 60 days, so re-run the scripts if they disappear.

## Repository contents

- `sql/`: numbered scripts, a profiling folder and the tests
- `data/`: the BACB table I typed, with a note on its source
- `docs/`: [data dictionary](docs/data_dictionary.md) (also as an [Excel file](docs/data_dictionary.xlsx)) and a [summary of my project log](docs/project_summary.md)
- `outputs/`: the two CSV files used in Tableau

## About me

I am Carly Campbell, a lead behavioral technician in San Diego with a degree in Child and Family Development, moving into data analytics. LinkedIn: [linkedin.com/in/carly-campbell333](https://www.linkedin.com/in/carly-campbell333/)
