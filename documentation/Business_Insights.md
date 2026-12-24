# Business Insights & Recommendations

## Project: Retail Sales & Business Performance Analytics

This document summarises five key business insights identified through the analysis of the Sample Superstore dataset using PostgreSQL and Power BI.

Each insight highlights an important business finding, its potential implications, and recommended actions.

---

## 1. Technology Drives the Highest Profitability

**Finding**

The Technology category generated the highest profit among the three product categories.

| Category | Revenue | Profit | Profit Margin |
|---|---:|---:|---:|
| Technology | 836,154.10 | 145,455.66 | 17.40% |
| Office Supplies | 719,046.99 | 122,490.88 | 17.04% |
| Furniture | 741,999.98 | 18,451.25 | 2.49% |

Technology achieved the highest revenue, profit, and profit margin.

**Business Implication**

Technology represents a strong contributor to the company's overall profitability. Its performance suggests that this category is an important driver of business returns.

**Recommendation**

Prioritise inventory availability and targeted marketing for high-performing Technology products. Further analysis of product-level performance could help identify opportunities to strengthen profitability.

---

## 2. Furniture Has a Profitability Challenge

**Finding**

Furniture generated substantial revenue of 741,999.98 but recorded a relatively low profit of 18,451.25, resulting in a profit margin of only 2.49%.

This is significantly lower than Technology (17.40%) and Office Supplies (17.04%).

**Business Implication**

Despite generating considerable sales, Furniture contributes relatively little to overall profit. This indicates a potential profitability issue that deserves further investigation.

**Recommendation**

Review Furniture product-level profitability, discounting practices, pricing strategies, and cost structures. Identify products with consistently low or negative profit margins and evaluate opportunities for pricing or cost optimisation.

---

## 3. Higher Discount Levels Are Associated with Negative Profitability

**Finding**

The analysis identified a relationship between higher discount levels and weaker profitability.

Discount levels of 30% and above recorded negative total profit.

| Discount Level | Total Profit |
|---|---:|
| 0% | 320,987.88 |
| 10% | 9,029.21 |
| 15% | 1,418.98 |
| 20% | 90,338.16 |
| 30% | -10,369.34 |
| 40% | -23,057.08 |
| 50% | -20,506.51 |
| 70% | -40,075.46 |
| 80% | -30,539.13 |

The 70% discount level recorded the largest total loss among the discount levels analysed.

**Business Implication**

Heavy discounting may reduce profitability and create challenges in maintaining healthy profit margins.

**Recommendation**

Review the company's discounting policy and consider introducing clearer approval thresholds for higher discounts. Monitor the profitability of discounted products to ensure promotional activities support business objectives.

*Note: These findings show an association between discount levels and profitability. They do not establish that discounts alone caused the losses.*

---

## 4. Most Customers Belong to the Low and Medium Value Segments

**Finding**

Customers were grouped into three spending segments based on their total historical spending.

| Customer Segment | Number of Customers | Percentage |
|---|---:|---:|
| Low Value | 353 | 44.51% |
| Medium Value | 323 | 40.73% |
| High Value | 117 | 14.75% |
| **Total** | **793** | **100%** |

The Low and Medium Value segments together account for approximately 85.24% of all customers.

The segmentation thresholds used in this project were:

- High Value: Spending above 5,000
- Medium Value: Spending from 2,000 to 5,000
- Low Value: Spending below 2,000

**Business Implication**

A large proportion of customers fall within the Low and Medium Value segments. This presents an opportunity to strengthen customer engagement and encourage repeat purchases.

**Recommendation**

Develop targeted marketing campaigns and personalised product recommendations for Low and Medium Value customers. Loyalty programmes and customer retention initiatives could also help encourage repeat purchases and increase customer spending.

*Note: These spending thresholds are project-defined classifications rather than established industry benchmarks.*

---

## 5. Regional Performance Varies Across the Business

**Finding**

The West region generated the highest revenue and profit, while the Central region recorded the lowest profit margin.

| Region | Revenue | Profit | Profit Margin |
|---|---:|---:|---:|
| West | 725,457.93 | 108,418.79 | 14.94% |
| East | 678,781.36 | 91,522.84 | 13.48% |
| Central | 501,239.88 | 39,706.45 | 7.92% |
| South | 391,721.90 | 46,749.71 | 11.93% |

An interesting observation is that Central generated higher revenue than South but achieved lower total profit and a lower profit margin.

**Business Implication**

Regional sales performance does not necessarily translate into stronger profitability. The Central region may have opportunities to improve its profit contribution despite generating substantial revenue.

**Recommendation**

Investigate product-level profitability, discounting practices, and sales performance within the Central region. Comparing its product and discount patterns with stronger-performing regions may help identify areas for improvement.

---

## Overall Conclusion

The analysis highlights several areas of business performance that management should monitor:

1. Technology is the strongest contributor to profitability.
2. Furniture requires further investigation due to its relatively low profit margin.
3. Higher discount levels are associated with weaker profitability.
4. Most customers fall within the Low and Medium Value segments, presenting opportunities for customer development.
5. Regional profitability varies, with the Central region requiring further investigation.

These findings demonstrate how SQL-based analysis and Power BI visualisation can support data-driven business decisions by identifying performance patterns, potential risks, and opportunities for improvement.
