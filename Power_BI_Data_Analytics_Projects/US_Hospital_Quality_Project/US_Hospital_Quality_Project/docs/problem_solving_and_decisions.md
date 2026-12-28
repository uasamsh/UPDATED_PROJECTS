# Problem-Solving Framework & Decisions

## 1. Approach
1. **Define the problem.** Hospital leaders and insurers want to know which hospitals are rated well, whether patients feel cared for, and how often patients come back. The answers sit in three separate CMS files.
2. **Audit and structure the data.** Loaded the three files as text, converted CMS's missing-value words into real missing values, reshaped two files to one row per hospital and joined them (5,421 hospitals, 27 columns). Ran automatic checks.
3. **Choose simple metrics.** Averages, percentages by group and one correlation, all based only on hospitals that really have the number.
4. **Analyse in SQL and Python, present in Power BI.** 10 SQL queries, 6 charts and a 2-page dashboard that tell the same story.
5. **Turn results into takeaways** (section 3).

## 2. Key decisions and why
| Decision | Reason |
|---|---|
| Read all columns as text first | Keeps hospital IDs like `010001` intact for the join |
| Use the general-information table as the base (left join) | It lists every hospital; survey and readmission data are added where available |
| Keep unrated hospitals, do not fill gaps | Filling would invent numbers. Every average uses only real values |
| Group 12 ownership types into 4 | Readable charts; the original `ownership` column is also kept |
| Rank states only if they have 15+ rated hospitals | A state with 2-3 hospitals can swing wildly |
| Query 10 requires 300+ completed surveys | Small hospitals can reach 100% from a few surveys |
| Treat readmission "Worse than national" as a share of hospitals that have a comparison | Hospitals with "Not enough data" cannot be classified |
| Store the data inside the Power BI project | The dashboard opens without setting a file path |
| Cross-check every headline number | README, SQL results, charts and DAX expected values were recomputed from the clean table and agree |

## 3. Recommendations that follow from the findings
- **Hospital leaders at for-profit hospitals:** average rating is 2.64 vs about 3.1-3.2 elsewhere and 7.5% are worse than the national readmission rate, so patient experience and readmission reduction are the clear priorities.
- **Insurers and patients choosing a hospital:** use the star rating together with the patient "would recommend" score; check how many surveys stand behind it.
- **All hospitals:** quietness at night is the weakest survey area (60.4% "always"), a low-cost area to improve.
- **Care programs:** look at states at the bottom of the ranking (New Mexico, Mississippi, New York, Alabama) for deeper study.

## 4. Limitations and next steps
- The three files cover different time periods: this is a snapshot, not a trend.
- About half of the hospitals have no overall star rating; psychiatric and most critical access hospitals are not rated by CMS.
- Survey results come from patients who answered (about 22.5% response rate).
- Averages treat every hospital equally, not weighted by size or surveys.
- Findings show association, not cause. Case mix, size and services are not in this data.
- The CMS download site was not reachable when the project was built, so public copies of the official CMS files were used; compare a few hospitals with the CMS site to verify (for example Facility ID 010001: 4 stars, 77% would definitely recommend, 15.1% readmission rate).
- Next steps: add several years of releases for a trend, add hospital size, and weight averages by number of surveys.
