# Data Dictionary & Formula Reference

## 1. Raw Dataset (`data/raw/adult_weights_raw.csv` & `Weights` Sheet)

| Column Name | Data Type | Unit / Format | Description |
|---|---|---|---|
| `Adult` | Integer | ID (`1` to `50`) | Unique sequential identifier for each adult subject in the sample |
| `Weights` | Integer | Numeric (`110` to `180`) | Recorded body weight of each adult (ordered descending from `180` to `110`) |

## 2. Processed Dataset (`data/processed/adult_weights_cleaned.csv`)

| Column Name | Data Type | Formula / Logic | Description |
|---|---|---|---|
| `Adult` | Integer | Source | Unique adult identifier (`1` to `50`) |
| `Weights` | Integer | Source | Recorded adult weight |
| `Weight_Bin` | Integer | Upper bin bound (`110`–`180`) | Assigns each adult to a 10-unit interval (`101-110`, `111-120`, ..., `171-180`) |
| `Weight_Segment` | String | Conditional tiering | Groups adults into `Lower Tier (110-130)`, `Core Middle (135-160)`, or `Upper Tier (165-180)` |
| `Deviation_From_Mean` | Float | `Weights - 145.8` | Distance of each individual weight from the sample mean (`145.8`) |
| `Z_Score` | Float | `(Weights - 145.8) / 19.3085` | Standardized distance in sample standard deviations from the mean |
| `At_Or_Below_150` | String | `Weights <= 150` (`Yes`/`No`) | Binary flag for the key `<= 150` cumulative threshold (`64.0%` Yes) |

## 3. Excel Descriptive Statistics Formula Reference (`Weights` Sheet)

| Measure | Excel Formula | Exact Result |
|---|---|---|
| Sample Size ($n$) | `=COUNT(B5:B54)` | `50` |
| Total Sum | `=SUM(B5:B54)` | `7,290` |
| Mean | `=AVERAGE(B5:B54)` | `145.8` |
| Median | `=MEDIAN(B5:B54)` | `145.0` |
| Primary Mode | `=MODE(B5:B54)` | `170` (tied with `150` at 6 adults each) |
| Minimum | `=MIN(B5:B54)` | `110` |
| Maximum | `=MAX(B5:B54)` | `180` |
| Sample Standard Deviation ($s$) | `=STDEV(B5:B54)` | `19.31` (`19.3085`) |
| Population Standard Deviation ($\sigma$) | `=STDEVP(B5:B54)` | `19.11` (`19.1144`) |
| Sample Variance ($s^2$) | `=VAR(B5:B54)` | `372.82` (`372.8163`) |
| First Quartile (Q1) | `=PERCENTILE(B5:B54, 0.25)` | `135.0` |
| Third Quartile (Q3) | `=PERCENTILE(B5:B54, 0.75)` | `160.0` |
| Interquartile Range (IQR) | `=F18-F17` | `25.0` |
| Skewness | `=SKEW(B5:B54)` | `-0.20` (`-0.1975`) |
| % Weighing $\le 150$ | `=COUNTIF(B5:B54, "<=150")/F5` | `64.0%` (`32 / 50`) |
