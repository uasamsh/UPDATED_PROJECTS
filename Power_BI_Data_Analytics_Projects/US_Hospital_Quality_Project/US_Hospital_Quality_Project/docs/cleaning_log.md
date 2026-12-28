# Data Cleaning Log

Source: 3 official CMS Care Compare files (Hospital General Information, HCAHPS patient survey, Unplanned Hospital Visits). All cleaning is done in `notebooks/Data_Cleaning_and_Analysis.ipynb`. The raw files in `data/` are never changed. Re-running the notebook reproduces `hospital_data_clean.csv` exactly.

## 1. What was loaded
| File | Rows | Columns | Meaning |
|---|---|---|---|
| `raw_Hospital_General_Information.csv` | 5,421 | 38 | one row per hospital |
| `raw_HCAHPS_selected_rows.csv` | 38,312 | 22 | 8 survey measures x 4,789 hospitals (many values are "Not Available") |
| `raw_Unplanned_Visits_selected_rows.csv` | 19,168 | 20 | 4 readmission measures x 4,792 hospitals |

The two `selected_rows` files are the original CMS files with only the needed measure rows kept (the full HCAHPS file is 105 MB). No value was changed.

## 2. Cleaning steps and why
| # | Step | Why |
|---|---|---|
| 1 | Read every column **as text** first | Hospital IDs such as `010001` would lose the leading zero if read as numbers, and the files could not be joined |
| 2 | Turned `Not Available`, `Not Applicable`, `Number of Cases Too Small` and blanks into real missing values | CMS writes missing values as text, which would break averages |
| 3 | Converted numbers from text to numbers | So they can be averaged and compared |
| 4 | Trimmed hospital names; made city names Title Case; kept names otherwise as CMS publishes them | Tidy display, no name changed |
| 5 | Added `state_name` (full name) for all 56 states/territories | Readable charts and map-ready names |
| 6 | Grouped 12 CMS ownership types into 4 (`ownership_group`) | Charts stay readable. Non-profit = 3 voluntary non-profit types, For-profit = Proprietary, Physician-owned = Physician, Government = everything else (Government, Veterans Health Administration, Department of Defense, Tribal) |
| 7 | `birthing_friendly`: `Y` becomes Yes, empty becomes No | CMS marks only the `Y` ones, so empty means "not designated" |
| 8 | Made `star_label` (`1 star` ... `5 star`, `Not rated`) | Clean star chart in Power BI |
| 9 | Reshaped the survey file from "one row per measure" to "one column per measure" (8 measures, 4,789 hospitals) | One row per hospital is needed for the join |
| 10 | Reshaped the readmission file the same way (4 measures, 4,792 hospitals) and mapped the national comparison to Better / No different / Worse; blank = `Not enough data` | Same reason; plain-language labels |
| 11 | Left join of survey and readmission data onto the general-information table | Keeps all 5,421 hospitals; missing data stays empty |
| 12 | Saved whole-number columns without `.0` (`overall_star_rating`, `patient_survey_star`, `completed_surveys`) | Cleaner file and Power BI types |

## 3. Things that were found and handled
- Duplicate checks: no duplicate hospital-and-measure rows in the survey or readmission file (the notebook stops with an error if there were).
- **9 hospitals** appear in the survey file and **26** in the readmission file but not in the general-information file. They are dropped by the left join, because without type, owner or state they cannot be analysed.
- **Missing values are real, not errors, and were not filled:** 47.1% have no overall star rating, 41.3% no survey star, 27.0% no survey percentages, 22.4% no hospital-wide readmission rate, 66.4% no heart-attack, 41.9% no heart-failure and 33.1% no pneumonia readmission rate.
- Hospitals without a rating are **kept** (mostly psychiatric, critical access and specialty hospitals that CMS does not rate).

## 4. Automatic checks (the notebook stops if any fails)
- `facility_id` is unique and always 6 characters.
- Star ratings (overall and survey) are between 1 and 5.
- Every survey percentage is between 0 and 100.
- Hospital-wide readmission rate is between 5 and 30.
- Every hospital has a state name and an ownership group.

## 5. Result
`data/hospital_data_clean.csv`: **5,421 rows x 27 columns**, one row per hospital.
