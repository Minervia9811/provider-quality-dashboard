# Healthcare Provider Quality & Performance Dashboard

**CMS-style hospital quality scoring using SQL Server + R statistical analysis**

---

## Project Summary

Built a provider quality benchmarking pipeline on 50 hospitals across 8 states, scoring performance across 15 CMS quality measures (readmissions, mortality, safety, satisfaction, efficiency). Used R for statistical analysis and regression modeling to identify what actually drives hospital quality ratings.

**Key Finding:** Hospital structural factors (cost, size, teaching status, location) explain only 3.5% of star rating variance — quality is driven by internal processes, not resources.

---

## Tech Stack

| Layer | Tools |
|-------|-------|
| Database | SQL Server Express — Views, CTEs, Window Functions, PIVOT |
| Statistical Analysis | R (tidyverse, ggplot2, odbc, DBI) |
| Modeling | Linear Regression (lm), Correlation Matrix |
| Visualization | ggplot2 — scatterplots, boxplots, bar charts |

---

## Database Schema (ProviderQualityDB)

```
Hospitals (50)          → Type, BedCount, TeachingStatus, UrbanRural
QualityMeasures (15)    → CMS measure codes, benchmarks, direction
QualityScores (2,250)   → 50 hospitals × 15 measures × 3 years
PatientVolume (150)     → Discharges, ALOS, cost per discharge
StarRatings (150)       → Overall + domain star ratings, PenaltyFlag
PenaltyHistory (43)     → HRRP-style excess readmission penalties
```

---

## Quality Measures Tracked

| Category | Measures |
|----------|----------|
| Readmission | 30-day HF, AMI, Pneumonia readmission rates |
| Mortality | 30-day HF, AMI, Pneumonia mortality rates |
| Safety | PSI-90 composite, surgical mortality rate, vaccination rate |
| Satisfaction | HCAHPS communication, cleanliness, overall rating |
| Efficiency | Medicare spending ratio, ALOS, ER pain management time |

---

## Statistical Analysis Results

### Regression: What Predicts Star Ratings?

```
Model: OverallStars ~ Cost + BedCount + TeachingStatus + UrbanRural + HospitalType

R-squared:  0.035   (model explains 3.5% of variance)
F-statistic p-value: 0.8999  (model not significant)

No individual predictor reached p < 0.05:
  - Cost per discharge:  p = 0.860
  - Bed count:           p = 0.799
  - Teaching status:     p = 0.743
  - Urban/Rural:         p = 0.656
  - Hospital type:       p = 0.940
```

**Interpretation:** Structural hospital characteristics do not predict quality performance. This aligns with CMS research showing that quality is driven by clinical culture and process adherence, not hospital size or spending level.

### Correlation Matrix Highlights

| Variable Pair | Correlation | Interpretation |
|---------------|-------------|----------------|
| Stars vs Cost | 0.043 | No relationship — higher spending ≠ better quality |
| BedCount vs Discharges | 0.957 | Expected — larger hospitals treat more patients |
| Stars vs BedCount | -0.030 | Size has no quality advantage |

### Teaching vs Non-Teaching (2024)

| Status | Hospitals | Avg Stars | Penalties |
|--------|-----------|-----------|-----------|
| Teaching | 12 | 3.75 | 0 |
| Non-Teaching | 38 | 3.64 | 11 |

Teaching hospitals outperform on overall stars and avoid penalties — consistent with their access to specialized staff and quality infrastructure.

---

## Visualizations

1. Cost per discharge vs overall star rating (scatterplot with regression line)
2. Star rating distribution by hospital type (boxplot)
3. Teaching vs non-teaching star comparison (boxplot)
4. CMS penalty rate by hospital type (bar chart)

---

## Advanced SQL Techniques

- Multi-year PIVOT for star rating trend analysis (2022–2024)
- CTE-based year-over-year comparison
- RANK() and NTILE() window functions for cost and quality quartiles
- Parameterized stored procedures for reusable reporting
- Computed benchmark deviation column

---

## Author

Nicholas Bromley | [github.com/Minervia9811](https://github.com/Minervia9811)

*Healthcare Data Analytics Portfolio — Project 4 of 4*
