# Excel Data Cleaning

## Overview

The raw e-commerce dataset was cleaned and prepared using Microsoft Excel before being used for SQL analysis, Python analysis, and Power BI reporting.

The objective was to improve data quality, consistency, and analytical readiness while preserving the original business information.

## Data Cleaning Process

The following data-quality issues were identified and handled:

### 1. Missing Values

Missing values were reviewed based on the meaning of each column.

- Missing categorical values such as City, State, Name, Email, and Order Status were handled using `Unknown` where the original value could not be reliably recovered.
- Missing numerical values were calculated or handled based on business rules where possible.
- Missing Transaction IDs were reviewed because they are important identifiers.
- Missing Transaction Dates that could not be reliably recovered were removed because dates are required for time-based analysis.

### 2. Duplicate Transactions

Duplicate Transaction IDs were checked and confirmed duplicate records were removed.

### 3. Negative Values

Invalid negative values were identified in numerical fields.

- Negative Quantity values were corrected where they represented data-entry errors.
- Negative UnitPrice values were corrected using their absolute values after validation.
- Negative DiscountPercent values were corrected where they represented invalid discount values.

### 4. Discount Validation

Discount percentages were checked to ensure they were within the valid business range.

Expected range:

`0% to 100%`

### 5. Transaction Amount Validation

Transaction amounts were validated against the available Quantity, UnitPrice, and Discount information.

A calculated transaction amount was compared with the original TransactionAmount to identify mismatches.

Original values were not changed simply to force a match.

### 6. Text Standardization

Text fields were standardized to remove:

- Leading and trailing spaces
- Inconsistent capitalization
- Inconsistent category names
- Duplicate text representations

Columns reviewed included:

- Customer Name
- City
- State
- Product Category
- Payment Method
- Order Status
- Email

### 7. Date Validation

TransactionDate was checked for:

- Missing dates
- Invalid dates
- Inconsistent date formats
- Unreasonable dates

Valid dates were standardized for analysis.

### 8. Data Type Validation

Columns were assigned appropriate data types.

Examples:

- TransactionID → Text
- TransactionDate → Date
- Quantity → Whole Number
- UnitPrice → Decimal Number
- DiscountPercent → Decimal Number
- TransactionAmount → Decimal Number
- Customer/City/State/Category → Text

## Final Output

The cleaned dataset is stored as:

`Ecommerce_Cleaned.xlsx`

The cleaned data is subsequently used for:

- SQL business analysis
- Python exploratory data analysis
- Power BI dashboard development

## Data Quality Principle

The cleaning process focused on correcting confirmed data-quality issues without inventing information or unnecessarily changing valid source data.
