# Research Questions & Analytical Framework

These questions were defined prior to running calculations to guide the descriptive analysis of the 50-adult weight dataset.

## Primary Business & Statistical Questions

| Question ID | Analytical Question | Target Metrics / Techniques | Sheet Reference |
|---|---|---|---|
| **Q1** | What is the central tendency of the 50 adult weights, and is the dataset skewed by extreme values? | `AVERAGE` (Mean), `MEDIAN`, `SKEW` | `Weights`, `Project Overview` |
| **Q2** | Which exact weight values and 10-unit intervals occur most frequently? | `MODE`, `COUNTIF` (Discrete Frequency), `COUNTIFS` (Binned Histogram) | `Frequency Table`, `Dot Plot`, `Histogram` |
| **Q3** | What proportion of adults weigh `150` or less, and how does cumulative share build across bins? | Relative Frequency (`%`), Cumulative Frequency, `COUNTIF(range, "<=150")` | `Relative Freq`, `RF Histo` |
| **Q4** | How widely spread are adult weights around the average, and do any statistical outliers exist? | `MIN`, `MAX`, Range, `STDEV.S`, `VAR.S`, `PERCENTILE.INC` (Q1/Q3/IQR), Z-Scores | `Weights`, `Pie` |
| **Q5** | How can the 50 adults be grouped into actionable tiers for resource, equipment, or program planning? | Strategic 3-Tier Segmentation (`110-130`, `135-160`, `165-180`) | `Project Overview`, `docs/problem_solving_and_decisions.md` |
