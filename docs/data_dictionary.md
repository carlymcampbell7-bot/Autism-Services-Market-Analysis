# Data dictionary

Every table in the `autism_market` BigQuery dataset: where it comes from, what one row means, and what each column holds. Raw tables are loaded as downloaded and never edited. The clean and analysis tables are rebuilt by the SQL scripts in [`sql/`](../sql). The same content is in [`data_dictionary.xlsx`](data_dictionary.xlsx).

Decision IDs (D1 to D12) refer to the decisions listed in [`project_summary.md`](project_summary.md).

## Tables

| Table | Layer | Rows | Date loaded or built | One row is |
|---|---|---|---|---|
| raw_idea_2020_21 | raw | 16226 | 2026-12-09 | One row per state or reporting area x disability category x education environment (61 x 14 x 19 = 16,226 per year). All five tables have 16,226 data rows. |
| raw_idea_2021_22 | raw | 16226 | 2026-12-09 | Same as raw_idea_2020_21 |
| raw_idea_2022_23 | raw | 16226 | 2026-12-09 | Same as raw_idea_2020_21 |
| raw_idea_2023_24 | raw | 16226 | 2026-12-09 | Same as raw_idea_2020_21 |
| raw_idea_2024_25 | raw | 16226 | 2026-12-09 | One row per state or reporting area x disability category x education environment (61 x 14 x 19 = 16,226, confirmed from the file). |
| raw_census_alldata6_2025 | raw | 236846 | 2026-12-09 | One row per state/geography x sex x origin x race x single year of age (0 to 85+) |
| raw_bacb_postings | raw | 30 | 2026-12-09 | One row per state (top 30 states only) |
| dim_state | clean | 51 | 2026-12-13 | One row per state |
| stg_idea_autism | clean | 255 | 2026-12-13 | One row per state x school year (51 x 5 = 255), autism only |
| stg_pop_3_21 | clean | 255 | 2026-12-15 | One row per state x school year |
| stg_bacb_postings | clean | 30 | 2026-12-15 | One row per state |
| idea_autism_state_year | analysis | 255 | 2026-12-17 | One row per state x school year (51 x 5 = 255) |
| autism_rates | analysis | 255 | 2026-12-17 | One row per state x school year (51 x 5 = 255) |
| state_summary | analysis | 51 | 2026-12-17 | One row per state (51) |
| opportunity_summary | analysis | 51 | 2026-12-17 | One row per state (51); 30 states have posting data |
| opportunity_quadrants | analysis | 51 | 2026-12-17 | One row per state (51) |


## Table details

### `raw_idea_2020_21` (raw)

- **Source:** IDEA Section 618 Child Count and Educational Environments, school year 2020-21
- **Link:** https://catalog.data.gov/dataset/2020-21-state-level-data-file-and-supporting-documentation-part-b-child-count-educational-
- **File:** raw_idea_2020_21.csv
- **Notes:** Loaded 'as is'. Header rows to skip = 5. 4 footer legend lines for -, x, * plus 1 blank row. Table has 16,227 rows incl. 1 blank row. Never edited.

### `raw_idea_2021_22` (raw)

- **Source:** IDEA Section 618 Child Count and Educational Environments, school year 2021-22
- **Link:** https://catalog.data.gov/dataset/2021-22-state-level-data-file-and-supporting-documentation-part-b-child-count-educational-
- **File:** raw_idea_2021_22.csv
- **Notes:** Table has 16,227 rows incl. 1 blank row. 4 footer legend lines + 1 blank row. Never edited.

### `raw_idea_2022_23` (raw)

- **Source:** IDEA Section 618 Child Count and Educational Environments, school year 2022-23
- **Link:** https://catalog.data.gov/dataset/2022-23-state-level-data-file-and-supporting-documentation-part-b-child-count-educational-
- **File:** raw_idea_2022_23.csv
- **Notes:** Table has 16,227 rows incl. 1 blank row. 4 footer legend lines + 1 blank row. Never edited.

### `raw_idea_2023_24` (raw)

- **Source:** IDEA Section 618 Child Count and Educational Environments, school year 2023-24
- **Link:** https://catalog.data.gov/dataset/2023-24-state-level-data-file-and-supporting-documentation-part-b-child-count-educational-
- **File:** raw_idea_2023_24.csv
- **Notes:** Table has 16,228 rows incl. 2 blank rows. 5 footer lines (4 legend lines + a Sources line). Never edited.

### `raw_idea_2024_25` (raw)

- **Source:** IDEA Section 618 Child Count and Educational Environments, school year 2024-25. Extraction date 7/30/2025; file specifications 002 and 089. U.S. Department of Education, Office of Special Education Programs (EDPass).
- **Link:** https://catalog.data.gov/dataset/2024-25-state-level-data-file-and-supporting-documentation-part-b-child-count-educational-
- **File:** raw_idea_2024_25.csv
- **Notes:** Table has 16,226 rows, 0 blank rows. No footer legend; the Sources line is in the header rows. Never edited.

### `raw_census_alldata6_2025` (raw)

- **Source:** U.S. Census Bureau, State Population by Characteristics, Vintage 2025 (SC-EST2025-ALLDATA6)
- **Link:** https://www2.census.gov/programs-surveys/popest/datasets/2020-2025/state/asrh/sc-est2025-alldata6.csv
- **File:** sc-est2025-alldata6.csv
- **Notes:** Released June 25, 2026. Filters used later: SEX = 0, ORIGIN = 0, sum the six RACE groups, AGE 3 to 21. Table has 236,846 rows = 236,844 real (51 states x 4,644) + 2 junk rows with no state (checked 2026-12-13). Never edited.

### `raw_bacb_postings` (raw)

- **Source:** BACB / Lightcast, US Employment Demand for Behavior Analysts 2010-2025 (updated Jan 2026)
- **Link:** https://www.bacb.com/wp-content/us_employmentdemand_ba/
- **File:** Hand-typed from the BACB report table
- **Notes:** Hand-typed. Covers only the top 30 states, so other states have no posting data. Not a complete count of all BCBA jobs.

### `dim_state` (clean)

- **Source:** Built in Phase 7 from the Census file's state codes and names
- **Notes:** Lookup table: state_fips, state_name, census_region. Joins the three sources on state name. 51 rows = 50 states + District of Columbia. Puerto Rico and the other territories are left out (Decisions D5 and D9).

### `stg_idea_autism` (clean)

- **Source:** Built from the five raw_idea_* tables (Phase 7)
- **Notes:** Autism rows only. Suppression symbols converted to NULL with is_missing = TRUE. Never converted to 0.

### `stg_pop_3_21` (clean)

- **Source:** Built from raw_census_alldata6_2025 (Phase 7)
- **Notes:** Population ages 3-21 (pop_3_21) and ages 5-21 (pop_5_21), SEX = 0, ORIGIN = 0, six race groups summed. Matched to the school year (2020-21 uses POPESTIMATE2020, and so on). pop_5_21 is the denominator for the main school age rate (Decision D11).

### `stg_bacb_postings` (clean)

- **Source:** Built from raw_bacb_postings (Phase 7)
- **Notes:** Cleaned state names matching dim_state.

### `idea_autism_state_year` (analysis)

- **Source:** stg_idea_autism, aggregated (Phase 9)
- **Notes:** Autism students per state-year: autism_students (school age, ages 5 to 21, the main measure, D11) and autism_students_3_21 (ages 3 to 21, second check). n_missing_rows is 1 for the 8 state-years with a suppressed count. A suppressed school age count gives NULL, not a low number (7 state-years). Built by sql/05_idea_autism_state_year.sql.

### `autism_rates` (analysis)

- **Source:** idea_autism_state_year joined to stg_pop_3_21 (Phase 9)
- **Notes:** Adds pop_5_21 and pop_3_21. autism_per_1000 = school age students per 1,000 residents ages 5 to 21 (main rate); autism_per_1000_3_21 = second check (ages 3 to 21). Rate is NULL for the 7 state-years with no school age count. Built by sql/06_autism_rates.sql.

### `state_summary` (analysis)

- **Source:** autism_rates (Phase 9)
- **Notes:** Rates for 2021-22 and 2024-25, growth between them (base year 2021-22, D8) and two ranks (1 = highest). Iowa has no rate or rank (D10). Arizona keeps its rates but has no growth_rank (D12, 2024-25 classification change), so growth_rank covers 49 states and rate_rank 50. Built by sql/07_state_summary.sql.

### `opportunity_summary` (analysis)

- **Source:** state_summary joined to stg_bacb_postings (Phase 9)
- **Notes:** LEFT JOIN to stg_bacb_postings keeps all 51 rows; the 21 states without posting data have NULL postings. Adds postings_per_1000_students and posting_growth_pct. Built by sql/08_opportunity_summary.sql.

### `opportunity_quadrants` (analysis)

- **Source:** opportunity_summary (Phase 9)
- **Notes:** Median-split quadrant labels (4 groups, plus No posting data, No rate data and Definition change for Arizona). Medians leave out Arizona (D12). A screening analysis, not a final recommendation. Built by sql/09_opportunity_quadrants.sql.

## Columns

### raw_idea_* (all 5 years)

| Column | Type | Meaning | Example | Allowed values or codes | Known issues | Cleaning rule |
|---|---|---|---|---|---|---|
| Year | STRING | Calendar year the school year starts in (the 2024-25 file says 2024) | 2024 | 2020 to 2024 (one value per file) | Confirmed for 2020-21 (all 16,226 data rows say 2020) and 2024-25 (all 16,226 say 2024). The other three files are not checked row by row. | Cast to INT64 as school_year_start |
| State Name | STRING | State or reporting area | California | 50 states + District of Columbia, PLUS non-states: Bureau of Indian Education, American Samoa, Guam, Northern Marianas, Puerto Rico, Virgin Islands, Federated States of Micronesia, Republic of Palau, Republic of the Marshall Islands, and 'US, Outlying Areas, and Freely Associated States' (a national total) | 61 values in 2024-25. The national total row would double count if kept. Territories and BIE have no Census match in the state file. | Keep only names that match dim_state (50 states + DC). Puerto Rico, the other territories, the Bureau of Indian Education and the national total row are dropped (Decisions D5 and D9). |
| SEA Education Environment | STRING | Where the student receives services. 19 values per state x disability. | Home; Separate Class; Inside regular class 80% or more of the day | 17 detail environments plus two TOTAL rows: 'Total, Early Childhood' and 'Total, School Age' | THE DOUBLE-COUNT TRAP: the 17 detail rows add up exactly to the two Total rows (checked for California, Texas and Alabama). Summing all 19 doubles the count. | Keep ONLY the two Total rows ('Total, Early Childhood' and 'Total, School Age'). |
| SEA Disability Category | STRING | IDEA disability category. 14 values. | Autism | All Disabilities, Autism, Deaf-blindness, Developmental delay, Emotional disturbance, Hearing impairment, Intellectual disability, Multiple disabilities, Orthopedic impairment, Other health impairment, Specific learning disability, Speech or language impairment, Traumatic brain injury, Visual impairment | All Disabilities' is a total across categories; never add it to the others. | Filter = 'Autism' (exact label, 2024-25). Check that the label is identical in the other four years. |
| Age 3 | STRING | Students age 3 (early childhood) | 10165 | number, or -, x, * | Filled only on early-childhood rows; '-' on school-age rows | Not used directly; use the Age 3 to 5 total |
| Age 4 | STRING | Students age 4 (early childhood) | 14585 | number, or -, x, * | Same as above | Not used directly |
| Age 5 (Early Childhood) | STRING | Students age 5 who are still in early childhood programs (e.g. pre-K) | 344 | number, or -, x, * | The column that broke your load (spaces and parentheses), fixed with character map V2. Age 5 appears twice: here and under School Age, as different students. | Not used directly |
| Age 3 to 5 (Early Childhood) | STRING | TOTAL students ages 3 to 5 in early childhood | 25094 (California, Autism, Total EC row) | number, or -, x, * | Header confirmed identical in the 2020-21 and 2024-25 files. Filled on early-childhood rows (detail rows and the Total row); '-' on school-age rows. Only the 'Total, Early Childhood' row is kept, so detail rows are not double counted. 2024-25 check (12-13), all rows: 0 NULLs; non-numeric values are only '-' (7,875 rows) and '*' (130 rows). | USED. EC part of students: SAFE_CAST on the Total, Early Childhood row. |
| Age 5 (School Age) | STRING | Students age 5 enrolled in school age (kindergarten) | 17588 (California, Autism) | number, or -, x, * | 2024-25 header has a LEADING SPACE (' Age 5 (School Age)'); the 2020-21 header does not. BigQuery may rename it either way. Not used directly. | Not used directly |
| Age 6 through Age 21 (16 columns: Age 6, Age 7 ... Age 21) | STRING | Students by single year of age, school age | 17223 (Age 6; California, Autism, Total School Age, 2024-25) | number, or -, x, * | Single years can be suppressed even when totals are not. In the 2020-21 file, California's autism Total School Age row shows '-' for every single year of age. | Not used (the age 5-21 total is used) |
| Age 5 (School Age)-21 | STRING | TOTAL students ages 5 to 21, school age | 163253 (California, Autism, Total School Age row) | number, or -, x, * | Header confirmed identical in the 2020-21 and 2024-25 files. Must pair with Age 3 to 5 for the full 3-21 count. Ages 6-21 is a different column: it leaves out age 5. 2024-25 check (12-13), all rows: 0 NULLs; non-numeric values are only '-' (8,699 rows) and '*' (117 rows). | USED. School-age part of students: SAFE_CAST on the Total, School Age row. students = EC total + SA total. |
| Age 5 (School Age)-11, Age 6-11, Age 12-17, Age 18-21, Ages 6-21 | STRING | Student counts by age band | 101553 (Age 5 (School Age)-11), 52832 (Age 12-17), 8868 (Age 18-21), 145665 (Ages 6-21); California, Autism, Total School Age, 2024-25 | number, or -, x, * | Overlapping bands (5-11 includes 6-11). Never add them together. | Not used |
| Race and ethnicity columns (7 early childhood + 7 school age) | STRING | Students by race/ethnicity: American Indian or Alaska Native, Asian, Black or African American, Hispanic/Latino, Native Hawaiian or Other Pacific Islander, Two or More Races, White | 87920 (Hispanic/Latino - School Age; California, Autism, Total School Age, 2024-25) | number, or -, x, * | Not part of this analysis. Confirmed in BigQuery (years_present query): 2 tables (2020-21, 2021-22) have 'Hispanic/Latino Early - Childhood' and 3 tables have 'Hispanic/Latino - Early Childhood'. In BigQuery the name is Hispanic_Latino ... Race labels also vary within a file ('Two or More' vs 'Two or more'). Left as is. | Not used |
| Sex and English learner columns (Female, Male, EL Yes, EL No; early childhood and school age) | STRING | Students by sex and English learner status | 33109 (Female - School Age) and 129954 (Male - School Age); California, Autism, Total School Age, 2024-25 | number, or -, x, * | Not part of this analysis. On early childhood totals the sex and EL columns show '-' for some rows. | Not used |
| Suppression symbol: - | n/a | Data not available (legend text: ' -  Data not available') | - | Appears in any numeric column. Most common: age columns that do not apply to that row (early childhood rows have '-' in school-age columns). | Mostly means 'column does not apply', not a hidden small number. Never convert to 0. | NULL; is_missing = TRUE only if it appears in a column you actually use (Age 3 to 5 or Age 5-21 on a Total row) |
| Suppression symbol: x | n/a | Data suppressed due to small cell size | x | Appears in numeric columns | A real count exists but is small (privacy). Never convert to 0. Not present in the two count columns on the autism Total rows in 2020-21 and 2024-25 (checked 12-22); the other three years are not checked. | NULL + is_missing = TRUE |
| Suppression symbol: * | n/a | Data suppressed due to data quality concerns | * | Appears in numeric columns | Seen in 2024-25 on a Total row for Iowa (school age). Legend wording changed over time: 2020-21 says 'Data flagged due to questionable data quality'. Never convert to 0. | NULL + is_missing = TRUE |
| Header and footer rows in the file | n/a | Rows 1-4 hold the extraction date, legend and Source line; row 5 is blank; column names are in row 6 of the file as downloaded | Extraction Date: 7/30/2025 | Source line (2024-25): U.S. Department of Education, Office of Special Education Programs. EDPass: IDEA Part B Child Count and Educational Environments Collection, 2024-25. Data extracted as of July 30, 2025 from file specifications 002 and 089. | Header layout differs by year. 2020-21 to 2023-24: column names on line 5, legend as footer rows (loaded with Header rows to skip = 5). 2024-25: legend moved into the header and the column names are on line 6, so it was loaded with Header rows to skip = 6. | Skip the header block when loading; never edit the CSV |
| Rows per file (2024-25) | n/a | 16,226 = 61 areas x 14 disability categories x 19 environments | 16226 | Matches your BigQuery count | Good grain check: every state x disability has exactly 19 rows. | Use as the row-count test for each year |


### raw_census_alldata6_2025

| Column | Type | Meaning | Example | Allowed values or codes | Known issues | Cleaning rule |
|---|---|---|---|---|---|---|
| SUMLEV | STRING or INT64 | Geographic summary level | 40 | 040 = state | None expected | Keep as is |
| REGION | STRING or INT64 | Census region code | 1, 2, 3, 4 | 1 Northeast, 2 Midwest, 3 South, 4 West (Census coding; verify in the file's layout notes) | None expected | Feeds census_region in dim_state |
| DIVISION | STRING or INT64 | Census division code | 6 (Alabama), 9 (California) | 1 New England, 2 Middle Atlantic, 3 East North Central, 4 West North Central, 5 South Atlantic, 6 East South Central, 7 West South Central, 8 Mountain, 9 Pacific (checked against the states in the file) | None expected | Not used in the analysis |
| STATE | STRING or INT64 | State FIPS code | 06 (California) | FIPS codes | May load as a number and lose the leading zero | Use as state_fips; pad to 2 digits if needed |
| NAME | STRING | State name | California | Full state names, incl. District of Columbia | Checked 12-22: the file has the 50 states and District of Columbia (51 areas). Puerto Rico is not in it. | Trim spaces; join key to dim_state |
| SEX | INT64 | Sex | 0, 1, 2 | 0 = total, 1 = male, 2 = female | Filtering on only one value is required or counts double | Filter SEX = 0 |
| ORIGIN | INT64 | Hispanic origin | 0, 1, 2 | 0 = total, 1 = not Hispanic, 2 = Hispanic | Same double-counting risk as SEX | Filter ORIGIN = 0 |
| RACE | INT64 | Race group | 1 to 6 | 1 White alone, 2 Black alone, 3 American Indian/Alaska Native alone, 4 Asian alone, 5 Native Hawaiian/Pacific Islander alone, 6 Two or more races | Rows are split by race, so one state-age has 6 rows | Sum all six race groups |
| AGE | INT64 | Single year of age | 0 to 85 | 0 to 84 = single years, 85 = 85 and older | Only ages 3 to 21 are used (school-age and early-childhood services) | Filter AGE BETWEEN 3 AND 21 |
| ESTIMATESBASE2020 | INT64 | April 1, 2020 estimates base | 33284 (Alabama, RACE 1, AGE 0, SEX 0, ORIGIN 0) | whole numbers | Not used | Ignore |
| POPESTIMATE2020 to POPESTIMATE2025 | INT64 | Population estimate for July 1 of each year | 33527 (POPESTIMATE2020) to 36664 (POPESTIMATE2025); same Alabama row | whole numbers | Six columns. Vintage 2025 estimates may be revised later. | Unpivot to one row per year in stg_pop_3_21, matched to the school year start |


### raw_bacb_postings

| Column | Type | Meaning | Example | Allowed values or codes | Known issues | Cleaning rule |
|---|---|---|---|---|---|---|
| state_name | STRING | State name | California | Top 30 states only | Hand-typed, so check spelling against dim_state | Trim; match dim_state |
| postings_2024 | INT64 | BCBA-related job postings in 2024 (Lightcast) | 19578 (California) | whole numbers | Only for top 30 states. In the CSV copy of the sheet (data/bacb_bcba_postings.csv) California's 2024 value is written with a comma ('19,578'). Remove the comma before casting, or SAFE_CAST to INT64 returns NULL. | None |
| postings_2025 | INT64 | BCBA-related job postings in 2025 (Lightcast) | 20258 (California) | whole numbers | Only for top 30 states | None |
| pct_change_reported | FLOAT64 | Percent change in postings as reported by BACB | 3 (California) | percent | Reported figure, not calculated by me; recompute from the two columns to verify. Reported as whole-number percents (rounded). Checked 12-13: the largest gap from my 1-decimal calculation is about 0.5, so no typos. The hand-typed sheet also has a pct_change_calc column (my own calculation, for example 3.473286342 for California) that is not carried into stg_bacb_postings. | Compare with my own calculation |


### dim_state

| Column | Type | Meaning | Example | Allowed values or codes | Known issues | Cleaning rule |
|---|---|---|---|---|---|---|
| state_fips | INT64 | 2-digit state FIPS code | 6 | FIPS |  | From Census STATE, cast to INT64 (so no leading zero: 6 for California) |
| state_name | STRING | State name | California |  |  | From Census NAME, trimmed |
| census_region | STRING | Census region name | West | Northeast, Midwest, South, West |  | Mapped from REGION code |


### stg_idea_autism

| Column | Type | Meaning | Example | Allowed values or codes | Known issues | Cleaning rule |
|---|---|---|---|---|---|---|
| school_year_start | INT64 | First calendar year of the school year | 2024 (for 2024-25) | 2020 to 2024 |  | From the source table / file |
| state_name | STRING | State name | California | Must match dim_state |  | Trim |
| students_ec | INT64 | Autism students ages 3 to 5 in early childhood (from the 'Total, Early Childhood' row) | 0 (Arizona, 2020-21) | whole numbers or NULL | NULL where suppressed (-, x, *). Real 0 in Arizona 2020-21 to 2022-23 and New Jersey 2022-23 to 2024-25: these states report children ages 3 to 5 as developmental delay, so autism is 0 (Findings row 16). Too low for those state-years; used only in the second check (Decision D11). | SAFE_CAST of Age 3 to 5 on the Total, Early Childhood row |
| students_sa | INT64 | Autism students ages 5 to 21 in school age (from the 'Total, School Age' row). Main measure for the rates (Decision D11). | 15284 (Arizona, 2020-21) | whole numbers or NULL | NULL where suppressed (-, x, *) | SAFE_CAST of Age 5-21 on the Total, School Age row |
| students | INT64 | Autism students ages 3 to 21: students_ec + students_sa | 15284 (Arizona, 2020-21) | whole numbers or NULL | NULL where either part is suppressed: Iowa (all 5 years), Louisiana 2020-21 and 2021-22, New Mexico 2023-24 (8 state-years) | students_ec + students_sa; NULL if either is NULL |
| students_raw | STRING | Original text of both parts before conversion, joined as 'early childhood + school age' | 0 + 15284 (Arizona, 2020-21) | number or -, x, * | Kept for audit | None; do not edit |
| is_missing | BOOL | TRUE when the value was suppressed or not numeric | TRUE (Iowa, any year) |  |  | students_ec IS NULL OR students_sa IS NULL |


### stg_pop_3_21

| Column | Type | Meaning | Example | Allowed values or codes | Known issues | Cleaning rule |
|---|---|---|---|---|---|---|
| school_year_start | INT64 | First calendar year of the school year | 2024 | 2020 to 2024 | Uses the July 1 estimate of the start year | School year 2020-21 uses POPESTIMATE2020, and so on through 2024-25 with POPESTIMATE2024 |
| state_name | STRING | State name | California |  |  |  |
| pop_3_21 | INT64 | Residents ages 3 to 21 | 9657540 (California, 2020-21) | whole numbers |  | SUM across ages 3-21, six race groups; SEX = 0, ORIGIN = 0 |
| pop_5_21 | INT64 | Residents ages 5 to 21 (the population for the main school age rate) | 8715079 (California, 2020-21) | whole numbers | Smaller than pop_3_21 | SUM of ages 5-21, six race groups; SEX = 0, ORIGIN = 0 |


### stg_bacb_postings

| Column | Type | Meaning | Example | Allowed values or codes | Known issues | Cleaning rule |
|---|---|---|---|---|---|---|
| state_name | STRING | State name | California | Top 30 states |  | Trim |
| postings_2024 | INT64 | BCBA-related postings 2024 | 19578 (California) | whole numbers |  | SAFE_CAST of raw column |
| postings_2025 | INT64 | BCBA-related postings 2025 | 20258 (California) |  |  | SAFE_CAST of raw column |
| pct_change_reported | FLOAT64 | Percent change in postings from 2024 to 2025, as printed in the BACB report | 3.0 (California) | -10 to 102 | Rounded to whole numbers in the report; within 0.5 of the value calculated from the two posting columns | SAFE_CAST of raw column |


### idea_autism_state_year

| Column | Type | Meaning | Example | Allowed values or codes | Known issues | Cleaning rule |
|---|---|---|---|---|---|---|
| school_year_start | INT64 | First calendar year of the school year | 2024 (for 2024-25) | 2020 to 2024 |  | From stg_idea_autism (grouped by school_year_start and state_name) |
| state_name | STRING | State name | California | Must match dim_state |  | From stg_idea_autism (grouped) |
| autism_students | INT64 | Autism students ages 5 to 21 (school age). The main measure (Decision D11). | 13137 (Alabama, 2024-25) | whole numbers or NULL | NULL (not a low number) where the school age count was suppressed: Iowa (all 5 years), Louisiana 2020-21 and New Mexico 2023-24 (7 state-years). | SUM(students_sa) |
| autism_students_3_21 | INT64 | Autism students ages 3 to 21 (early childhood + school age). Used only for the second check (D11). | 14279 (Alabama, 2024-25: 1,142 + 13,137) | whole numbers or NULL | NULL for the 8 missing state-years (also Louisiana 2021-22). Too low for Arizona 2020-21 to 2022-23 and New Jersey 2022-23 to 2024-25, which report autism as 0 for ages 3 to 5 (Findings row 16). | SUM(students) |
| n_missing_rows | INT64 | Number of rows with a suppressed count behind the value (0 or 1, since there is one row per state-year) | 1 (Iowa, any year) | 0 or 1 | 1 for the 8 missing state-years. For Louisiana 2021-22, autism_students has a value but autism_students_3_21 is NULL. | COUNTIF(is_missing) |


### autism_rates

| Column | Type | Meaning | Example | Allowed values or codes | Known issues | Cleaning rule |
|---|---|---|---|---|---|---|
| school_year_start | INT64 | First calendar year of the school year | 2024 (for 2024-25) | 2020 to 2024 |  | From idea_autism_state_year |
| state_name | STRING | State name | California | Must match dim_state |  | From idea_autism_state_year; joined to stg_pop_3_21 on state_name and school_year_start |
| autism_students | INT64 | Autism students ages 5 to 21 (copied from idea_autism_state_year) | 13137 (Alabama, 2024-25) | whole numbers or NULL | NULL for the same 7 state-years as in idea_autism_state_year | Copied |
| autism_students_3_21 | INT64 | Autism students ages 3 to 21 (copied from idea_autism_state_year) | 14279 (Alabama, 2024-25) | whole numbers or NULL | NULL for the 8 missing state-years | Copied |
| pop_5_21 | INT64 | Residents ages 5 to 21 for the same state and school year | 8715079 (California, 2020-21) | whole numbers | Smaller than pop_3_21 | Joined from stg_pop_3_21 |
| pop_3_21 | INT64 | Residents ages 3 to 21 for the same state and school year | 9657540 (California, 2020-21) | whole numbers |  | Joined from stg_pop_3_21 |
| autism_per_1000 | FLOAT64 | School age autism students per 1,000 residents ages 5 to 21. The main rate (D11). | 11.873 (Alabama, 2024-25) | positive numbers or NULL | NULL for the 7 state-years with no school age count. A rate of identified students, not true prevalence: states differ in how they identify and classify autism. | SAFE_DIVIDE(autism_students, pop_5_21) * 1000 |
| autism_per_1000_3_21 | FLOAT64 | Autism students ages 3 to 21 per 1,000 residents ages 3 to 21. Second check only (D11). | NULL (Iowa, any year) | positive numbers or NULL | Too low for the 6 state-years where Arizona and New Jersey report autism as 0 for ages 3 to 5. Leave those out of the second check. | SAFE_DIVIDE(autism_students_3_21, pop_3_21) * 1000 |


### state_summary

| Column | Type | Meaning | Example | Allowed values or codes | Known issues | Cleaning rule |
|---|---|---|---|---|---|---|
| state_name | STRING | State name (one row per state) | Washington | 51 states incl. DC |  | From autism_rates (grouped by state_name) |
| rate_2021_22 | FLOAT64 | autism_per_1000 in 2021-22, the base year (Decision D8) | 10.715 (Washington) | positive numbers or NULL | NULL for Iowa (D10) | MAX(IF(school_year_start = 2021, autism_per_1000, NULL)) |
| rate_2024_25 | FLOAT64 | autism_per_1000 in 2024-25 | 14.182 (Washington) | positive numbers or NULL | NULL for Iowa (D10) | MAX(IF(school_year_start = 2024, autism_per_1000, NULL)) |
| students_2024_25 | INT64 | Autism students ages 5 to 21 in 2024-25 | 22505 (Washington) | whole numbers or NULL | NULL for Iowa. Arkansas (8,284) matches the published ED Table 3. | MAX(IF(school_year_start = 2024, autism_students, NULL)) |
| rate_growth_pct | FLOAT64 | Growth in the rate from 2021-22 to 2024-25, as a fraction (0.32 = 32%) | 0.3235 (Washington) | numbers or NULL | NULL for Iowa. Louisiana has a value because its 2021-22 school age count (6,490) is present. Does not adjust for changes in how states identify autism. | SAFE_DIVIDE(rate_2024_25 - rate_2021_22, rate_2021_22) |
| rate_rank | INT64 | Rank of rate_2024_25 (1 = highest rate) | 19 (Washington) | 1 to 50, or NULL | NULL for Iowa, so the ranks cover 50 states | IF(rate_2024_25 IS NULL, NULL, RANK() OVER (ORDER BY rate_2024_25 DESC)) |
| growth_rank | INT64 | Rank of rate_growth_pct (1 = fastest growth) | 27 (Washington) | 1 to 50, or NULL | NULL for Iowa and for Arizona (D12: Arizona changed how it classifies primary disability in 2024-25, so its growth is understated). Ranks cover 49 states. | IF(state_name = 'Arizona' OR growth IS NULL, NULL, RANK() OVER (ORDER BY IF(state_name = 'Arizona', NULL, growth) DESC)), where growth = SAFE_DIVIDE(rate_2024_25 - rate_2021_22, rate_2021_22) |


### opportunity_summary

| Column | Type | Meaning | Example | Allowed values or codes | Known issues | Cleaning rule |
|---|---|---|---|---|---|---|
| state_name | STRING | State name (one row per state) | Washington | 51 states incl. DC |  | From state_summary (s.*) |
| rate_2021_22 | FLOAT64 | Copied from state_summary | 10.715 (Washington) | positive numbers or NULL | NULL for Iowa | Copied (s.*) |
| rate_2024_25 | FLOAT64 | Copied from state_summary | 14.182 (Washington) | positive numbers or NULL | NULL for Iowa | Copied (s.*) |
| students_2024_25 | INT64 | Copied from state_summary | 22505 (Washington) | whole numbers or NULL | NULL for Iowa | Copied (s.*) |
| rate_growth_pct | FLOAT64 | Copied from state_summary | 0.3235 (Washington) | numbers or NULL | NULL for Iowa | Copied (s.*) |
| rate_rank | INT64 | Copied from state_summary | 19 (Washington) | 1 to 50, or NULL | NULL for Iowa | Copied (s.*) |
| growth_rank | INT64 | Copied from state_summary | 27 (Washington) | 1 to 50, or NULL | NULL for Iowa and Arizona (D12) | Copied (s.*) |
| postings_2024 | INT64 | BCBA postings in 2024 | 19578 (California) | whole numbers or NULL | NULL for the 21 jurisdictions outside the BACB top 30 (LEFT JOIN) | From stg_bacb_postings, LEFT JOIN on state_name |
| postings_2025 | INT64 | BCBA postings in 2025 | 20258 (California) | whole numbers or NULL | NULL for the 21 jurisdictions outside the BACB top 30 | From stg_bacb_postings, LEFT JOIN on state_name |
| postings_per_1000_students | FLOAT64 | BCBA postings in 2025 per 1,000 autism students ages 5 to 21 (students_2024_25) | 124.09 (California) | positive numbers or NULL | NULL for states without posting data and for Iowa. Postings are a rough signal, not jobs filled. | SAFE_DIVIDE(postings_2025, students_2024_25) * 1000 |
| posting_growth_pct | FLOAT64 | Growth in postings from 2024 to 2025, as a fraction (0.03 = 3%) | 0.0347 (California, calculated from 19,578 and 20,258) | numbers or NULL | NULL for states without posting data. Calculated from the two posting columns; stg_bacb_postings.pct_change_reported is the rounded value printed in the report. | SAFE_DIVIDE(postings_2025 - postings_2024, postings_2024) |


### opportunity_quadrants

| Column | Type | Meaning | Example | Allowed values or codes | Known issues | Cleaning rule |
|---|---|---|---|---|---|---|
| state_name | STRING | State name (one row per state) | Washington | 51 states incl. DC |  | From opportunity_summary (o.*) |
| rate_2021_22 | FLOAT64 | Copied from opportunity_summary | 10.715 (Washington) | positive numbers or NULL | NULL for Iowa | Copied (o.*) |
| rate_2024_25 | FLOAT64 | Copied from opportunity_summary | 14.182 (Washington) | positive numbers or NULL | NULL for Iowa | Copied (o.*) |
| students_2024_25 | INT64 | Copied from opportunity_summary | 22505 (Washington) | whole numbers or NULL | NULL for Iowa | Copied (o.*) |
| rate_growth_pct | FLOAT64 | Copied from opportunity_summary | 0.3235 (Washington) | numbers or NULL | NULL for Iowa | Copied (o.*) |
| rate_rank | INT64 | Copied from opportunity_summary | 19 (Washington) | 1 to 50, or NULL | NULL for Iowa | Copied (o.*) |
| growth_rank | INT64 | Copied from opportunity_summary | 27 (Washington) | 1 to 50, or NULL | NULL for Iowa and Arizona (D12) | Copied (o.*) |
| postings_2024 | INT64 | Copied from opportunity_summary | 19578 (California) | whole numbers or NULL | NULL for states without posting data | Copied (o.*) |
| postings_2025 | INT64 | Copied from opportunity_summary | 20258 (California) | whole numbers or NULL | NULL for states without posting data | Copied (o.*) |
| postings_per_1000_students | FLOAT64 | Copied from opportunity_summary | 124.09 (California) | positive numbers or NULL | NULL for states without posting data | Copied (o.*) |
| posting_growth_pct | FLOAT64 | Copied from opportunity_summary | 0.0347 (California, calculated) | numbers or NULL | NULL for states without posting data | Copied (o.*) |
| quadrant | STRING | Median-split group combining growth in need and BCBA hiring | No posting data (Arkansas) | Rising need, quieter hiring; Rising need, busy hiring; Slower need, quieter hiring; Slower need, busy hiring; No posting data; No rate data; Definition change | Screening only. The medians use only states with posting data, leaving out Arizona (D12). 21 jurisdictions have no posting data; Iowa has no rate; Arizona is labeled Definition change (it has a rate and posting data but its 2024-25 count dropped 27.7% after a classification change). | CASE on rate_growth_pct and postings_per_1000_students compared with their medians (APPROX_QUANTILES, middle value, excluding Arizona) |

