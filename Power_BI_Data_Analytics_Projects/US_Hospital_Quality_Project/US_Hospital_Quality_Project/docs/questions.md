# Research Questions & Analytical Framework

These questions were defined first and guided the cleaning, the 10 SQL queries, the Python charts and the 2-page Power BI dashboard for the **5,421 US hospitals** in the CMS Care Compare data.

## Business questions

| ID | Question | Metrics / techniques | Where it is answered |
|---|---|---|---|
| **Q1** | How are hospital star ratings distributed? | Count and % of rated hospitals per star (1-5), average star rating | SQL Q1, Q2; chart `01`; dashboard page 1 |
| **Q2** | Which groups score higher or lower: ownership, state, hospital type, emergency services, birthing-friendly? | Average stars and % with 4-5 stars by group; states with 15+ rated hospitals only | SQL Q3, Q4, Q5, Q7, Q8; charts `02`, `04`; dashboard page 1 |
| **Q3** | Do better-rated hospitals have happier patients? | Average "would definitely recommend" %, nurse "always" % by star rating | SQL Q6; chart `03`; dashboard page 2 |
| **Q4** | How do 30-day readmission rates differ, and who is worse than the national rate? | Average hospital-wide readmission rate; share of hospitals "Worse" than national, by ownership | SQL Q9; chart `06`; dashboard pages 1-2 |
| **Q5** | Do hospitals with happier patients have fewer readmissions? | Correlation between "would definitely recommend" % and readmission rate (3,858 hospitals) | chart `05`; dashboard page 2 scatter plot |
| **Q6** | Which large hospitals have the weakest patient recommendation scores? | Lowest "would definitely recommend" % among hospitals with at least 300 completed surveys | SQL Q10; dashboard page 2 table |

## Dashboard KPIs (16 DAX measures in `dax/DAX_Measures.dax`)
Hospitals, Rated Hospitals, Avg Star Rating, % 4-5 Star, % 1-2 Star, Avg Recommend %, Avg Rating 9-10 %, Avg Nurse / Doctor Communication %, Avg Cleanliness %, Avg Quietness %, Avg Survey Response Rate %, Avg Readmission Rate %, % Worse Than National Readmission, % With Emergency Services, Birthing Friendly Hospitals.

## Rules that apply to every question
- Averages use only hospitals that really have the number; missing values are never filled with guesses.
- Averages give every hospital the same weight (not weighted by hospital size).
- A state is ranked only if it has at least 15 rated hospitals.
- Results show association, not cause.
