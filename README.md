# Healthcare Business Intelligence & Hospital Operations Analytics

## 📊 Project Overview

An end-to-end healthcare analytics project using MySQL, SQL,
DAX, Power BI, and Python to analyze hospital admissions, patient
demographics, medical conditions, billing, insurance providers,
length of stay, and hospital performance, alongside predictive Machine Learning models.

The project uses MySQL for data preparation and SQL analysis, Power BI for interactive visualization and business intelligence, and Python (`scikit-learn`) for developing predictive models. The dashboard provides hospital management with insights into patient volume, revenue, admission patterns, operational efficiency, and insurance performance.

## 💼 Business Problem

Healthcare organizations generate large amounts of patient and hospital data, but raw data alone does not provide actionable information for decision-making.

This project aims to answer:
- Which hospitals have the highest admission volumes?
- Which hospitals generate the most revenue?
- Which medical conditions are most common?
- What is the average patient length of stay?
- How do admissions change over time?
- Which insurance providers generate the most revenue?
- What are the major admission types?
- What patient demographic patterns can be identified?
- Can we predict Patient Length of Stay and Billing Amount?
- Where can hospital operations be improved?

## 🎯 Business Objectives

- Analyze hospital admission patterns.
- Measure patient volume and hospital utilization.
- Analyze hospital revenue and billing.
- Evaluate average length of stay.
- Understand medical-condition distribution.
- Analyze insurance-provider revenue.
- Identify admission trends over time.
- Build an interactive Power BI dashboard.
- Develop Machine Learning predictive models for hospital operations.
- Convert analytical findings into business recommendations.

## 🛠️ Tools & Technologies

| Tool | Purpose |
|------|---------|
| MySQL | Data cleaning, transformation and SQL analysis |
| SQL | KPI calculations and analytical queries |
| Power BI | Interactive dashboard and visualization |
| DAX | Measures and KPI calculations |
| Python (Pandas) | Data manipulation and preprocessing |
| Python (Scikit-Learn) | Machine Learning and Predictive Modeling |
| Microsoft Excel/CSV | Source dataset |
| GitHub | Project documentation and portfolio |

## 💻 SQL Analysis

The healthcare dataset was analyzed using MySQL to calculate key operational and financial metrics, including:
- Total patients
- Total admissions
- Total revenue
- Average billing
- Average length of stay
- Patient demographics
- Hospital-level admission volume
- Hospital revenue
- Medical-condition distribution
- Insurance-provider performance
- Admission-type distribution

Example:
```sql
SELECT
    COUNT(*) AS total_admissions
FROM healthcare_cleaned;
```

## 🤖 Machine Learning Predictive Modeling

A predictive analytics pipeline was developed in Python using `RandomForestRegressor` models to forecast:
1. **Length of Stay (LOS)**: To assist in bed capacity planning.
2. **Billing Amount**: To forecast financial revenue.

**Model Evaluation & Data Quality Insight:**
The models yielded low R² scores (4.1% for Billing, <0% for LOS), indicating that the underlying dataset lacks strong real-world correlations between patient demographics and clinical outcomes (characteristic of synthetic/randomized data). For example, in a real clinical setting, medical condition and age strongly correlate with billing and LOS, but this pattern is absent in the dataset. This phase successfully demonstrated end-to-end ML pipeline creation, feature engineering, and critical data evaluation.

## 📈 Power BI Dashboard

The Power BI dashboard provides an interactive view of healthcare operations through:
- 📊 KPI cards
- 🏥 Hospital analysis
- 💰 Revenue analysis
- 🩺 Medical-condition analysis
- ⏱️ Length-of-stay analysis
- 📈 Monthly admission trends
- 💳 Insurance-provider analysis
- 👥 Patient demographics
- 🎛️ Interactive slicers

### KPI Metrics
Your dashboard currently displays:

| KPI | Value |
|-----|-------|
| Patient Volume | 40K |
| Total Admissions | 55K |
| Average Billing | 25.59K |
| Average Patient Age | 51.53 |
| Average Length of Stay | 15 days |
| Total Revenue | 1.40B |

## 💡 Key Insights

- **Hospital Performance**: Hospital admission volume varies across facilities, highlighting differences in patient demand and resource requirements.
- **Revenue**: Johnson PLC is the highest-revenue hospital in the current analysis, generating approximately 1.05B in billing.
- **Length of Stay**: The average patient length of stay is approximately 15 days, making bed utilization and discharge efficiency important operational considerations.
- **Admission Types**: Elective, urgent and emergency admissions are relatively evenly distributed, with elective admissions representing approximately 33.63%.
- **Insurance**: Cigna currently has the highest revenue among the displayed insurance providers.
- **Patient Demographics**: The average patient age is approximately 51.53 years, while male and female patient volumes are relatively balanced.

## 🚀 Business Recommendations

### 🏥 1. Optimize Hospital Resources
Hospitals with higher admission volumes should be reviewed for:
- Staffing requirements
- Bed capacity
- Equipment utilization
- Patient flow

### ⏱️ 2. Improve Length-of-Stay Management
Monitor:
- Discharge delays
- Bed occupancy
- Treatment duration
- Patient flow
*Reducing unnecessary delays can improve operational efficiency.*

### 💰 3. Analyze Revenue Drivers
Investigate why certain hospitals generate higher revenue. Management can compare:
- Admission volume
- Billing amount
- Length of stay
- Medical conditions
- Insurance mix

### 💳 4. Monitor Insurance Performance
Compare insurance providers based on:
- Revenue
- Patient volume
- Average billing
- Reimbursement patterns

### 🩺 5. Plan Resources Around Medical Conditions
High-volume medical conditions should be monitored to support appropriate:
- Clinical staffing
- Equipment
- Treatment capacity
- Inventory planning

---

## 🏗️ Project Architecture

                 HEALTHCARE DATA
                       │
                       ▼
                 ┌───────────┐
                 │   MySQL   │
                 └─────┬─────┘
                       │
               SQL Cleaning
               SQL Analysis
                       │
                       ▼
              ┌────────────────┐           ┌────────────────┐
              │ Analytical Data├──────────►│ Python (ML)    │
              └───────┬────────┘           └───────┬────────┘
                      │                            │
                      ▼                            ▼
                 ┌──────────┐              ┌────────────────┐
                 │ Power BI │◄─────────────┤ Predicted Data │
                 └────┬─────┘              └────────────────┘
                      │
          ┌───────────┴───────────┐
          ▼                       ▼
     KPI Dashboard         Business Insights
          │                       │
          └───────────┬───────────┘
                      ▼
             Business Decisions
