# 🏦 BFSI Credit Risk & Loan Default Analytics (End-to-End Pipeline)

![Python](https://img.shields.io/badge/Python-Pandas%20%7C%20NumPy-blue)
![MySQL](https://img.shields.io/badge/Database-MySQL%208.0-orange)
![Power BI](https://img.shields.io/badge/BI-Power%20BI%20Desktop-yellow)
![Domain](https://img.shields.io/badge/Domain-BFSI%20%7C%20Credit%20Risk-green)

## 📌 Project Overview
Financial institutions face significant capital losses from Non-Performing Assets (NPAs) when high-risk loan applicants default on repayments. This end-to-end data analytics project evaluates **307,511 loan applications** alongside **1.7M+ historical credit bureau records** to identify key drivers of borrower default, quantify total loan exposure, and build an actionable risk-scoring framework for underwriting teams.

---

## 📈 Power BI Dashboard Preview

### Page 1: Executive Risk Overview
![Executive Overview](page1_executive_overview.png)

### Page 2: Bureau & High-Risk Sector Analysis
![Bureau & Sector Risk](page2_bureau_sector_risk.png)

---

## 🛠️ Tech Stack & Architecture
1. **Data Cleaning & Feature Engineering (`Python / Pandas`):**
   * Handled missing values, corrected anomalous employment day entries, and engineered domain ratios (`CREDIT_INCOME_RATIO`, `ANNUITY_INCOME_RATIO`, `EXT_SOURCE_AVG`).
   * Aggregated 1.7M+ multi-row credit bureau records to customer-level (`SK_ID_CURR`) metrics (`PREV_LOAN_COUNT`, `ACTIVE_LOAN_COUNT`, `MAX_OVERDUE_DAYS`, `TOTAL_BUREAU_DEBT`) to ensure a clean 1:1 relational join.
2. **Data Warehousing & Analytical SQL (`MySQL`):**
   * Designed normalized schemas and loaded cleaned datasets (`307,511` application records and `305,811` bureau summaries).
   * Built a unified master view (`vw_credit_risk_master`) joining current applications with historical bureau behavior.
   * Executed business queries leveraging **CTEs, `CASE WHEN` risk bucketing, aggregations, and Window Functions (`DENSE_RANK`)**.
3. **Data Modeling & Interactive Visualization (`Power BI`):**
   * Established a `1:1` relationship on `SK_ID_CURR` between application and bureau tables.
   * Authored custom **DAX Measures** (`Total Applications`, `Total Defaulters`, `Default Rate %`, `Total Loan Exposure`) and **Calculated Risk Columns** (`Credit Score Tier`, `Overdue Risk Bucket`).

---

## 📊 Key Analytical Findings
* **Baseline Portfolio Health:** Out of **307,511** loan applications totaling **$184.21B** in credit exposure, **24,825** borrowers defaulted—representing an overall default rate of **8.07%**.
* **External Credit Score Impact (`EXT_SOURCE_AVG`):** Applicants in the lowest score tier (`< 0.30`) exhibited a **22%+ default rate**, more than **7x higher** than prime borrowers (`0.70+` tier at ~2.8%).
* **Past Delinquency Signal:** Borrowers with historical bureau overdue days (`MAX_OVERDUE_DAYS > 0`) defaulted at nearly **2x the rate** of applicants with zero prior overdue history.
* **High-Risk Employment Sectors:** Sectors such as *Transport: type 3* (~15.7% default rate) and *Unemployed / Maternity leave* categories showed significantly elevated default risk compared to *State servants* and *Pensioners* (~5.4%).

---

## 💡 Strategic Recommendations for Underwriting
1. **Tiered Underwriting Rules:** Mandate additional income verification or collateral for applicants falling into the `Very High Risk (< 0.30)` external score bucket.
2. **Bureau Overdue Cutoff:** Flag applications with `MAX_OVERDUE_DAYS > 30` in past bureau records for manual credit committee review before disbursement.
3. **Sector-Adjusted Pricing:** Apply risk-based interest pricing or lower Loan-to-Income caps for high-volatility sectors like *Transport: type 3*.

---

## 📂 Repository Structure
```text
├── cleaning.py                                # Python ETL & Bureau Aggregation
├── credit_risk_query.sql                      # Master View & 5 Business Queries
├── page1_executive_overview.png               # Dashboard Page 1 Screenshot
├── page2_bureau_sector_risk.png               # Dashboard Page 2 Screenshot
└── README.md
