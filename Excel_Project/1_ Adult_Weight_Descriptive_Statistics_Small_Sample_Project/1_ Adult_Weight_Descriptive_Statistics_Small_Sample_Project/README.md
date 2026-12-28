# Adult Weight Analysis: Descriptive Statistics & Data Distribution (Excel)

A complete end-to-end Data Analytics portfolio project analyzing the weight distribution of **50 adults** using Excel descriptive statistics, frequency distributions, dynamic formulas, and executive visualizations.

---

## 1. Problem Statement & Business Context

Organizations designing wellness programs, ergonomic/capacity equipment, or health screening baselines need an accurate statistical profile of their adult population rather than relying on assumptions. This project analyzes the weight records of **50 adults** (`110` to `180`) to determine central tendency, measure spread and symmetry, identify dominant weight clusters, and evaluate a key operational threshold (`<= 150`).

---

## 2. Key Questions

1. **Central Tendency:** What are the Mean, Median, and Mode weights of the 50 adults, and is the distribution symmetric or skewed?
2. **Concentration & Peak Segments:** Which distinct weight values and 10-unit weight bins hold the highest concentration of adults?
3. **Threshold & Dispersion:** What percentage of adults weigh `150` or less, and how widely dispersed are weights around the average?
4. **Decision-Making:** How should resources, sizing tiers, or screening programs be allocated based on this distribution?

---

## 3. Key Insights & Summary Metrics

| Statistical Measure | Result | Analytical Interpretation |
|---|---|---|
| **Sample Size ($n$)** | **50 adults** | Complete dataset with 0 missing values and 0 duplicate IDs |
| **Range (Min – Max)** | **70** (`110` to `180`) | Extreme values (`110` and `180`) occur in only 3 adults each (`6%`) |
| **Mean (Average)** | **145.8** | Total sum = `7,290` across 50 adults |
| **Median (50th Percentile)** | **145.0** | Average of 25th (`145`) and 26th (`145`) ordered observations |
| **Mode** | **Bimodal: 150 & 170** | Tied at **6 adults (`12.0%`)** each |
| **Peak Bin (Width = 10)** | **150 (`141–150`)** | **11 adults (`22.0%`)** fall into this single bin |
| **Threshold ($\le 150$)** | **64.0% (32 of 50)** | Nearly two-thirds weigh `150` or less; `36.0%` (`18`) weigh `> 150` |
| **Sample Std. Deviation ($s$)** | **19.31** | Population SD ($\sigma$) = `19.11`; Sample Variance ($s^2$) = `372.82` |
| **Quartiles & IQR** | **Q1 = 135.0, Q3 = 160.0** | Middle 50% of adults fall within an **IQR of 25.0** (`135` to `160`) |
| **Skewness** | **-0.20** | Near zero — distribution is nearly symmetric (`Mean 145.8` vs `Median 145.0`) |

Detailed findings, decision recommendations, and limitations are documented in [docs/insights.md](docs/insights.md) and [docs/problem_solving_and_decisions.md](docs/problem_solving_and_decisions.md).

---

## 4. Visual Analysis

### Descriptive Statistics & Spread (`Mean = 145.8`, `Median = 145.0`, `IQR = 25.0`)
![Descriptive Summary](images/01_descriptive_summary.png)

### Dot Plot Distribution (Bimodal Peaks at `150` and `170`)
![Dot Plot](images/02_dot_plot.png)

### Relative Frequency & Cumulative Percentage (`64% <= 150`)
![Relative and Cumulative Histogram](images/03_relative_cum_histogram.png)

### Strategic Weight Segmentation
![Weight Segments](images/04_weight_segments.png)

---

## 5. Project Structure

```text
Adult-Weight-Descriptive-Statistics/
├── README.md                                        Project overview, KPIs, and visual summary
├── Adult_Weight_Descriptive_Statistics_Project.xlsx Complete 8-sheet dynamic Excel workbook
├── data/
│   ├── raw/adult_weights_raw.csv                    Original 50-row dataset (untouched)
│   └── processed/adult_weights_cleaned.csv          Cleaned dataset with bins, Z-scores & segments
├── docs/
│   ├── questions.md                                 Pre-analysis research questions & KPI definitions
│   ├── data_dictionary.md                           Column definitions & Excel formula reference
│   ├── cleaning_log.md                              Data quality audit & validation checks
│   ├── insights.md                                  Statistical findings & distribution analysis
│   └── problem_solving_and_decisions.md             Problem-solving framework & business recommendations
└── images/
    ├── 01_descriptive_summary.png                   Histogram + Boxplot with Mean/Median/IQR
    ├── 02_dot_plot.png                              Stacked Dot Plot showing bimodal peaks
    ├── 03_relative_cum_histogram.png                Relative frequency (%) + cumulative ogive line
    └── 04_weight_segments.png                       Bin breakdown & 3-tier strategic segmentation
```

---

## 6. Excel Workbook Architecture (`Adult_Weight_Descriptive_Statistics_Project.xlsx`)

| Sheet # | Worksheet Name | Purpose & Formulas Used |
|---|---|---|
| 1 | **Project Overview** | Executive dashboard with problem statement, live KPI cards, research Q&A, and sheet guide |
| 2 | **Weights** | Raw dataset (`n = 50`), Z-scores, and 18 live descriptive statistics formulas (`AVERAGE`, `MEDIAN`, `MODE`, `STDEV`, `PERCENTILE`, `SKEW`, `COUNTIF`) |
| 3 | **Frequency Table** | Discrete frequency, relative %, and cumulative % for all 15 unique weights (`COUNTIF`, `SUM`) + column chart |
| 4 | **Dot Plot** | Running stack index (`=COUNTIF($B$5:$B5, B5)`) + stacked scatter dot plot |
| 5 | **Histogram** | 8 equal-width bins (`110` to `180`, width = 10) using `COUNTIFS` + frequency histogram |
| 6 | **Relative Freq** | Proportional share (%) per bin (`=C5/$C$13`) + relative frequency bar chart |
| 7 | **RF Histo** | Combined relative frequency column + cumulative percentage line chart |
| 8 | **Pie** | Proportional breakdown across weight bins + labeled pie chart |

---

## 7. Tools & Methodology

- **Microsoft Excel:** Dynamic formulas (`SUM`, `COUNT`, `AVERAGE`, `MEDIAN`, `MODE`, `STDEV`, `STDEVP`, `VAR`, `PERCENTILE`, `SKEW`, `COUNTIF`, `COUNTIFS`), structured tables, and native Excel charts.
- **Python (Audit & Charts):** `pandas`, `numpy`, and `matplotlib` used to independently verify every Excel formula and export high-resolution portfolio visuals.

---

## Author

**Uzma Ejaz** — [GitHub](https://github.com/uasamsh)
