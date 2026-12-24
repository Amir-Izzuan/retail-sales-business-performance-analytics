# Project Methodology

## Project: Retail Sales & Business Performance Analytics

## 1. Dataset Overview

This project uses the Sample Superstore dataset, obtained from Kaggle.

The dataset contains 9,994 records and 21 columns, covering order transactions, customer information, product categories, geographical regions, sales, discounts, and profit.

The dataset was used to examine business performance across products, customers, regions, and time periods.

## 2. Tools and Technologies

The following tools were used throughout the project:

| Tool | Purpose |
|---|---|
| PostgreSQL | Data querying, aggregation, and business analysis |
| pgAdmin 4 | Database management and SQL execution |
| Power BI Desktop | Interactive dashboard development and visualisation |
| Power Query | Data inspection, preparation, and transformation |
| DAX | Creation of calculated measures and customer segmentation |
| GitHub | Project documentation and version control |

## 3. Database Setup and Data Preparation

The dataset was imported into a PostgreSQL database named `retail_analytics`.

Two tables were used:

- **orders:** Contains transaction-level information, including order dates, customer details, product information, sales, discounts, and profit.
- **customers:** Contains unique customer records derived from the orders dataset.

Data preparation included:

- Checking the total number of records.
- Reviewing column data types.
- Checking for missing values in key fields.
- Ensuring date, numeric, and text fields were appropriately structured.
- Creating a customer table containing unique customer records.

The prepared tables were subsequently connected to Power BI.

## 4. SQL Analysis

SQL was used to perform exploratory data analysis and investigate key business performance areas.

The analysis was organised into seven sections:

| Analysis Area | Description |
|---|---|
| Overall Business Performance | Calculated total revenue, total profit, and profit margin. |
| Product and Category Performance | Examined category profitability and identified the most and least profitable products. |
| Regional Performance | Compared revenue, profit, and profit margin across geographical regions. |
| Sales Trends and Time Analysis | Analysed yearly and monthly performance, including year-over-year revenue growth. |
| Customer Analysis | Examined customer spending, purchase frequency, and customer segmentation. |
| Discount and Profitability | Evaluated profitability across different discount levels. |
| Data Validation | Checked record counts and missing values in key columns. |

SQL techniques used included:

- SELECT, WHERE, ORDER BY, and GROUP BY
- Aggregate functions such as SUM, COUNT, and AVG
- JOIN operations
- CASE WHEN statements
- Subqueries and Common Table Expressions (CTEs)
- Window functions, including RANK(), ROW_NUMBER(), and LAG()

## 5. Power BI Data Model

The PostgreSQL database was connected to Power BI using Import mode.

The data model consists of two tables:

- `public customers`
- `public orders`

A one-to-many relationship was established between the tables using `customer_id`, with the customers table on the one side and the orders table on the many side.

This relationship enables customer-level information to be used alongside transaction-level data in the dashboard.

## 6. Power Query and DAX

Power Query was used to inspect the imported tables, review data quality, and verify column data types before loading the data into the Power BI model.

DAX was used to create measures for the dashboard, including:

- Total Revenue
- Total Profit
- Profit Margin
- Total Orders
- Total Customers

A calculated column was also created to classify customers into Low Value, Medium Value, and High Value segments based on their total historical spending.

The segmentation thresholds were defined as follows:

| Segment | Spending Threshold |
|---|---|
| High Value | Above 5,000 |
| Medium Value | 2,000 to 5,000 |
| Low Value | Below 2,000 |

These classifications were based on total spending across the dataset.

## 7. Dashboard Development

An interactive Power BI dashboard was developed across three pages:

**Page 1: Executive Overview**

Provides an overview of business performance through key performance indicators, sales and profit trends, regional performance, category profitability, and monthly revenue patterns.

**Page 2: Product Performance**

Focuses on product and category profitability, top and least profitable products, revenue rankings, and the relationship between discount levels and profitability.

**Page 3: Customer Insights**

Examines customer spending segments, top customers by spending, purchase frequency, and the relationship between customer spending and purchase frequency.

Interactive slicers were incorporated to allow users to filter the dashboard by order year, region, and product category where applicable.

## 8. Limitations

Several limitations should be considered when interpreting the findings:

- The analysis is based on the available Sample Superstore dataset and may not represent the performance of an actual retail business.
- Customer segmentation thresholds were defined for this project and are not established industry benchmarks.
- The analysis identifies associations and patterns but does not establish causal relationships.
- Customer segmentation is based on historical spending across the full dataset period.
- The dataset covers a limited historical period, which may not reflect current retail market conditions.

## 9. Project Outcome

This project demonstrates an end-to-end business analytics workflow, from database preparation and SQL-based analysis to data modelling, DAX calculations, and interactive dashboard development.

The resulting dashboard translates raw transactional data into meaningful business insights to support performance monitoring and data-driven decision-making.
