# Power BI Dashboard Guide

The dashboard is a **Power BI Project** (`powerbi/Bank_Churn_Dashboard.pbip`, with the two folders `Bank_Churn_Dashboard.Report` and `Bank_Churn_Dashboard.SemanticModel` next to it): a data model with 16 DAX measures and 2 report pages. The data of `data/churn_predictions.csv` is stored inside the project, so no file path has to be set.

![Page 1](../images/09_dashboard_page1_overview.png)

![Page 2](../images/10_dashboard_page2_risk.png)

*The two images above are drawn directly from the dashboard definition and the same data (not Power BI screenshots). After you open the project in Power BI Desktop, you can replace them with your own screenshots (same file names).*

## Part A: Open the project (about 5 minutes)

1. Install or update **Power BI Desktop** (Windows).
2. Unzip the project, open the folder `powerbi` and keep the three items `Bank_Churn_Dashboard.pbip`, `Bank_Churn_Dashboard.Report` and `Bank_Churn_Dashboard.SemanticModel` together in that folder.
3. In Power BI Desktop open **File > Options and settings > Options > Preview features**. If you see **Power BI Project (.pbip) save option**, **Store semantic model using TMDL format** or **Store reports using enhanced metadata format (PBIR)**, tick them and restart. (If you do not see them, they are already on.)
4. Double-click `Bank_Churn_Dashboard.pbip`. (If it does not open this way: in Power BI Desktop use **File > Open report > Browse this device**, set the file type to *All files* and choose the `.pbip` file.)
5. Click **Home > Refresh** to load the data. The visuals fill with numbers.
6. Check both pages. The numbers must match the previews: 10,000 customers, 2,037 churned, 20.4% churn rate, High risk customers 970, Expected Balance Loss 185,060,005.
7. **File > Save as** and save a copy as `.pbix` if you want a single-file version (then you can delete the `.pbip` and the two folders).
8. Optional: take a screenshot of each page and save them as `images/09_dashboard_page1_overview.png` and `images/10_dashboard_page2_risk.png`.

## If something does not work

| Problem | Fix |
|---|---|
| The project does not open | Update Power BI Desktop to the latest version and enable the preview features from step 3. If it still fails, use Part C to build the pages by hand (about 40 minutes). |
| Visuals show "fix this" or are empty | Click **Home > Refresh**. |
| Risk levels appear as High, Low, Medium | Select the `risk_level` column, then **Column tools > Sort by column > risk_sort**. |

## Part B: The 16 DAX measures (table `churn_predictions`)

```DAX
Total Customers = COUNTROWS(churn_predictions)
Churned Customers = CALCULATE([Total Customers], churn_predictions[churn_label] = "Churned")
Retained Customers = [Total Customers] - [Churned Customers]
Churn Rate % = DIVIDE([Churned Customers], [Total Customers])
Total Balance = SUM(churn_predictions[balance])
Average Balance = AVERAGE(churn_predictions[balance])
Average Age = AVERAGE(churn_predictions[age])
Average Credit Score = AVERAGE(churn_predictions[credit_score])
Avg Churn Probability = AVERAGE(churn_predictions[churn_probability])
High Risk Customers = CALCULATE([Total Customers], churn_predictions[risk_level] = "High")
High Risk % = DIVIDE([High Risk Customers], [Total Customers])
Expected Balance Loss = SUMX(churn_predictions, churn_predictions[balance] * churn_predictions[churn_probability])
Expected Loss % = DIVIDE([Expected Balance Loss], [Total Balance])
High Risk Balance = CALCULATE([Total Balance], churn_predictions[risk_level] = "High")
Actual Churn Rate in High Risk = CALCULATE([Churn Rate %], churn_predictions[risk_level] = "High")
Churners Caught in High and Medium % = DIVIDE(CALCULATE([Churned Customers], churn_predictions[risk_level] IN {"High", "Medium"}), [Churned Customers])
```

The same measures with their expected values are in `dax/DAX_Measures.dax`. Each formula is explained in simple Urdu in `Urdu_Guide.md`, Appendix A.

## Part C: Build the pages by hand (only if the project does not open)

1. **Get data > Text/CSV**, select `data/churn_predictions.csv`, click **Load**.
2. Create the 16 measures from Part B (**Table tools > New measure**).
3. Select `risk_level`, **Column tools > Sort by column > risk_sort**.

**Page 1: Portfolio Overview and EDA**

| Visual | Fields |
|---|---|
| 6 cards | Total Customers, Churned Customers, Churn Rate %, Total Balance, Average Balance, Average Age |
| Clustered bar | Axis: country, Values: Churn Rate % |
| Clustered column | Axis: age_group, Values: Churn Rate % |
| Clustered column | Axis: products_number, Values: Churn Rate % |
| Clustered column | Axis: active_member_label, Values: Churn Rate % |
| Donut | Legend: gender, Values: Churned Customers |
| Clustered column | Axis: churn_label, Values: Average Balance |
| 3 slicers (dropdown) | country, gender, age_group |
| 2 cards | Retained Customers, Average Credit Score |

**Page 2: ML Risk Scoring and Expected Loss**

| Visual | Fields |
|---|---|
| 6 cards | High Risk Customers, High Risk %, Avg Churn Probability, Expected Balance Loss, Expected Loss %, Churners Caught in High and Medium % |
| Donut | Legend: risk_level, Values: Total Customers |
| Clustered column | Axis: risk_level, Values: Churn Rate % |
| Clustered bar | Axis: country, Values: Expected Balance Loss |
| Multi-row card | High Risk Balance, Actual Churn Rate in High Risk |
| 4 slicers (dropdown) | risk_level, country, products_number, active_member_label |
| Table | customer_id, country, age, balance, products_number, active_member_label, churn_probability, risk_level, balance_at_risk. Sort by churn_probability, descending |

## What to say in an interview
"I exported the model predictions to a CSV and loaded them into Power BI. Page 1 explains who churns. Page 2 shows each customer's risk level and the expected balance loss, so the bank knows whom to contact first."
