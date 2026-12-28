# Data Dictionary

## 1. Raw files (`data/raw_*.csv`)
| File | Rows | Columns | Content |
|---|---|---|---|
| `raw_Hospital_General_Information.csv` | 5,421 | 38 | CMS Hospital General Information: name, address, type, ownership, emergency services, overall star rating |
| `raw_HCAHPS_selected_rows.csv` | 38,312 | 22 | CMS HCAHPS patient survey, 8 measures kept (Apr 2024 - Mar 2025) |
| `raw_Unplanned_Visits_selected_rows.csv` | 19,168 | 20 | CMS Unplanned Hospital Visits, 4 readmission measures kept |

## 2. Clean table (`data/hospital_data_clean.csv`, table `hospitals` in SQL and Power BI)
5,421 rows (one per hospital), 27 columns. "Missing" = shown as an empty cell.

| Column | Type | Description | Missing |
|---|---|---|---|
| `facility_id` | text | CMS hospital ID, 6 characters (leading zeros kept, for example `010001`). Unique | 0% |
| `hospital_name` | text | Hospital name as published by CMS (trimmed) | 0% |
| `city` | text | City (Title Case) | 0% |
| `state` | text | 2-letter state or territory code (56 values) | 0% |
| `state_name` | text | Full state or territory name | 0% |
| `hospital_type` | text | 8 types, for example Acute Care Hospitals, Critical Access Hospitals, Psychiatric, Childrens | 0% |
| `ownership` | text | Original CMS ownership (12 values) | 0% |
| `ownership_group` | text | Grouped ownership: Non-profit, For-profit, Government, Physician-owned | 0% |
| `emergency_services` | text | Yes / No | 0% |
| `birthing_friendly` | text | Yes / No (No = not designated) | 0% |
| `overall_star_rating` | whole number | CMS overall rating, 1 (lowest) to 5 (highest) | 47.1% |
| `star_label` | text | `1 star` ... `5 star` or `Not rated` | 0% |
| `patient_survey_star` | whole number | HCAHPS summary star rating, 1-5 | 41.3% |
| `recommend_definitely_pct` | number | % of patients who would **definitely** recommend the hospital | 27.0% |
| `rating_9_10_pct` | number | % who rated the hospital 9 or 10 out of 10 | 27.0% |
| `nurse_always_pct` | number | % saying nurses **always** communicated well | 27.0% |
| `doctor_always_pct` | number | % saying doctors **always** communicated well | 27.0% |
| `clean_always_pct` | number | % saying room and bathroom were **always** clean | 27.0% |
| `quiet_always_pct` | number | % saying the area around the room was **always** quiet at night | 27.0% |
| `discharge_info_yes_pct` | number | % saying staff gave information for recovery at home | 27.0% |
| `completed_surveys` | whole number | Number of completed surveys (25 to 12,115) | 27.0% |
| `response_rate_pct` | number | Survey response rate % (3 to 71) | 27.0% |
| `readmission_rate_pct` | number | Hospital-wide 30-day readmission rate %, all patients (lower is better) | 22.4% |
| `readm_heart_failure_pct` | number | 30-day readmission rate after heart failure | 41.9% |
| `readm_pneumonia_pct` | number | 30-day readmission rate after pneumonia | 33.1% |
| `readm_heart_attack_pct` | number | 30-day readmission rate after heart attack | 66.4% |
| `readmission_vs_national` | text | Hospital-wide rate compared with the national rate: Better, No different, Worse or Not enough data | 0% (see value) |

## 3. Original CMS codes behind the survey and readmission columns
| Clean column | CMS measure ID |
|---|---|
| `patient_survey_star` | H_STAR_RATING |
| `recommend_definitely_pct` | H_RECMND_DY |
| `rating_9_10_pct` | H_HSP_RATING_9_10 |
| `nurse_always_pct` | H_COMP_1_A_P |
| `doctor_always_pct` | H_COMP_2_A_P |
| `clean_always_pct` | H_CLEAN_HSP_A_P |
| `quiet_always_pct` | H_QUIET_HSP_A_P |
| `discharge_info_yes_pct` | H_COMP_6_Y_P |
| `readmission_rate_pct` | Hybrid_HWR |
| `readm_heart_failure_pct` | READM_30_HF |
| `readm_pneumonia_pct` | READM_30_PN |
| `readm_heart_attack_pct` | READM_30_AMI |

## 4. Time periods
Survey: Apr 2024 - Mar 2025. Hospital-wide readmission: Jul 2023 - Jun 2024. Heart failure, pneumonia and heart attack readmission: Jul 2021 - Jun 2024. Star ratings: the 2025-26 release.

## 5. Other project files
| File | Content |
|---|---|
| `sql/SQL_Queries.sql` | 10 queries on table `hospitals` |
| `dax/DAX_Measures.dax` | 16 Power BI measures with expected values (table `hospitals`) |
| `powerbi/US_Hospital_Quality.pbip` | Power BI project with 2 pages |
