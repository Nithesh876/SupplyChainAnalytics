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

The project follows the following end-to-end data analytics workflow:

**1. Raw Dataset**  
↓  
**2. Data Inspection**  
↓  
**3. Data Cleaning**  
↓  
**4. Feature Engineering**  
↓  
**5. Exploratory Data Analysis**  
↓  
**6. PostgreSQL Database**  
↓  
**7. SQL Analysis**  
↓  
**8. Power BI Dashboard**  
↓  
**9. Business Insights**  
↓  
**10. Business Recommendations**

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

| KPI | Value |
|---|---:|
| Total Orders | 65,752 |
| Total Customers | 20,652 |
| Total Products | 118 |
| Total Sales | $3,67,84,735.01 |
| Total Profit | $39,66,902.97 |
| Average Order Value | $559.45 |
| Average Actual Delivery | 3.50 days |
| Average Scheduled Delivery | 2.93 days |
| Average Delivery Gap | 0.57 days |
| Late Delivery Rate | 57.28% |

## Project Highlights

- Analyzed 180,519 order-item records.
- Built an end-to-end analytics workflow using Python, PostgreSQL, SQL, and Power BI.
- Engineered delivery, profitability, discount, and order-value features.
- Performed SQL-based KPI, sales, profit, delivery, and customer analysis.
- Developed a 3-page interactive Power BI dashboard.
- Identified delivery reliability as a major operational improvement area.
- Generated business recommendations based on analytical findings.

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

## Project Structure

```text
SupplyChainAnalytics/
│
├── data/
│   ├── raw/
│   └── processed/
│
├── documentation/
│   ├── Customer_Analysis.md
│   ├── Data_Understanding.md
│   ├── Delivery_Analysis.md
│   ├── EDA_Report.md
│   ├── Final_Insights.md
│   ├── Profit_Analysis.md
│   └── Sales_Analysis.md
│
├── images/
│   ├── dashboard_page1.png
│   ├── dashboard_page2.png
│   └── dashboard_page3.png
│
├── notebooks/
│   ├── 01_Data_Inspection.ipynb
│   ├── 02_Data_Cleaning.ipynb
│   └── 03_EDA.ipynb
│
├── powerbi/
│   └── SupplyChainAnalytics.pbix
│
├── presentation/
│
├── reports/
│
├── sql/
│   ├── 01_basic_kpis.sql
│   ├── 02_sales_analysis.sql
│   ├── 03_profit_analysis.sql
│   ├── 04_delivery_analysis.sql
│   └── 05_customer_analysis.sql
│
├── .gitignore
├── README.md
└── requirements.txt
