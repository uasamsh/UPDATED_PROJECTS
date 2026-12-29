# US Hospital Quality and Patient Experience Dashboard
**Power BI | Python (pandas) | SQL | CMS Care Compare data, 2025-26 releases**

![Dashboard page 1: hospital overview](images/Dashboard_Page1_Overview.png)

![Dashboard page 2: patient experience and readmissions](images/Dashboard_Page2_Patient_Experience.png)

*Layout previews of the two dashboard pages, drawn in Python from the dashboard's own layout files and the project data. The working dashboard is in `powerbi/`.*

## Project summary
Hospital leaders and health insurers ask three practical questions: *Which hospitals are rated well? Do patients feel cared for? How often do patients have to come back?*
This project answers them for **5,421 US hospitals** (all states and territories) using the public data that Medicare (CMS) publishes on its Care Compare site. I cleaned three official files, joined them into one hospital-level table, wrote 10 SQL queries, and built a 2-page Power BI dashboard.

## Business questions
1. How are hospital star ratings distributed, and which groups (ownership, state, type) score higher or lower?
2. Do better-rated hospitals have happier patients?
3. How do readmission rates differ, and who is worse than the national rate?

## Key findings
| # | Finding | Number |
|---|---|---|
| 1 | Only about half of the hospitals have an overall star rating | **2,869 of 5,421 (52.9%)**. CMS gives no overall rating to any of the 626 psychiatric hospitals and to 1,162 of 1,375 critical access hospitals |
| 2 | Ratings sit in the middle | 3 stars is the most common (32.7%). **36.7%** of rated hospitals have 4-5 stars, **30.6%** have 1-2 stars. Average **3.08** |
| 3 | For-profit hospitals are rated lower | Average **2.64** stars vs **3.18** (non-profit) and **3.13** (government). Only **22.5%** of rated for-profit hospitals have 4-5 stars, vs **39.7%** for non-profit |
| 4 | Big gap between states (states with 15+ rated hospitals) | Best: Utah **4.09**, Colorado **3.87**. Lowest: New Mexico **2.45**, Mississippi **2.49** |
| 5 | Better rating = happier patients | "Would definitely recommend" rises from **57.9%** (1 star) to **77.4%** (5 stars), +19.5 points |
| 6 | Readmissions | Average hospital-wide 30-day readmission rate **14.98%**. **4.3%** of hospitals are worse than the national rate; for-profit **7.5%**, non-profit **4.1%**, government **3.1%** |
| 7 | Happier patients, slightly fewer readmissions | Weak negative correlation **-0.22** (3,858 hospitals) |

*These are associations, not proof of cause. Hospitals differ in size, patients and services, which this data does not fully capture.*

## Charts (Python)
![Star rating distribution](images/01_star_rating_distribution.png)

![Average rating by ownership](images/02_rating_by_ownership.png)

![Would recommend by star rating](images/03_recommend_by_star.png)

![Best and worst states](images/04_best_and_worst_states.png)

![Recommend vs readmission](images/05_recommend_vs_readmission.png)

![Readmissions by ownership](images/06_readmission_by_ownership.png)

## What I did (step by step)
1. **Collected** 3 official CMS files (Hospital General Information, HCAHPS patient survey, Unplanned Hospital Visits).
2. **Cleaned** them in Python: kept IDs as text (leading zeros), turned "Not Available" into real missing values, converted text to numbers, grouped 12 ownership types into 4, and reshaped the survey and readmission files from "one row per measure" to "one column per measure".
3. **Joined** everything into one table with one row per hospital (`data/hospital_data_clean.csv`, 5,421 rows, 27 columns) and ran automatic checks (unique IDs, ratings 1-5, percentages 0-100).
4. **Analysed with SQL**: 10 queries in `sql/SQL_Queries.sql`, run inside the notebook.
5. **Built the Power BI dashboard** with 16 DAX measures (`dax/DAX_Measures.dax`), 3 slicers (state, hospital type, ownership) on each page and 2 pages.
6. **Documented** the work: this README, `Urdu_Guide.md` (full explanation in simple Urdu, 16 DAX formulas and interview questions) and the notebook.

## Dashboard
* **Page 1, Hospital Overview:** 5 KPI cards, hospitals by star rating, average rating by ownership and by state, hospitals by type, readmission performance vs national.
* **Page 2, Patient Experience:** recommend %, nurse, doctor and cleanliness scores, recommend % by star rating, readmission rate by ownership, a scatter plot (each dot is a hospital) and a ranked hospital table.

**How to open:** unzip the project, open the folder `powerbi`, double-click `US_Hospital_Quality.pbip` (needs free Power BI Desktop on Windows), then click **Home > Refresh**. The data is stored inside the file, so no path needs to be set. If Power BI asks, enable the preview features *Power BI Project (.pbip)*, *TMDL* and *PBIR* (File > Options > Preview features) and open it again. With no slicer selected you should see: Hospitals 5,421, Average star rating 3.08, 4-5 star hospitals 36.7%, Would definitely recommend 70.6%, Readmission rate 14.98%. All expected values are in `dax/DAX_Measures.dax`.

**Two things to read the charts correctly**
* The *average star rating by state* chart shows every state and territory, so states with very few hospitals can swing a lot. The ranking in this README (and in SQL Q4/Q5) uses only states with 15+ rated hospitals.
* The hospital table is sorted by "would definitely recommend" %. Small hospitals can reach 100% with only a few surveys, so check the `completed_surveys` column (SQL Q10 uses at least 300 surveys).

## Project structure
```
US_Hospital_Quality_Project/
├── README.md
├── Urdu_Guide.md                         full explanation in simple Urdu, 16 DAX formulas, interview Q&A
├── LICENSE
├── requirements.txt
├── .gitignore
├── data/
│   ├── raw_Hospital_General_Information.csv   original CMS file, unchanged
│   ├── raw_HCAHPS_selected_rows.csv           original CMS file, 8 measures kept (full file is 105 MB)
│   ├── raw_Unplanned_Visits_selected_rows.csv original CMS file, 4 readmission measures kept
│   └── hospital_data_clean.csv                final clean table (5,421 rows, 27 columns)
├── docs/                                  questions, insights, cleaning log, data dictionary, decisions
├── notebooks/
│   └── Data_Cleaning_and_Analysis.ipynb       cleaning, checks, SQL and charts (already run)
├── sql/
│   └── SQL_Queries.sql                        10 SQL queries
├── dax/
│   └── DAX_Measures.dax                       16 DAX measures with expected values
├── images/                                    dashboard previews and 6 Python charts
└── powerbi/
    ├── US_Hospital_Quality.pbip               open this file in Power BI Desktop
    ├── US_Hospital_Quality.Report/            report pages and visuals (generated by Power BI)
    └── US_Hospital_Quality.SemanticModel/     data model and measures (generated by Power BI)
```
The two folders inside `powerbi/` are the standard Power BI Project format. They must stay next to the `.pbip` file; you never need to open them.

## Which program opens which file
| File type | Opens with |
|---|---|
| `.pbip` | Power BI Desktop (free, Windows) |
| `.ipynb` | VS Code (with the Jupyter extension) or Jupyter Notebook |
| `.sql` | VS Code, DB Browser for SQLite, or any SQL editor |
| `.dax` | VS Code or Notepad; copy one measure at a time into Power BI (Home > New measure) |
| `.csv` | Excel or VS Code |
| `.md` | VS Code or any text editor (GitHub shows it formatted) |
| `.png` | any image viewer |
| `.tmdl`, `.pbism`, `.pbir`, `.json` inside `powerbi/` | created by Power BI, not meant to be edited by hand |

## Data sources (CMS Provider Data Catalog, US Government open data)
| Dataset | Used for | Period |
|---|---|---|
| [Hospital General Information](https://data.cms.gov/provider-data/dataset/xubh-q36u) | hospital, type, owner, emergency services, overall star rating | release used in this project (2025-26 era) |
| [Patient survey (HCAHPS) - Hospital](https://data.cms.gov/provider-data/dataset/dgck-syfz) | patient experience scores | Apr 2024 - Mar 2025 |
| [Unplanned Hospital Visits - Hospital](https://data.cms.gov/provider-data/dataset/632h-zaca) | readmission rates | hospital-wide: Jul 2023 - Jun 2024; heart failure, pneumonia, heart attack: Jul 2021 - Jun 2024 |

*Data provenance:* the CMS download site was not reachable when the project was built, so public copies of these official CMS CSV files were used. The dataset IDs and titles above match the CMS Provider Data Catalog entries. Row counts can differ slightly between CMS releases. To verify, open the same datasets on the CMS links above and compare a few hospitals (for example Facility ID 010001, Southeast Health Medical Center: 4 stars, 77% would definitely recommend, 15.1% readmission rate).

## Limitations
* The three files cover different time periods, so this is a snapshot, not a time trend.
* Survey scores come from patients who answered (typical response rate about 22.5%).
* Many hospitals have no rating or too few patients for a score; they are **kept** but left empty, never filled with guesses.
* Averages give every hospital the same weight (they are not weighted by hospital size or number of surveys).
* Findings show association, not cause.

## Tools
Python 3 (pandas, matplotlib, sqlite3), SQL (SQLite syntax), Power BI Desktop (DAX), Jupyter Notebook.

## Run it yourself
```
python -m pip install -r requirements.txt
```
Open `notebooks/Data_Cleaning_and_Analysis.ipynb` in VS Code or Jupyter and press **Run All**. The notebook finds the `data/`, `sql/` and `images/` folders by itself and rewrites `data/hospital_data_clean.csv` and the charts in `images/`.

## License
All rights reserved, see [LICENSE](LICENSE). Data: Centers for Medicare & Medicaid Services (CMS).

*Author: Uzma Ejaz.*
