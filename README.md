# Customer Churn Analysis

An end-to-end data analytics project examining customer churn patterns, revenue at risk, and high-priority retention segments using **Python**, **MySQL**, and **Power BI**.

## Project Overview
- **Dataset:** 7,043 customer records covering demographics, tenure, subscribed services, contract terms, payment methods, monthly/total charges, and churn status.
- **Goal:** Identify key churn drivers, quantify monthly recurring revenue (MRR) lost, and build an actionable retention priority list.

## Tools & Workflow
1. **Python (Pandas, NumPy):** Data cleaning (handled blank `TotalCharges` values for zero-tenure accounts, standardized columns) and feature engineering (`TenureGroup`).
2. **MySQL:** Loaded cleaned data, ran validation checks, and answered business questions on churn rates, contract types, tenure cohorts, service add-ons, and payment methods.
3. **Power BI (Power Query & DAX):** Built a 3-page dark-mode interactive dashboard with custom KPI measures, sort-order columns, conditional formatting, and a risk-scoring model for active accounts.

## Dashboard Structure
- **Page 1 — Executive Overview:** Core KPIs (Total Customers, Churned Customers, Churn Rate, Lost MRR, Avg Tenure), churn by contract and tenure group, and a top churn indicators summary.
![](https://github.com/shreyxs004/Customer-Churn-Analysis/blob/main/powerbi/Executive%20Overview.png)


- **Page 2 — Churn Drivers & Segments:** Payment method impact, demographic churn heatmap (Senior Citizen vs. Dependents/Partner), service add-ons vs. churn combo chart, and Key Influencers analysis.
![](https://github.com/shreyxs004/Customer-Churn-Analysis/blob/main/powerbi/Churn%20%26%20Segment.png)



- **Page 3 — Financial & Service Risk:** Historical vs. monthly revenue exposure, internet/support risk matrix, monthly vs. total charges scatter analysis, and an active **Customer Retention Priority List**.
![](https://github.com/shreyxs004/Customer-Churn-Analysis/blob/main/powerbi/Finance%20%26%20Service%20Risk.png)

## Key Findings
- **Overall Churn:** ~26.54% (1,869 of 7,043 customers), representing ~$139.1K in lost Monthly Recurring Revenue (MRR).
- **Contract Risk:** Month-to-month contracts account for the highest churn (~42.7%).
- **Lifecycle & Support:** Churn peaks in the first 12 months (~47.7%) and among Fiber Optic, Electronic Check, and non-TechSupport customers.
- **Engagement Effect:** Customers subscribed to more add-on services show substantially lower churn rates.
