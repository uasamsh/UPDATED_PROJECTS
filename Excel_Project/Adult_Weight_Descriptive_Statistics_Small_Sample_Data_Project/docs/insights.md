# Key Analytical Insights & Distribution Findings

## 1. Central Tendency & Symmetry
- **Mean vs. Median Alignment:** The sample Mean is **145.8** (`7,290 / 50`) and the Median is **145.0** (average of the 25th and 26th sorted observations, both equal to `145`). A difference of only `0.8` units (`0.55%`) and a Pearson skewness of **-0.20** confirm that the distribution is **nearly symmetric**.
- **Bimodal Discrete Peaks:** At the individual value level (`Frequency Table` and `Dot Plot`), the dataset is **bimodal**, with **150** and **170** tied as the most frequent weights (**6 adults / 12.0% each**), followed closely by **145** and **140** (**5 adults / 10.0% each**).

## 2. Binned Distribution & Cumulative Thresholds
- **Dominant Peak Bin (`150` / `141–150`):** When grouped into 8 equal-width intervals of 10 (`110` to `180`), the **`150` bin (`141–150`)** is the single largest group with **11 adults (`22.0%`)**, combining six `150`s and five `145`s.
- **Secondary Clusters (`140` & `170` bins):** Both the **`140` bin (`131–140`)** and **`170` bin (`161–170`)** hold **9 adults (`18.0%`)** each.
- **The `<= 150` Cutoff:** Exactly **32 of 50 adults (`64.0%`)** weigh `150` or less, while the remaining **18 adults (`36.0%`)** weigh between `155` and `180`.
- **Rare Tails:** The lowest bin (`110`, containing three `110`s) and highest bin (`180`, containing two `175`s and one `180`) each represent only **3 adults (`6.0%`)**.

## 3. Spread, Variability & Outlier Check
- **Dispersion:** Weights span a total range of **70** (`110` to `180`), with a sample standard deviation ($s$) of **19.31** and an Interquartile Range (**IQR**) of **25.0** (`Q1 = 135.0` to `Q3 = 160.0`).
- **No Extreme Outliers:** Individual Z-scores range from **-1.85** (at weight `110`) to **+1.77** (at weight `180`). Because all observations fall within `±2` standard deviations of the mean, there are **zero statistical outliers**.

## 4. Complete Binned Frequency Summary

| Bin Upper | Interval | Frequency | Relative Freq (%) | Cumulative Freq | Cumulative (%) |
|---|---|---|---|---|---|
| 110 | 101 – 110 | 3 | 6.0% | 3 | 6.0% |
| 120 | 111 – 120 | 4 | 8.0% | 7 | 14.0% |
| 130 | 121 – 130 | 5 | 10.0% | 12 | 24.0% |
| 140 | 131 – 140 | 9 | 18.0% | 21 | 42.0% |
| **150** | **141 – 150** | **11** | **22.0%** | **32** | **64.0%** |
| 160 | 151 – 160 | 6 | 12.0% | 38 | 76.0% |
| 170 | 161 – 170 | 9 | 18.0% | 47 | 94.0% |
| 180 | 171 – 180 | 3 | 6.0% | 50 | 100.0% |
| **Total** | **All Bins** | **50** | **100.0%** | **—** | **—** |
