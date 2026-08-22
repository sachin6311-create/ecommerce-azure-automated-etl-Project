CREATE DATABASE SALES_PROJECT;

USE SALES_PROJECT;

select * from sales;


--  Q1. Overall Business Performance
-- Calculate: Total Revenue ,Total Transaction , Total Quantity Sold ,Average Transaction Value
-- Insight: What is the overall scale and performance of the business?

select sum(TransactionAmount) as Total_Revenue,
       sum(TransactionAmount) as Total_Transaction,
       sum(Quantity) as Total_Quantity,
       Round(avg(TransactionAmount),2) as Average_Transaction
       from sales;
              
# Q2. Monthly Revenue Trend
# Calculate total revenue for each month and sort chronologically.
# Insight: Which months have the highest and lowest revenue?


SELECT 
    MONTHNAME(STR_TO_DATE(TransactionDate, '%d-%m-%Y')) AS Month,
    SUM(Quantity * UnitPrice) AS total_Revenue
FROM sales
GROUP BY MONTHNAME(STR_TO_DATE(TransactionDate, '%d-%m-%Y'))
ORDER BY MONTHNAME(STR_TO_DATE(TransactionDate, '%d-%m-%Y'));

# Q3. Month-over-Month Revenue Growth
-- Calculate monthly revenue and MoM Revenue Growth %.
-- Insight: Which months experienced the strongest growth or decline?
-- Skills: CTE, LAG(), window functions
       
WITH monthly_revenue as(
    
    select date_format(str_to_date(TransactionDate,'%d-%m-%Y'),'%Y-%m') as month,
    sum(TransactionAmount) as revenue
    from sales
    group by date_format(str_to_date(TransactionDate,'%d-%m-%Y'),'%Y-%m')
),

revenue_Prev_month as(

             select month , revenue ,
             lag(revenue) over(order by month) as prev_month_revenue
             from monthly_revenue
)

select month ,revenue ,
              prev_month_revenue ,
              (revenue - prev_month_revenue)/prev_month_revenue*100 as MoM_growth
              from revenue_Prev_month
              order by month;
              
# Q4. Revenue by Product Category
-- Calculate: Revenue ,Quantity ,Transaction count ,Revenue %  for each ProductCategory.
-- Insight: Which category is the main revenue contributor?

select ProductCategory , sum(Quantity) as Quantity, sum(TransactionAmount) as revenue,
count(*) as Transaction_count , 
ROUND(sum(TransactionAmount)/(select sum(TransactionAmount) from sales)*100,2) as revenue_percent
FROM sales
group by ProductCategory
order by revenue desc;


# Q5. Revenue by City
-- Calculate total revenue, quantity and transactions for every city.
-- Insight: Which cities are the strongest and weakest performers?
-- B. Customer Analysis

select city , sum(TransactionAmount) as total_revenue ,
sum(Quantity) as Total_quantity,
count(*) as transaction_count
from sales
group by city
order by total_revenue desc;


# Q6. Top 10 Customers by Revenue
-- Rank customers based on total revenue.
-- Return: Customer ,Revenue ,Quantity ,Transaction count, Rank
-- Insight: Who are your most valuable customers?
-- Skills: RANK() / DENSE_RANK()

SELECT
    CustomerName,
    Revenue,
    Quantity,
    Transaction_Count,
    rnk AS Customer_Rank
FROM (
    SELECT
        CustomerName,
        SUM(TransactionAmount) AS Revenue,
        SUM(Quantity) AS Quantity,
        COUNT(*) AS Transaction_Count,
        RANK() OVER (
            ORDER BY SUM(TransactionAmount) DESC
        ) AS rnk
    FROM sales
    GROUP BY CustomerName
) t
WHERE rnk <= 10
ORDER BY Customer_Rank;

# Q7. Customer Revenue Contribution
-- Calculate each customer's:
-- Revenue Share % of Total Revenue
-- Insight: How dependent is the business on its highest-value customers?
-- Skills: window aggregate / CTE

With revenue as(
                select CustomerName , sum(TransactionAmount) as Total_revenue
                from sales
                group by CustomerName
),
 
 Share_revenue as(
				 select CustomerName , Total_revenue,
                 round(Total_revenue/(select sum(TransactionAmount) from sales)*100,2) as Revenue_share
                 from revenue
 )
 
 select  CustomerName , Total_revenue,Revenue_share 
 from Share_revenue 
 order by Total_revenue desc;
 

#Q8. Customer Purchase Frequency
-- For each customer calculate:
-- Number of transactions
-- Total quantity
-- Total revenue
-- Average transaction value
-- Insight: Are high-revenue customers frequent buyers or high-value occasional buyers?

SELECT
    CustomerName,
    COUNT(*) AS Number_of_Transactions,
    SUM(Quantity) AS Total_Quantity,
    SUM(TransactionAmount) AS Total_Revenue,
    ROUND(AVG(TransactionAmount), 2) AS Average_Transaction_Value
FROM sales
GROUP BY CustomerName
ORDER BY Total_Revenue DESC;

# Q9. Customer Category Preference
#
# Find the most purchased product category for each customer.
#
# Insight: Which categories are preferred by individual customers?
#
# Skills: ROW_NUMBER() / RANK(), PARTITION BY

    WITH customer_category AS (
    SELECT
        CustomerName,
        ProductCategory,
        SUM(Quantity) AS Total_Quantity
    FROM sales
    GROUP BY CustomerName, ProductCategory
),
category_rank AS (
    SELECT
        CustomerName,
        ProductCategory,
        Total_Quantity,
        ROW_NUMBER() OVER (
            PARTITION BY CustomerName
            ORDER BY Total_Quantity DESC
        ) AS rnk
    FROM customer_category
)
SELECT
    CustomerName,
    ProductCategory AS Preferred_Category,
    Total_Quantity
FROM category_rank
WHERE rnk = 1
ORDER BY CustomerName;


# Q10. Repeat vs One-Time Customers

# Classify customers as:
# One-Time Customer
# Repeat Customer
# based on transaction count.
# Calculate the number and revenue contribution of each group.
# Insight: Is revenue driven mainly by repeat customers?

    WITH customer_summary AS (
    SELECT
        CustomerName,
        COUNT(*) AS Transaction_Count,
        SUM(TransactionAmount) AS Total_Revenue
    FROM sales
    GROUP BY CustomerName
),
customer_type AS (
    SELECT
        CustomerName,
        Transaction_Count,
        Total_Revenue,
        CASE
            WHEN Transaction_Count = 1
                THEN 'One-Time Customer'
            ELSE 'Repeat Customer'
        END AS Customer_Type
    FROM customer_summary
)
SELECT
    Customer_Type,
    COUNT(*) AS Number_of_Customers,
    SUM(Total_Revenue) AS Total_Revenue,
    ROUND(
        SUM(Total_Revenue) /
        SUM(SUM(Total_Revenue)) OVER () * 100,
        2
    ) AS Revenue_Contribution_Percent
FROM customer_type
GROUP BY Customer_Type
ORDER BY Total_Revenue DESC;



# C. Product & Category Analysis
# Q11. Category Ranking
# Rank product categories by revenue.
#
# Return:
#
# Category
# Revenue
# Quantity
# Revenue Rank
#
# Insight: What is the category performance hierarchy?

    SELECT
    ProductCategory AS Category,
    SUM(TransactionAmount) AS Revenue,
    SUM(Quantity) AS Quantity,
    RANK() OVER (
        ORDER BY SUM(TransactionAmount) DESC
    ) AS Revenue_Rank
FROM sales
GROUP BY ProductCategory
ORDER BY Revenue_Rank;

# Q12. Category Revenue Share
#
# Calculate each category's percentage contribution to total revenue.
#
# Insight: Is revenue concentrated in one category or distributed across categories?

    WITH category_revenue AS (
    SELECT
        ProductCategory AS Category,
        SUM(TransactionAmount) AS Revenue
    FROM sales
    GROUP BY ProductCategory
)
SELECT
    Category,
    Revenue,
    ROUND(
        Revenue / SUM(Revenue) OVER () * 100,
        2
    ) AS Revenue_Share_Percent
FROM category_revenue
ORDER BY Revenue DESC;

# Q13. Best Category in Each City
#
# Find the highest-revenue product category within every city.
#
# Example:
#
# Pune       → Electronics
# Mumbai     → Home
# Delhi      → Electronics
#
# Skills: PARTITION BY, RANK() / ROW_NUMBER()

    WITH city_category AS (
    SELECT
        City,
        ProductCategory,
        SUM(TransactionAmount) AS Revenue
    FROM sales
    GROUP BY City, ProductCategory
),
category_rank AS (
    SELECT
        City,
        ProductCategory,
        Revenue,
        ROW_NUMBER() OVER (
            PARTITION BY City
            ORDER BY Revenue DESC
        ) AS rnk
    FROM city_category
)
SELECT
    City,
    ProductCategory,
    Revenue
FROM category_rank
WHERE rnk = 1
ORDER BY City;

# Q14. City × Category Performance
#
# Create a summary showing:
#
# City | Product Category | Revenue | Quantity | Transactions
#
# Insight: Which city-category combinations are the strongest?

    SELECT
    City,
    ProductCategory,
    SUM(TransactionAmount) AS Revenue,
    SUM(Quantity) AS Quantity,
    COUNT(*) AS Transactions
FROM sales
GROUP BY City, ProductCategory
ORDER BY Revenue DESC;


# D. Transaction & Operational Analysis
# Q15. Payment Method Analysis
#
# Calculate for every payment method:
#
# Transactions
# Revenue
# Quantity
# Average transaction value
# Revenue %
#
# Insight: Which payment methods are most important to the business?

    select PaymentMode , count(*) as transactions , sum(TransactionAmount) as revenue,
           sum(sales.Quantity) as Total_quantity , avg(TransactionAmount) as Average_transaction_value,
           round(sum(sales.TransactionAmount)/(select sum(TransactionAmount) from sales)*100,2) as Revenue_per
    from sales
    group by PaymentMode
    order by revenue desc;



# Q16. Order/Transaction Status Analysis
# Calculate revenue and transaction count by status.
# For example:
# Completed
# Cancelled
# Returned
# Pending
# Insight: How much business value is affected by non-completed transactions?

    SELECT
    OrderStatus,
    COUNT(*) AS Transactions,
    SUM(TransactionAmount) AS Revenue,
    SUM(Quantity) AS Quantity
FROM sales
GROUP BY OrderStatus
ORDER BY Revenue DESC;



# Q17. Cancellation Rate
# Calculate:
# Cancellation Rate %
# overall and by:
# City
# Product Category
# Insight: Which locations/categories have unusually high cancellation rates

SELECT
    COUNT(*) AS Total_Transactions,
    SUM(CASE WHEN OrderStatus = 'Cancelled' THEN 1 ELSE 0 END) AS Cancelled_Transactions,
    ROUND(
        SUM(CASE WHEN OrderStatus = 'Cancelled' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS Overall_Cancellation_Rate_Percent
FROM sales;

-- 2. Cancellation Rate by City
SELECT
    City,
    COUNT(*) AS Total_Transactions,
    SUM(CASE WHEN OrderStatus = 'Cancelled' THEN 1 ELSE 0 END) AS Cancelled_Transactions,
    ROUND(
        SUM(CASE WHEN OrderStatus = 'Cancelled' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS Cancellation_Rate_Percent
FROM sales
GROUP BY City
ORDER BY Cancellation_Rate_Percent DESC;


-- 3. Cancellation Rate by Product Category
SELECT
    ProductCategory,
    COUNT(*) AS Total_Transactions,
    SUM(CASE WHEN OrderStatus = 'Cancelled' THEN 1 ELSE 0 END) AS Cancelled_Transactions,
    ROUND(
        SUM(CASE WHEN OrderStatus = 'Cancelled' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS Cancellation_Rate_Percent
FROM sales
GROUP BY ProductCategory
ORDER BY Cancellation_Rate_Percent DESC;


-- 4. Cancellation Rate by City & Product Category (Combined breakdown)
SELECT
    City,
    ProductCategory,
    COUNT(*) AS Total_Transactions,
    SUM(CASE WHEN OrderStatus = 'Cancelled' THEN 1 ELSE 0 END) AS Cancelled_Transactions,
    ROUND(
        SUM(CASE WHEN OrderStatus = 'Cancelled' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS Cancellation_Rate_Percent
FROM sales
GROUP BY City, ProductCategory
ORDER BY Cancellation_Rate_Percent DESC;


# Q18. Discount vs Revenue Analysis
# Analyze the relationship between discount levels and revenue.
# Group discounts into bands such as:
# 0%
# 1–10%
# 11–20%
# 21–30%
# 30%+
# Calculate:
# Transactions
# Revenue
# Average transaction value
# Insight: Are higher discounts associated with higher sales?


# Q18. Discount vs Revenue Analysis
# Analyze the relationship between discount levels and revenue.
# Group discounts into bands such as:
# 0%
# 1–10%
# 11–20%
# 21–30%
# 30%+
# Calculate:
# Transactions
# Revenue
# Average transaction value
# Insight: Are higher discounts associated with higher sales?

WITH discount_cat AS (
    SELECT
        TransactionAmount,
        CASE
            WHEN DiscountPercent = 0 THEN '0%'
            WHEN DiscountPercent BETWEEN 1 AND 10 THEN '1-10%'
            WHEN DiscountPercent BETWEEN 11 AND 20 THEN '11-20%'
            WHEN DiscountPercent BETWEEN 21 AND 30 THEN '21-30%'
            ELSE '30%+'
        END AS CATEGORY_DIS
    FROM sales
)
SELECT
    CATEGORY_DIS,
    COUNT(*) AS Transactions,
    SUM(TransactionAmount) AS Revenue,
    ROUND(AVG(TransactionAmount), 2) AS AVG_TRAN_VALUE
FROM discount_cat
GROUP BY CATEGORY_DIS
ORDER BY
    CASE CATEGORY_DIS
        WHEN '0%' THEN 1
        WHEN '1-10%' THEN 2
        WHEN '11-20%' THEN 3
        WHEN '21-30%' THEN 4
        ELSE 5
    END;

# E. Advanced Business Analysis
# Q19. Top 3 Customers in Every City
# Find the top 3 customers by revenue within each city.
# Return:
# City
# Customer
# Revenue
# Rank
# Insight: Who drives revenue in each geographic market?
# Skills: RANK() OVER(PARTITION BY...)

SELECT city , CustomerName AS customer , Revenue, RNK
FROM (

SELECT city , CustomerName , SUM(TransactionAmount) AS Revenue,
       RANK() over (PARTITION BY CITY ORDER BY SUM(TransactionAmount) DESC ) AS RNK
FROM sales
GROUP BY city , CustomerName) t
WHERE RNK <= 3
ORDER BY City, RNK;


# Q20. Revenue Concentration Analysis
# Calculate how much revenue comes from:
# Top 5 customers
# Top 10 customers
# Top 20% of customers
# Compare each against total revenue.
# Insight: Is the business highly dependent on a small number of customers?


WITH customer_revenue AS (
    -- Step 1: Get total revenue per customer
    SELECT
        CustomerName,
        SUM(TransactionAmount) AS Total_Revenue
    FROM sales
    GROUP BY CustomerName
),
ranked_customers AS (
    -- Step 2: Assign a rank and row number, and count total unique customers
    SELECT
        CustomerName,
        Total_Revenue,
        ROW_NUMBER() OVER (ORDER BY Total_Revenue DESC) as customer_rnk,
        COUNT(*) OVER () as total_customer_count,
        SUM(Total_Revenue) OVER () as grand_total_revenue
    FROM customer_revenue
),
top_percentage_threshold AS (
    -- Step 3: Determine how many customers make up the top 20%
    SELECT
        CEIL(total_customer_count * 0.20) as top_20_count
    FROM ranked_customers
    LIMIT 1
)
-- Step 4: Calculate revenue metrics and percentages for Top 5, Top 10, and Top 20%
SELECT
    (SELECT SUM(Total_Revenue) FROM ranked_customers WHERE customer_rnk <= 5) AS Top_5_Revenue,
    ROUND(
        (SELECT SUM(Total_Revenue) FROM ranked_customers WHERE customer_rnk <= 5) * 100.0 /
        MAX(grand_total_revenue), 2
    ) AS Top_5_Revenue_Percent,

    (SELECT SUM(Total_Revenue) FROM ranked_customers WHERE customer_rnk <= 10) AS Top_10_Revenue,
    ROUND(
        (SELECT SUM(Total_Revenue) FROM ranked_customers WHERE customer_rnk <= 10) * 100.0 /
        MAX(grand_total_revenue), 2
    ) AS Top_10_Revenue_Percent,

    (SELECT SUM(Total_Revenue) FROM ranked_customers WHERE customer_rnk <= (SELECT top_20_count FROM top_percentage_threshold)) AS Top_20_Percent_Customers_Revenue,
    ROUND(
        (SELECT SUM(Total_Revenue) FROM ranked_customers WHERE customer_rnk <= (SELECT top_20_count FROM top_percentage_threshold)) * 100.0 /
        MAX(grand_total_revenue), 2
    ) AS Top_20_Percent_Revenue_Percent,

    MAX(grand_total_revenue) AS Total_Revenue
FROM ranked_customers;


























