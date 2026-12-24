# Retail Sales & Business Performance Analytics

## Project Overview

This project analyses retail sales data to evaluate business performance, identify profitability trends, and understand customer purchasing behaviour.

Using PostgreSQL, SQL and Microsoft Power BI, the project transforms raw retail transaction data into actionable business insights through data preparation, exploratory analysis and interactive dashboard development.

## Business Objectives

The analysis aims to answer the following business questions:

- How is the business performing in terms of revenue and profitability?
- Which product categories and products generate the highest and lowest profits?
- How do discount levels relate to profitability?
- Which regions contribute most to business performance?
- What are the spending patterns and purchasing behaviours of customers?

## Tools & Technologies

| Tool | Purpose |
|---|---|
| PostgreSQL | Database management and data querying |
| SQL | Data analysis, aggregation and business insights |
| Power BI | Interactive dashboard development |
| Power Query | Data preparation and transformation |
| DAX | Measures and calculated columns |

## Dataset

**Dataset:** Sample Superstore Dataset

**Source:** [Kaggle – Superstore Dataset](https://www.kaggle.com/datasets/vivek468/superstore-dataset-final)

- 9,994 transaction records
- 21 columns
- Covers retail orders from 2014 to 2017
- Includes sales, profit, discounts, products, customers and regional information

## Project Workflow

1. **Data Preparation:** Imported the dataset into PostgreSQL and prepared the data for analysis.
2. **SQL Analysis:** Conducted business analysis using aggregations, joins, subqueries, CTEs and window functions.
3. **Data Modelling:** Connected the orders and customers tables in Power BI.
4. **Data Transformation:** Used Power Query to verify data types and data quality.
5. **Dashboard Development:** Created DAX measures and interactive dashboards to analyse business performance.
6. **Business Insights:** Interpreted the results and developed recommendations based on the findings.

## Dashboard Preview

### 1. Executive Overview

Provides an overview of business performance through revenue, profit, profit margin, order volume, regional performance and sales trends.

![Executive Overview](screenshots/Executive_Overview.png)

### 2. Product Performance

Examines product and category profitability, top-performing products, loss-making products and discount-level profitability.

![Product Performance](screenshots/Product_Performance.png)

### 3. Customer Insights

Explores customer spending, purchase frequency, customer segmentation and the relationship between spending and purchasing behaviour.

![Customer Insights](screenshots/Customer_Insights.png)

## Key Business Insights

1. **Technology drives profitability:** Technology generated the highest category revenue and profit, with a profit margin of 17.40%.

2. **Furniture faces a profitability challenge:** Despite generating substantial revenue, Furniture recorded a profit margin of only 2.49%.

3. **Higher discounts are associated with losses:** Discount levels of 30% and above recorded negative total profit.

4. **Most customers belong to lower-value segments:** Low and Medium Value customers represented approximately 85.24% of the customer base.

5. **Regional profitability varies:** Central generated higher revenue than South but recorded a lower profit margin (7.92% compared with 11.93%).

## Repository Structure

```text
retail-sales-business-performance-analytics/
│
├── README.md
├── data/
├── sql/
├── powerbi/
├── documentation/
└── screenshots/
```

## Project Outcome

This project demonstrates the application of SQL and Power BI in analysing retail business performance, developing interactive dashboards, identifying business trends and translating data into actionable recommendations.
