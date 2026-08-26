# Supply Chain Analytics

# Project Overview

Supply Chain Analytics is an end-to-end data analytics project designed
to analyze sales performance, profitability, customer behavior, product
performance, and delivery efficiency.

The project uses Python for data preparation and feature engineering,
PostgreSQL for structured data storage and SQL analysis, and Power BI
for interactive dashboard development.

# Business Problem

The objective of this project is to understand:

- How the business is performing in terms of sales and profit
- Which products and categories generate the highest sales
- Which customer segments contribute the most revenue and profit
- How delivery performance varies across shipping modes and regions
- Where supply chain operations can be improved

# Dataset

The dataset contains 180,519 order-item records and includes information
about:

- Orders
- Customers
- Products
- Categories
- Sales
- Profit
- Discounts
- Shipping
- Delivery performance
- Markets and regions

# Tools & Technologies

- Python
- Pandas
- Jupyter Notebook
- PostgreSQL
- SQL
- Power BI
- GitHub

# Project Workflow

Raw Dataset
    ↓
Data Cleaning
    ↓
Feature Engineering
    ↓
PostgreSQL
    ↓
SQL Analysis
    ↓
Power BI Dashboard
    ↓
Business Insights
    ↓
Recommendations

# Data Preparation

The dataset was cleaned and transformed using Python.

Key feature-engineering steps included:

- Delivery Difference
- Delivery Performance
- Profit Margin
- Order Month
- Order Year
- Order Quarter
- Order Day
- Shipping Category
- Discount Category
- High Value Order

# Key KPIs

| KPI                        | Value |
| Total Orders               | 65,752 |
| Total Customers            | 20,652 |
| Total Products             | 118 |
| Total Sales                | $36,784,735.01 |
| Total Profit               | $3,966,902.97 |
| Average Order Value        | $559.45 |
| Average Actual Delivery    | 3.50 days |
| Average Scheduled Delivery | 2.93 days |
| Average Delivery Gap       | 0.57 days |
| Late Delivery Rate         | 57.28% |

# Key Insights

# Delivery

- 57.28% of orders were classified as late.
- Average actual delivery time was 3.50 days.
- Average scheduled delivery time was 2.93 days.
- The average delivery gap was 0.57 days.
- First Class had the highest late-delivery risk at 95.32%.
- Standard Class had the lowest late-delivery risk at 38.07%.

# Customer Segments

Consumer customers generated the highest sales and profit contribution.

- Consumer Sales: approximately $19.10M
- Corporate Sales: approximately $11.17M
- Home Office Sales: approximately $6.52M

# Profitability

- Total Profit: approximately $3.97M
- Consumer Profit: approximately $2.07M
- Corporate Profit: approximately $1.20M
- Home Office Profit: approximately $0.69M

# Business Recommendations

1. Investigate the causes of high late-delivery risk in First Class shipping.
2. Reduce the gap between scheduled and actual delivery times.
3. Improve overall delivery reliability.
4. Monitor regional delivery performance to identify operational bottlenecks.
5. Prioritize high-value customers for improved service and delivery monitoring.
6. Develop customer strategies around the Consumer segment while identifying
   growth opportunities in Corporate and Home Office segments.

# Dashboard

The Power BI dashboard contains three pages:

# Page 1 — Executive Overview

Provides an overall view of:

- Sales
- Profit
- Orders
- Customers
- Delivery performance
- Customer segments
- Markets

# Page 2 — Sales & Product Analysis

Provides analysis of:

- Sales by category
- Profit by category
- Top 10 products
- Sales by market
- Sales by shipping mode
- Monthly sales trends

# Page 3 — Delivery & Customer Analysis

Provides analysis of:

- Late delivery rate
- Delivery performance
- Shipping-mode risk
- Market risk
- Regional risk
- Customer segment sales
- Customer segment profit

# Supply Chain Analytics Dashboard

## Executive Overview

![Dashboard 1](images/dashboard_page1.png)

## Sales & Product Analysis

![Dashboard 2](images/dashboard_page2.png)

## Delivery & Customer Analysis

![Dashboard 3](images/dashboard_page3.png)

# Project Structure

SupplyChainAnalytics/
│
├── data/
│   ├── raw/
│   └── processed/
│
├── documentation/
│   ├── Data_Understanding.md
│   └── Final_Insights.md
│
├── sql/
│
├── notebooks/
│
└── SupplyChainAnalytics.pbix