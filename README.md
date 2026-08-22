# E-commerce Analytics & Automated ETL Project

## 📊 Project Overview

This is an end-to-end E-commerce Data Analytics project that demonstrates the complete journey from raw transactional data to cleaned data, SQL analysis, Python analysis, interactive Power BI dashboards, and business insights.

The project combines data engineering and data analytics techniques to transform messy transactional data into a structured and analysis-ready solution.

---

## 🎯 Project Objective

The main objective of this project is to analyze e-commerce transaction data and answer important business questions related to:

- Revenue performance
- Sales trends
- Product categories
- Customer behavior
- Geographic performance
- Payment methods
- Order status
- Transaction value
- Revenue contribution
- Customer performance

The project also demonstrates how data quality problems can be identified and handled before performing business analysis.

---

# 🔄 End-to-End Workflow


                    RAW E-COMMERCE DATA
                            │
                            ▼
                  DATA QUALITY INSPECTION
                            │
                            ▼
                   EXCEL / POWER QUERY
                            │
              ┌─────────────┴─────────────┐
              │                           │
        Data Cleaning              Data Validation
              │                           │
              └─────────────┬─────────────┘
                            │
                            ▼
                    CLEANED DATASET
                            │
             ┌──────────────┼──────────────┐
             │              │              │
             ▼              ▼              ▼
           MySQL          Python        Power BI
             │              │              │
             └──────────────┼──────────────┘
                            │
                            ▼
                    BUSINESS INSIGHTS



🗂️ Project Structure

ecommerce-analytics-project/
│
├── BUSINESS-INSIGHTS/
│   └── Business_Insights.md
│
├── DOCUMENTATION/
│   └── Project Documentation
│
├── EXCEL/
│   ├── README.md
│   └── Cleaned Excel Dataset
│
├── MYSQL/
│   ├── README.md
│   └── SQL Analysis Files
│
├── POWERBI/
│   ├── README.md
│   └── Ecommerce_Dashboard.pbix
│
├── PYTHON/
│   ├── README.md
│   └── ecommerce_analysis.ipynb
│
├── RAW-DATA/
│   └── Raw E-commerce Dataset
│
├── SCREENSHOTS/
│   ├── README.md
│   ├── Executive Overview.png
│   ├── Product and Customer Analysis.png
│   ├── Sales Performance.png
│   ├── City Performance Analysis.png
│   ├── City Details Drill Through.png
│   └── Customer Details Drill.png
│
└── README.md


🧹 1. Data Cleaning – Excel & Power Query

The raw e-commerce dataset contained multiple data-quality issues.

The dataset was cleaned and validated using Microsoft Excel and Power Query.

Data Cleaning Activities

The following cleaning activities were performed:

Missing-value identification and handling
Blank-row removal
Duplicate checking
Data-type correction
Date validation
Negative-value checking
Numerical validation
Text cleaning
Text standardization
Leading/trailing space removal
Non-printing character removal
Category-wise numerical imputation where appropriate
Text Cleaning

Text columns were cleaned using Power Query transformations such as:

Trim
Clean
Capitalize Each Word
Uppercase
Standardization

This was applied to relevant text fields such as:

Customer Name
Customer Email
City
State
Product Category
Payment Mode
Order Status
Missing Values

Missing values were handled according to the business meaning of each column.

Examples include:

Critical transaction identifiers were not replaced with artificial IDs.
Missing City and State values were investigated for possible recovery.
Unrecoverable geographic values were handled appropriately.
Numerical missing values were handled using suitable statistical methods.
Category-wise median imputation was used where appropriate.
Numerical Validation

Numerical columns were checked for:

Blank values
Negative values
Invalid values
Error values
Incorrect data types

The main numerical columns included:

Quantity
UnitPrice
DiscountPercent
TransactionAmount

Negative values were investigated according to the meaning of the column rather than applying the same correction to every numerical field.

Date Validation

TransactionDate was checked for:

Invalid dates
Inconsistent date formats
Missing dates
Date conversion errors

The date column was converted to the appropriate Date data type after validation.


🗄️ 2. MySQL Analysis

MySQL was used to perform business analysis on the e-commerce dataset.

The SQL analysis covers topics including:

Revenue analysis
Transaction analysis
Customer analysis
Product-category analysis
City analysis
State analysis
Payment-method analysis
Order-status analysis
Ranking analysis
Sales performance
SQL Techniques Used

The project includes practical SQL techniques such as:

SELECT
WHERE
GROUP BY
HAVING
Aggregate functions
CASE WHEN
Joins
Subqueries
CTEs
Window functions
Ranking
Date functions

The SQL analysis is designed to answer real-world business questions rather than only demonstrating SQL syntax.


🐍 3. Python Analysis

Python is used for exploratory data analysis and statistical investigation.

Libraries Used
Pandas
NumPy
Matplotlib
Seaborn
Python Analysis

The analysis includes:

Data Understanding
Dataset dimensions
Data types
Missing-value checks
Duplicate checks
Descriptive statistics
Sales Analysis
Revenue
Transaction count
Quantity
Average transaction value
Sales trends
Product Analysis
Revenue by product category
Quantity by category
Category contribution
Top-performing categories
Customer Analysis
Customer revenue
Top customers
Customer transaction behavior
Customer-category analysis
Geographic Analysis
Revenue by city
Revenue by state
Geographic performance
Payment Analysis
Payment-method usage
Revenue by payment method
Order Analysis
Completed orders
Cancelled orders
Returned orders
Cancellation analysis
Visualization

Python visualizations are used to identify:

Trends
Patterns
Distributions
Outliers
Category performance
Customer behavior
Geographic performance


📊 4. Power BI Dashboard

The cleaned e-commerce dataset was used to create an interactive Power BI dashboard.

The Power BI report contains multiple analytical pages covering executive performance, sales, products, customers, and geographic performance.

Dashboard Pages


1. Executive Overview

Provides a high-level view of business performance.

Key areas include:

Total Revenue
Total Transactions
Total Quantity
Average Transaction Value
Completed Orders
Cancellation Rate
Revenue trends
Order status
Payment performance
City performance
Top customers


2. Product & Customer Analysis

Provides analysis of:

Product-category revenue
Category revenue share
Customer revenue
Customer-category performance
State and city performance
Top categories
3. Sales Performance

Provides analysis of:

Revenue performance
Customer ranking
Transaction value trends
Product categories
Business dimensions using dynamic analysis


4. City Performance Analysis

Provides:

City revenue
City revenue share
Transaction count
Average transaction value
Top customers
Product-category performance
5. City Details Drill Through

Provides detailed analysis of a selected city, including:

City KPIs
Product-category revenue
Payment methods
Order status
Customer performance
Transaction-level details
6. Customer Details Drill

Provides detailed analysis of a selected customer, including:

Customer revenue
Quantity
Transactions
Average transaction value
Product categories
Payment methods
Order status
Transaction details
7. Revenue Tooltip

A custom tooltip page provides additional contextual information when users interact with revenue-related visuals.

⚙️ Power BI Features

The dashboard includes:

KPI cards
Interactive slicers
Dynamic metric selection
Dynamic analysis selection
Top-N analysis
Drill-through pages
Custom tooltips
Page navigation
Cross-filtering
Revenue-share analysis
Transaction-level detail


📌 Key Measures

Important Power BI measures include:

Total Revenue
Total Transaction
Total Quantity
Average Transaction Value
Completed Orders
Cancellation Rate
Top Category Revenue
Top Category Quantity
Top Category Revenue Share
Average Revenue per Category
City Revenue Share %
Top-N Customer Revenue


🔎 5. Business Questions

The project is designed to answer questions such as:

What is the total revenue?
How many transactions were processed?
What is the average transaction value?
Which product categories generate the most revenue?
Which customers generate the most revenue?
Which cities generate the most revenue?
Which states perform best?
Which payment methods generate the most revenue?
What is the cancellation rate?
How does revenue change over time?
Which categories contribute the highest share of revenue?
Which customers contribute the most revenue?
Which cities have the highest transaction value?
How does customer revenue vary by category?
How does transaction value change over time?
What is the distribution of order statuses?
Which payment methods are most commonly used?
Which geographic markets perform best?
Which product categories require further investigation?
What are the underlying transactions behind city and customer performance?


💡 6. Business Insights

The analysis can be used to identify:

Sales Opportunities

High-performing periods and product categories can be investigated for additional marketing and inventory opportunities.

Customer Opportunities

High-value customers can be identified for retention, loyalty, and targeted marketing strategies.

Geographic Opportunities

City and state analysis can be used to identify strong markets and locations requiring further investigation.

Product Opportunities

Revenue and quantity analysis can help identify high-performing and lower-performing product categories.

Operational Opportunities

Cancellation and return analysis can help identify potential operational or customer-experience issues.

Payment Opportunities

Payment-method analysis can help understand customer preferences and improve the checkout experience.


🖼️ 7. Dashboard Screenshots

Dashboard screenshots are available in the:

SCREENSHOTS/

folder.

The screenshots include:

Executive Overview
Product and Customer Analysis
Sales Performance
City Performance Analysis
City Details Drill Through
Customer Details Drill

The screenshots are documented and displayed directly in the SCREENSHOTS/README.md file.


📁 8. Project Documentation

Detailed documentation is available in each project folder.

Folder	Purpose
EXCEL	Data cleaning and validation
MYSQL	SQL business analysis
PYTHON	Exploratory data analysis
POWERBI	Interactive dashboard
SCREENSHOTS	Dashboard previews
BUSINESS-INSIGHTS	Business interpretation
DOCUMENTATION	Supporting documentation
RAW-DATA	Original dataset
🛠️ Technologies Used
Technology	Purpose
Microsoft Excel	Data cleaning and validation
Power Query	Data transformation
MySQL	SQL analysis
Python	Exploratory data analysis
Pandas	Data manipulation
NumPy	Numerical analysis
Matplotlib	Data visualization
Seaborn	Data visualization
Power BI	Interactive dashboard
DAX	Analytical calculations
GitHub	Project version control and documentation


🎓 Skills Demonstrated
Data Analytics
Data cleaning
Data validation
Exploratory data analysis
Statistical analysis
Business analysis
Data visualization
SQL
Aggregation
Filtering
Joins
CTEs
Subqueries
CASE statements
Window functions
Ranking
Date analysis
Power BI
Data modeling
DAX
KPI development
Interactive dashboards
Dynamic analysis
Top-N analysis
Drill-through
Custom tooltips
Slicers
Data visualization
Data Engineering Concepts
ETL workflow
Data transformation
Data quality
Data validation
Analytical data preparation


🔐 Data Quality Principles

The project follows these principles:

Preserve the original raw dataset.
Do not invent missing transaction identifiers.
Validate dates before analysis.
Investigate negative values before modifying them.
Use business rules before statistical imputation.
Use category-level statistics where appropriate.
Preserve valid original values.
Keep the cleaned dataset consistent across analysis tools.

📈 Final Project Outcome

This project demonstrates a complete data analytics workflow:

CLEAN
  ↓
VALIDATE
  ↓
ANALYZE
  ↓
VISUALIZE
  ↓
INTERPRET
  ↓
RECOMMEND

The final solution transforms raw e-commerce transaction data into a structured analytical dataset and an interactive business intelligence dashboard.
--------------------------------------------------
🚀 Project Status
--------------------------------------------------
Component	                           Status
Raw Dataset                     	✅ Completed
Excel Data Cleaning	              ✅ Completed
MySQL Analysis	                  ✅ Completed
Python Analysis	                  ✅ Completed
Power BI Dashboard	              ✅ Completed
Dashboard Screenshots	            ✅ Completed
Business Insights	                ✅ Completed
GitHub Documentation	            ✅ Completed


👨‍💻 Project Summary

This project demonstrates practical experience in Data Cleaning, SQL, Python, Power BI, DAX, Data Visualization, and Business Analysis.

It showcases how a Data Analyst can take a raw dataset, improve its quality, perform analytical investigation, build an interactive dashboard, and communicate the results in a business-focused manner.

⭐ Final Workflow
RAW DATA
   ↓
EXCEL / POWER QUERY
   ↓
DATA CLEANING
   ↓
MYSQL
   ↓
PYTHON
   ↓
POWER BI
   ↓
BUSINESS INSIGHTS

End-to-End E-commerce Data Analytics Project


