# Hillstrom-Email-Marketing-A-B-C-Testing-Analysis

## Project Overview

This project focuses on analyzing an email marketing experiment to understand whether promotional emails can improve customer engagement and purchases.

The dataset contains 64,000 customers divided into three groups: Mens E-Mail, Womens E-Mail, and No E-Mail (control group).

I used Python, SQL Server, and Power BI to analyze campaign performance, compare conversion rates, and understand which email campaign performed better. I also performed statistical tests to check whether the observed differences between campaigns were statistically significant.

## Business Questions

- Did sending promotional emails increase customer visits and purchases?
- Which campaign performed better: Mens E-Mail or Womens E-Mail?
- How did email campaigns perform among new and existing customers?
- Were the differences in conversion rates statistically significant?
- Was the experiment properly balanced across the three groups?

## Tools & Technologies

- **Python:** Data cleaning, exploratory data analysis (EDA), and statistical testing.
- **SQL Server:** Data analysis, campaign comparisons, aggregations, and KPI calculations.
- **Power BI:** Interactive dashboard and campaign performance visualization.

## Project Workflow

### 1. Data Cleaning & Exploratory Data Analysis (Python)

- Inspected the dataset and checked for missing values and duplicates.
- Explored numerical and categorical variables.
- Analyzed customer characteristics and campaign distribution.
- Prepared the cleaned dataset for further analysis.

### 2. SQL Analysis (SQL Server)

Used SQL queries to analyze campaign performance and answer business questions.

- Customer distribution across the three campaign groups.
- Website visits and conversion rates by campaign.
- Revenue and average spend comparison.
- New vs existing customer performance.
- Customer purchase history and recency analysis.

### 3. A/B/C Testing & Statistical Analysis (Python)

Performed statistical analysis to evaluate campaign effectiveness.

- Sample Ratio Mismatch (SRM) test to check whether customer allocation was balanced.
- Pairwise conversion rate comparisons between campaign groups.
- Statistical significance testing with Holm correction for multiple comparisons.
- Customer type interaction analysis.
- Effect size analysis using Cramér's V.

### 4. Power BI Dashboard

Created a one-page dashboard to present the campaign performance and key business findings.


![Email Marketing Dashboard](https://github.com/critivriya/Hillstrom-Email-Marketing-A-B-C-Testing-Analysis/blob/main/EmailMarketing_dashboard.png)

**Key Performance Indicators:**
- Total Customers
- Total Visits
- Conversion Rate
- Total Revenue
- Average Spend

**Visualizations:**
- Conversion Rate by Campaign
- Revenue by Campaign
- Website Visit Rate by Campaign
- Campaign Conversion by Customer Type
- Average Spend per Customer by Campaign

Also included a campaign performance summary table and key business insights.

## Key Findings

### Overall Performance

- Total Customers: 64,000
- Total Visits: 9,394
- Total Conversions: 578
- Overall Conversion Rate: 0.90%
- Total Revenue: $67,258.13

### Campaign Comparison

| Campaign | Conversion Rate | Revenue |
|---|---:|---:|
| No E-Mail | 0.57% | $13,908.33 |
| Mens E-Mail | 1.25% | $30,311.69 |
| Womens E-Mail | 0.88% | $23,038.11 |

### Statistical Findings

- Both email campaigns achieved significantly higher conversion rates than the No E-Mail control group.
- Mens E-Mail also performed significantly better than Womens E-Mail in conversion rate.
- All three pairwise comparisons remained statistically significant after Holm correction.
- The SRM test returned a p-value of 0.9037, showing no evidence of sample allocation imbalance.
- Customer type interaction was statistically significant, indicating that campaign effectiveness differed between new and existing customers.
- Cramér's V was 0.0145, indicating a very weak association.

## Business Recommendations

Based on the analysis, Mens E-Mail was the best-performing campaign, achieving the highest conversion rate, revenue, and average spend per assigned customer.

Both email campaigns performed better than the control group. The results suggest that targeted email marketing can improve customer engagement and purchasing behavior.

## Conclusion

This project helped me understand how to analyze a marketing experiment from start to finish, using Python for data analysis and statistical testing, SQL Server for business queries, and Power BI to communicate findings through a dashboard.

It also helped me understand the importance of statistical significance when making data-driven business decisions.
