# Power BI E-commerce Sales Dashboard

## Overview

This folder contains the final Power BI dashboard developed as part of the E-commerce Analytics Project.

The dashboard transforms cleaned transactional data into an interactive business intelligence solution for analyzing:

- Revenue performance
- Transaction performance
- Product categories
- Customer performance
- Geographic performance
- Payment methods
- Order status
- Quantity and transaction value
- Revenue contribution
- City-level performance

The dashboard was designed to support both high-level management reporting and detailed business analysis.

---

# Project Objective

The objective of this Power BI dashboard is to convert cleaned e-commerce transaction data into actionable business insights.

The dashboard enables users to:

- Monitor overall sales performance
- Analyze revenue trends
- Compare product categories
- Identify high-value customers
- Analyze city and state performance
- Understand payment-method usage
- Monitor completed, cancelled, and returned orders
- Analyze transaction value
- Identify revenue concentration
- Drill into individual cities and customers

---

# Data Source

The dashboard is built using the cleaned e-commerce transaction dataset prepared during the Excel/Power Query data-cleaning stage.

The project follows a consistent analytical data flow:

```text
Raw E-commerce Dataset
        ↓
Excel / Power Query Cleaning
        ↓
Cleaned Dataset
        ↓
SQL Analysis
        ↓
Python Analysis
        ↓
Power BI Dashboard
        ↓
Business Insights


Dataset Fields

The main business fields used in the project include:

Transaction
TransactionID
TransactionDate
TransactionAmount
OrderStatus
Customer
CustomerName
CustomerEmail
Product
ProductCategory
Quantity
UnitPrice
DiscountPercent
Geography
City
State
Payment
PaymentMode
Power BI Data Model

The report uses a dimensional-style model containing business dimensions and a transaction fact table.

The model includes entities such as:

FactTransactions
DimCustomer
DimProduct
DimLocation
DimPayment
DimOrderStatus
DimDate

This structure supports analysis across:

Customers
Products
Locations
Payment methods
Order statuses
Dates

The model also supports interactive filtering and drill-through analysis.

Dashboard Pages
1. Executive Overview

The Executive Overview provides a high-level summary of business performance.

KPI Cards

The page includes KPI measures such as:

Total Revenue
Total Transactions
Total Quantity
Average Transaction Value
Completed Orders
Cancellation Rate

These KPIs provide an immediate view of overall business performance.

Revenue Trend

A monthly revenue trend visual is used to analyze revenue movement over time.

Order Status Distribution

A donut chart provides a breakdown of transaction volume by order status.

This helps identify the proportion of:

Completed orders
Cancelled orders
Returned orders
Revenue by Payment Mode

Payment methods are compared using revenue-based visuals.

This helps identify which payment channels contribute the most revenue.

Revenue by City

City-level revenue analysis is included to identify high-performing locations.

Top Customer Analysis

A Top-N customer visual is used to identify customers contributing the highest revenue.

Interactive Controls

The Executive Overview includes interactive controls such as:

Metric selector
Analysis-by selector
Product category slicer
Order status slicer
State slicer
Payment mode slicer
Date slicer
City slicer

These controls allow users to dynamically explore the report.

2. Product & Customer Analysis

This page focuses on product-category and customer-level performance.

KPI Analysis

The page includes measures for:

Top Category Quantity
Top Category Revenue Share
Average Revenue per Category
Top Category Revenue
Customer × Category Revenue Analysis

A matrix visual analyzes revenue across:

Customer × Product Category

This allows users to identify:

Which customers generate the most revenue
Which categories individual customers purchase
Customer-category revenue relationships
Revenue by State and City

A hierarchical visual allows geographic analysis from:

State
   ↓
City

This supports location-level revenue exploration.

Category Revenue

A treemap is used to compare revenue contribution across product categories.

Customer Revenue Mix

Customer revenue is analyzed across product categories to understand customer purchasing patterns.

Revenue Share

A category-level revenue-share analysis is included to show the percentage contribution of each product category to overall revenue.

3. Sales Performance

The Sales Performance page provides a detailed view of sales and revenue performance.

The page supports analysis across different dimensions using interactive controls.

Analysis dimensions include:

Product Category
State
City
Payment Mode
Order Status
Key Analysis Areas

The page supports analysis of:

Revenue trends
Transaction value
Product performance
Geographic performance
Payment performance
Order performance
Top-N Analysis

A Top-N selector is included for customer revenue analysis.

Users can dynamically analyze the highest-performing customers.

City Transaction Value Trend

A monthly trend visual analyzes Average Transaction Value over time.

Revenue by Product Category

A treemap provides a visual comparison of revenue contribution by category.

4. City Performance Analysis

This page focuses specifically on geographic performance.

City-Level KPIs

The page includes measures such as:

City Revenue
City Revenue Share %
Total Transactions
Average Transaction Value
Top Customer Revenue

A Top-N customer analysis helps identify the highest-value customers within the selected geographic context.

City Transaction Value Trend

A time-series analysis tracks Average Transaction Value by month.

Revenue by Category

Product-category revenue is analyzed within the geographic context.

Dynamic Revenue Analysis

An interactive analysis visual allows revenue to be evaluated by different dimensions, including:

Product Category
State
City
Payment Mode
Order Status

This allows users to change the analytical perspective without creating separate charts for every dimension.

5. City Performance Details Drill

This is a detailed drill-through page for individual city analysis.

The page provides city-specific KPIs including:

Total City Revenue
Total Transactions
Total Quantity
Average Transaction Value
Detailed Analysis

The page includes:

Revenue by Product Category
Revenue by Payment Mode
Transaction distribution by Order Status
Customer revenue analysis
Transaction-level detail
Transaction Detail Table

The detailed table provides transaction-level information including:

Transaction ID
Transaction Date
Product Category
Quantity
Unit Price
Discount
Transaction Amount
Order Status
Payment Mode

This allows users to move from summary-level city performance to individual transactions.

6. Customer Details Drill

This drill-through page provides detailed analysis for an individual customer.

Customer KPIs

The page includes:

Total Revenue
Average Transaction Value
Total Quantity
Total Transactions
Customer Product Analysis

Revenue is analyzed by product category.

Customer Order Status

The distribution of the customer's transactions is analyzed by order status.

Customer Payment Analysis

Revenue is analyzed across payment modes.

Customer Transaction Details

A detailed table provides the customer's underlying transactions.

This creates a drill-through path from overall customer performance to transaction-level information.

7. Revenue Tooltip

A dedicated tooltip page is included to provide additional information when users interact with revenue visuals.

The tooltip provides contextual metrics such as:

Revenue
Revenue Share %
Quantity
Average Transaction Value

This improves the usability of the dashboard by allowing additional information to appear without requiring separate charts.

Key Measures

The report contains business measures supporting the dashboard analysis.

Important measures include:

Total Revenue
Total Transaction
Total Quantity
Average Transaction Value
Completed Orders
Cancellation Rate
Top N Customer Revenue
Top Category Revenue
Top Category Quantity
Top Category Revenue Share
Average Revenue per Category
Revenue Share %
City Revenue Share %
Tooltip Category Revenue Share %

These measures support KPI reporting, ranking, contribution analysis, and interactive filtering.

Interactive Features

The dashboard includes several interactive Power BI features.

Slicers

Users can filter the report by:

Product Category
State
City
Payment Mode
Order Status
Date
Customer
Metric Selector

A metric selector allows users to change the metric being analyzed.

Analysis Selector

An analysis-by selector allows users to dynamically change the business dimension used in analysis.

Top-N Selector

Users can control the number of top customers displayed.

Drill-Through

Drill-through functionality allows users to move from:

Overall Performance
        ↓
City Performance
        ↓
City Details

and:

Overall Performance
        ↓
Customer Performance
        ↓
Customer Details
Tooltips

Custom revenue tooltips provide additional contextual information when users interact with visualizations.

Page Navigation

Page navigation controls allow users to move between report sections.

Business Questions Answered

The dashboard is designed to answer questions such as:

What is the total revenue?
How many transactions were completed?
What is the average transaction value?
What is the total quantity sold?
What is the cancellation rate?
How does revenue change over time?
Which product categories generate the most revenue?
Which categories contribute the highest revenue share?
Which customers generate the most revenue?
Which cities generate the most revenue?
Which states perform best?
Which payment methods generate the most revenue?
What is the distribution of order statuses?
Which customers have the highest revenue contribution?
Which product categories are most important within customer purchases?
How does average transaction value change over time?
How does city performance differ by category?
Which customers are most valuable within a selected city?
What is the revenue contribution of a selected city?
What are the underlying transactions behind a city or customer KPI?
Dashboard Design

The report uses a structured dashboard design consisting of:

KPI cards
Line charts
Bar charts
Column charts
Donut charts
Pie charts
Treemaps
Matrix tables
Detailed transaction tables
Slicers
Drill-through pages
Custom tooltips
Navigation controls

The design separates high-level KPIs from detailed analytical views so users can move from summary to detail.

Analytical Approach

The dashboard follows a business-first analytical approach.

KPI
 ↓
Trend
 ↓
Category
 ↓
Customer
 ↓
Geography
 ↓
Payment
 ↓
Order Status
 ↓
Drill-Through
 ↓
Transaction Detail

This allows users to identify an issue or opportunity at the summary level and investigate the underlying drivers.

Data Quality

Before being used in Power BI, the dataset underwent cleaning and validation in Excel/Power Query.

The cleaning process included:

Missing-value handling
Data-type correction
Duplicate checks
Negative-value validation
Date validation
Text cleaning
Trim
Clean
Standardization
Numerical validation
Category-based imputation where appropriate

The raw dataset was kept separate from the cleaned dataset.

Important Data-Cleaning Decisions

Some numerical values could not be reliably recalculated from the available fields.

For example, a simple:

Quantity × UnitPrice × (1 - DiscountPercent)

calculation did not consistently reproduce the source TransactionAmount.

Therefore, the dashboard does not assume that every transaction amount can be reconstructed using that formula.

Invalid and unrecoverable records were handled during the cleaning stage rather than silently modifying them in Power BI.

Business Value

The dashboard helps decision-makers:

Monitor

Overall revenue, transactions, quantity, and transaction value.

Identify

High-performing customers, categories, cities, and payment methods.

Compare

Sales performance across geographic and product dimensions.

Investigate

Cancelled and returned orders.

Drill Down

From overall KPIs to city, customer, and transaction-level details.

Support Decisions

Use revenue contribution and customer/category performance to identify areas for improvement and growth.
