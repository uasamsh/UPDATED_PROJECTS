# Key Analytical Insights & Findings

All numbers below were recomputed from `data/hospital_data_clean.csv` (5,421 hospitals, 27 columns) and match the SQL queries, the README and the DAX "expected" values.

## 1. Coverage: only about half of the hospitals have a star rating
- **2,869 of 5,421 hospitals (52.9%)** have an overall star rating; **2,552 are "Not rated"**.
- CMS gives no overall rating to any of the **626 psychiatric hospitals** and to **1,162 of the 1,375 critical access hospitals**.
- Only **3,959 hospitals (73.0%)** have patient-survey percentages (27.0% empty), **3,182** have a survey star rating, and **4,209 (77.6%)** have a hospital-wide readmission rate (22.4% empty).

## 2. Ratings sit in the middle
| Stars | Hospitals | % of rated |
|---|---|---|
| 1 | 229 | 8.0% |
| 2 | 649 | 22.6% |
| 3 | 937 | 32.7% |
| 4 | 765 | 26.7% |
| 5 | 289 | 10.1% |

Average rating **3.08**. **36.7%** of rated hospitals have 4-5 stars and **30.6%** have 1-2 stars.

## 3. For-profit hospitals are rated lower
| Ownership | Rated hospitals | Avg stars | % with 4-5 stars |
|---|---|---|---|
| Physician-owned | 18 | 3.22 | 44.4% |
| Non-profit | 1,892 | 3.18 | 39.7% |
| Government | 487 | 3.13 | 38.8% |
| For-profit | 472 | **2.64** | **22.5%** |

Physician-owned has only 18 rated hospitals, so treat that row with care.

## 4. Big differences between states (15+ rated hospitals)
- **Highest:** Utah 4.09, Colorado 3.87, Minnesota 3.80, Wisconsin 3.77, Montana 3.63.
- **Lowest:** New Mexico 2.45, Mississippi 2.49, New York 2.53, Alabama 2.57, Arkansas 2.63 and West Virginia 2.63 (tie).

## 5. Better rating = happier patients
| Stars | Would definitely recommend | Nurses "always" communicated well |
|---|---|---|
| 1 | 57.9% | 73.0% |
| 2 | 63.3% | 76.0% |
| 3 | 68.2% | 78.1% |
| 4 | 72.2% | 79.4% |
| 5 | 77.4% | 81.8% |

The recommend % rises by **19.5 points** from 1 star to 5 stars, and the rise is steady at every step.

## 6. Patient-experience averages (all hospitals with survey data)
Would definitely recommend **70.6%**, rated 9-10 **71.9%**, nurses always communicated well **79.8%**, doctors **79.7%**, room clean **73.6%**, quiet at night **60.4%** (the weakest area), average survey response rate **22.5%**.

## 7. Readmissions
- Average hospital-wide 30-day readmission rate: **14.98%** (lower is better).
- Among 4,209 hospitals with a comparison to the national rate: 3,867 no different, 159 better, **183 worse (4.3%)**. A further 1,212 hospitals have "Not enough data".
- Share worse than national: for-profit **7.5%**, non-profit **4.1%**, government **3.1%**, physician-owned 0.0% (62 hospitals).

## 8. Happier patients, slightly fewer readmissions
Correlation between "would definitely recommend" % and readmission rate is **-0.22** (3,858 hospitals): a weak negative link. Many other things also affect readmissions.

## 9. Smaller findings
- Hospitals with emergency services average 3.08 stars (2,729 rated) vs 3.19 without (140 rated).
- Acute care hospitals that are birthing-friendly average 3.05 stars (1,937) vs 2.95 (606) for the others.
- **83.1%** of hospitals offer emergency services; **2,264** are birthing-friendly.
- The 10 lowest-recommend hospitals with 300+ surveys score 34-43% (for example Oroville Hospital, CA and Hemet Global Medical Center, CA, both 34%). One of them, Southern California Hospital at Hollywood, still has 4 stars, so the overall rating and patient opinion do not always agree.

## Reading the numbers correctly
These are associations, not proof of cause. Hospitals differ in size, patients and services. The three source files cover different time periods, so this is a snapshot, not a trend.
