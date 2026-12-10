# 🍔 Food Delivery & Restaurant Performance Analytics

### An End-to-End Data Analytics Project Using Excel, SQL, Python, MySQL & Power BI

## 📌 Project Overview

The **Food Delivery & Restaurant Performance Analytics** project focuses on analyzing food delivery operations, customer purchasing behavior, restaurant performance, and delivery efficiency using data analytics.

The objective is to transform raw food delivery data into meaningful business insights through data cleaning, exploratory analysis, SQL querying, and interactive Power BI dashboards.

This project simulates a real-world food delivery business scenario and helps identify performance trends, operational challenges, and customer behavior patterns.

## 🎯 Business Objectives

- Analyze overall order volume and revenue performance.
- Evaluate restaurant performance across different cuisines.
- Understand customer segments and loyalty membership.
- Measure delivery efficiency and identify operational issues.
- Analyze customer ratings, reviews, and satisfaction.
- Build interactive dashboards to support data-driven business decisions.

## 🛠️ Tech Stack

| Technology | Purpose |
|---|---|
| Microsoft Excel | Data cleaning, validation, and preliminary analysis |
| Python (Pandas) | Data exploration and data manipulation |
| MySQL | Data storage, SQL querying, and business analysis |
| Power BI | Interactive dashboards and data visualization |

## 📂 Dataset Information

The project uses a synthetic food delivery dataset containing approximately **59,608 records across 8 CSV files**.

| Dataset | Records | Description |
|---|---:|---|
| Orders | 12,000 | Order details, revenue, delivery information |
| Customers | 3,000 | Customer demographics and segments |
| Restaurants | 100 | Restaurant details, cuisine, ratings |
| Menu Items | 500 | Food items, categories, prices |
| Order Items | 28,265 | Individual items purchased in orders |
| Delivery Partners | 250 | Delivery partner and vehicle information |
| Payments | 12,000 | Payment methods, amounts, and statuses |
| Reviews | 3,493 | Customer ratings and review sentiment |

*Note: The dataset is synthetic and created for educational and portfolio purposes.*

## 🔍 Project Workflow

### 1. Data Cleaning & Preparation – Excel

- Checked for missing values and duplicate records.
- Identified inconsistencies across datasets.
- Handled missing customer gender and area values.
- Handled missing menu categories and payment methods.
- Validated payment amounts against order totals.
- Checked relationships and data consistency between tables.

### 2. Data Analysis – Python (Pandas)

- Loaded datasets using Pandas.
- Explored dataset structure and data types.
- Inspected missing values and duplicates.
- Performed preliminary data analysis and validation.

### 3. Database Management & Analysis – MySQL

- Imported cleaned datasets into MySQL.
- Established relationships between the tables.
- Used SQL queries to answer business questions.
- Performed aggregations, joins, filtering, and grouping.
- Analyzed order trends, revenue, customer behavior, restaurant performance, and delivery efficiency.

### 4. Data Visualization – Power BI

- Connected Power BI to MySQL.
- Created relationships between multiple tables.
- Developed DAX measures for business KPIs.
- Designed a three-page interactive dashboard.
- Added slicers and interactive visualizations for deeper analysis.

## 📊 Dashboard Highlights

The Power BI report contains three interactive pages.

### Page 1 – Executive Overview

**Objective:** Understand the overall business performance.

Key KPIs:
- Total Orders
- Total Customers
- Delivered Revenue
- Average Order Value
- Delivery Success Rate

Key Visualizations:
- Monthly Order Trend
- Order Status Distribution
- Top 10 Restaurants by Delivered Revenue
- Cuisine-wise Revenue Analysis

### Page 2 – Delivery & Operations

**Objective:** Evaluate delivery performance and operational efficiency.

Key KPIs:
- Average Delivery Time
- On-Time Delivery Rate
- Late Deliveries
- Late Delivery Rate
- Average Delivery Distance
- Average Delivery Delay

Key Visualizations:
- Delivery Status Distribution
- Delivery Success Rate by Area
- Top 10 Delivery Partners by Orders
- Average Delivery Time by Distance
- Delivery Partner Distribution by Vehicle Type
- Order Volume vs Average Delivery Time by Area

### Page 3 – Customer & Restaurant Insights

**Objective:** Understand customer behavior, restaurant performance, and customer satisfaction.

Key KPIs:
- Total Customers
- Total Customer Spend
- Average Customer Spend
- Total Reviews
- Average Customer Rating
- Total Restaurants

Key Visualizations:
- Customer Segment Distribution
- Loyalty Membership Distribution
- Top 10 Restaurants by Rating
- Customer Spending by Segment
- Review Rating Distribution
- Customer Review Sentiment

## 📈 Key Business Findings

Based on the analysis:

| KPI | Result |
|---|---:|
| Total Orders | 12,000 |
| Total Customers | 3,000 |
| Delivered Orders | 10,103 |
| Cancelled Orders | 1,061 |
| Delayed Orders | 525 |
| Rejected Orders | 311 |
| Delivery Success Rate | 84.19% |
| Delivered Revenue | ₹8.25 Million |
| Average Order Value | ₹815.94 |

### Key Observations

1. **Order Fulfilment:** 10,103 out of 12,000 orders were successfully delivered, resulting in an 84.19% delivery success rate.

2. **Order Issues:** Cancelled, delayed, and rejected orders represent opportunities to improve the overall delivery process.

3. **Revenue Performance:** Delivered orders generated approximately ₹8.25 million in revenue.

4. **Delivery Timeliness:** Among delivered orders, 9,777 were delivered early and 326 were delivered on the promised time according to the dataset's delivery timestamps.

5. **Customer Analysis:** Customer segmentation, loyalty membership, spending patterns, and review sentiment provide additional dimensions for understanding customer behavior.

*These findings reflect the synthetic dataset and should not be interpreted as actual industry performance.*

## 💡 Business Impact

This project demonstrates how data analytics can help food delivery businesses:

- Monitor revenue and order performance.
- Identify delivery and fulfilment issues.
- Evaluate restaurant and delivery partner performance.
- Understand customer purchasing patterns.
- Monitor customer satisfaction through ratings and reviews.
- Make informed decisions using interactive dashboards.


## 🚀 Skills Demonstrated

- Data Cleaning & Data Validation
- Exploratory Data Analysis
- Python – Pandas
- SQL – Joins, Aggregations, Subqueries, Group By
- MySQL Database Management
- Power BI Dashboard Development
- DAX Measures
- Data Modeling
- Business Intelligence
- Analytical Thinking & Problem Solving

