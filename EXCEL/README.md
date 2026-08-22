# Excel Data Cleaning

## Overview

This section documents the data cleaning and preparation process performed on the raw e-commerce transaction dataset using **Microsoft Excel and Power Query**.

The objective was to transform the raw dataset into a clean, consistent, and analysis-ready dataset for subsequent:

- SQL analysis
- Python analysis
- Power BI dashboard development

The original raw dataset was preserved separately so that the cleaning process could be reproduced and reviewed.

---

## Tools Used

- Microsoft Excel
- Power Query
- Excel Filters
- Excel Go To Special
- Excel formulas
- Excel PivotTable
- Power Query Transform and Format functions

---

## Dataset

### Raw Dataset

The project started with a raw e-commerce transaction dataset containing customer, transaction, product, geographic, payment, quantity, pricing, discount, and order-status information.

### Main Business Columns

The cleaned dataset contains the following business fields:

- `TransactionID`
- `TransactionDate`
- `CustomerName`
- `CustomerEmail`
- `City`
- `State`
- `ProductCategory`
- `PaymentMode`
- `Quantity`
- `UnitPrice`
- `DiscountPercent`
- `TransactionAmount`
- `OrderStatus`

The final cleaned dataset does not include temporary analysis/helper columns.

---

# Data Cleaning Process

## 1. Initial Data Inspection

The raw dataset was first inspected to identify:

- Missing values
- Blank records
- Duplicate transaction IDs
- Incorrect data types
- Negative numerical values
- Invalid dates
- Inconsistent text values
- Formatting inconsistencies
- Numerical errors

Excel filters and Power Query profiling were used to identify data-quality problems.

---

# 2. Data Type Correction

Data types were reviewed and corrected according to the meaning of each column.

### Text Columns

The following fields were treated as text:

- `TransactionID`
- `CustomerName`
- `CustomerEmail`
- `City`
- `State`
- `ProductCategory`
- `PaymentMode`
- `OrderStatus`

### Numerical Columns

The following fields were treated as numerical:

- `Quantity`
- `UnitPrice`
- `DiscountPercent`
- `TransactionAmount`

### Date Column

`TransactionDate` was converted to a proper Date data type after resolving invalid and mixed-format date values.

Correct data types were important for subsequent SQL, Python, and Power BI analysis.

---

# 3. Missing Value Handling

Missing values were not handled using one single rule.

Each column was evaluated according to its business meaning.

## TransactionID

`TransactionID` is a critical identifier.

Missing transaction IDs were investigated first. Records where the transaction ID could not be reliably recovered were removed rather than assigning artificial IDs.

The following values were not used as replacement IDs:

- `0`
- `Unknown`
- Random numbers
- Random text

This prevented duplicate or misleading transaction identifiers.

---

## TransactionDate

Missing and invalid transaction dates were investigated.

Dates that could be reliably corrected were standardized.

Dates that could not be reliably recovered were treated as missing and excluded because transaction dates are important for time-based sales analysis.

The following were not used as replacement dates:

- Today's date
- Random dates
- Average dates

---

## City and State

Missing `City` and `State` values were checked for possible recovery using available customer information.

Duplicate customer records were checked using:

- `CustomerEmail`
- `CustomerName`

No reliable duplicate customer information was available for recovering the missing geographic values.

Therefore, unrecoverable values were replaced with:

`Unknown`

This avoided incorrectly assigning the most common city or state to customers.

---

## Quantity

Missing `Quantity` values were investigated to determine whether they could be reliably calculated from other transaction fields.

The relationship between:

`TransactionAmount`

`UnitPrice`

and

`DiscountPercent`

was tested.

The calculated values did not consistently match the source transaction amounts.

Therefore, Quantity was not blindly calculated from TransactionAmount.

For the remaining missing Quantity values, median-based imputation was used where appropriate.

The calculated overall median Quantity was `2.5`.

Because Quantity represents whole units, the imputed value was rounded to:

`3`

Only missing Quantity values were replaced; existing valid Quantity values were preserved.

---

## UnitPrice

Missing UnitPrice values were handled using a category-based approach.

Because different product categories can have different price distributions, category-wise median imputation was preferred over using one overall median.

The process was:

```text
Missing UnitPrice
        ↓
Identify ProductCategory
        ↓
Calculate category median UnitPrice
        ↓
Use corresponding category median


DiscountPercent

Missing discount values were reviewed according to the business meaning of the field.

Where a blank represented no discount, the missing value was replaced with:

0

Discount values were also checked for invalid ranges.

The expected business range was:

0% to 100%

Negative and invalid discount values were reviewed and corrected where they represented data-entry errors.

TransactionAmount

Missing TransactionAmount values were investigated.

A direct calculation using:

Quantity × UnitPrice × (1 - DiscountPercent / 100)

was tested against the source data.

Because this calculation did not consistently match the source transaction amounts, the formula was not used blindly to reconstruct every missing value.

For missing TransactionAmount values that could not be reliably recovered, category-level median imputation was used where appropriate.

The category-level median approach was preferred because transaction values can differ substantially between product categories.

4. Negative Value Handling

Negative numerical values were reviewed individually instead of applying the same rule to every column.

UnitPrice

Negative UnitPrice values were identified as invalid for normal sales transactions.

Where confirmed as data-entry errors, negative prices were converted to their absolute values.

Example:

-5000 → 5000
-12000 → 12000

The ABS() approach was used rather than replacing the price with a statistical estimate.

Quantity

Negative Quantity values were reviewed and corrected where they represented data-entry errors.

Quantity was expected to represent the number of units sold.

DiscountPercent

Negative discount percentages were identified as invalid values for normal sales transactions.

Confirmed erroneous negative values were corrected.

Discount percentages were also checked to ensure that values did not exceed 100%.

TransactionAmount

Negative TransactionAmount values were not automatically converted to positive values.

Negative transaction amounts were investigated against:

Quantity
UnitPrice
DiscountPercent
OrderStatus

This was important because negative amounts can potentially represent refunds or returns.

Records containing negative transaction amounts that were inconsistent with the available transaction information and could not be reliably corrected were excluded from the analytical dataset rather than simply applying ABS().

This prevented artificial revenue values from being created.

5. Duplicate Transaction Check

TransactionID was checked for duplicate values.

Duplicate transactions were investigated before removal.

Confirmed duplicate records were removed.

The purpose was to prevent:

Double-counting revenue
Incorrect transaction counts
Inflated product sales
Incorrect customer analysis
6. Text Cleaning and Standardization

Text-based columns were cleaned using Power Query.

The following Power Query transformations were applied using:

Transform → Format

Trim

Leading and trailing spaces were removed.

Example:

"  Mumbai  "

became:

"Mumbai"
Clean

Non-printing and unwanted characters were removed using the Clean transformation.

Standardization

Text values were standardized to maintain consistent representations.

The cleaning was applied to relevant text columns, including:

TransactionID
CustomerName
CustomerEmail
City
State
ProductCategory
PaymentMode
OrderStatus

This helped eliminate:

Leading spaces
Trailing spaces
Unwanted characters
Inconsistent text representations
Unnecessary formatting differences
7. Date Validation

The TransactionDate column was carefully validated.

The dataset contained date values with inconsistent formats.

Examples included formats similar to:

15-10-2025
19-06-2025
04-26-2025

These were reviewed and standardized before converting the column to the Date data type.

Invalid Dates

Invalid dates were investigated individually.

Examples of invalid dates include:

31-02-2025
45-13-2025
00-00-2025

Dates that could be reliably corrected were corrected.

Dates that could not be reliably determined were treated as missing and excluded from the final analytical dataset.

Random dates were not assigned.

8. Blank Row Handling

Completely blank or invalid transaction rows were identified and removed.

Special attention was given to records where:

TransactionID was blank
TransactionDate was blank
Customer information was blank
Product information was blank
Numerical transaction fields were blank

Only genuine transaction records were retained.

9. Numerical Validation

The following numerical fields were checked after cleaning:

Quantity
UnitPrice
DiscountPercent
TransactionAmount

Validation included checking for:

Blank values
Negative values
Errors
Invalid ranges
Unexpected values
Incorrect data types
10. Category-Based Statistical Imputation

Where statistical imputation was required, the business category was considered.

For example:

ProductCategory
        ↓
Calculate median
        ↓
Use median to fill missing numerical value

Category-based median imputation was preferred over overall mean/average when the numerical variable could differ significantly between product categories.

Median was preferred over mean because extreme values can significantly affect the mean.

11. Final Data Quality Check

After cleaning, the dataset was checked again for:

Missing TransactionIDs
Duplicate TransactionIDs
Invalid dates
Date errors
Negative UnitPrice values
Negative Quantity values
Invalid DiscountPercent values
Negative/invalid TransactionAmount values
Text inconsistencies
Remaining blank records
Incorrect data types

The final dataset was reviewed to ensure that it was suitable for downstream analysis.

Data Cleaning Principles

The following principles were followed throughout the cleaning process:

Do not replace unknown values with invented information.
Do not automatically replace all missing numerical values with zero.
Use business rules before statistical imputation.
Prefer category-level median when appropriate.
Do not automatically convert negative revenue to positive.
Preserve valid original values.
Do not create artificial TransactionIDs.
Do not use random dates for missing dates.
Investigate anomalies before deleting records.
Keep the raw dataset unchanged for reproducibility.
Final Output

The cleaned dataset produced from the Excel/Power Query process is used as the foundation for the remaining analytics workflow.

Raw E-commerce Dataset
        ↓
Excel / Power Query Cleaning
        ↓
Cleaned E-commerce Dataset
        ↓
SQL Analysis
        ↓
Python Analysis
        ↓
Power BI Dashboard
        ↓
Business Insights
Files
Raw Data

Stored separately in the project Data folder.

Cleaned Data

Ecommerce_Cleaned.xlsx

This file contains the cleaned business data and does not include temporary calculation or validation columns used during the cleaning process.

Outcome

The Excel cleaning stage transformed the raw e-commerce dataset into a more reliable and analysis-ready dataset.

The cleaned data is subsequently used for:

SQL business analysis
Python exploratory data analysis
Power BI dashboard development
Business insight generation

This ensures that the same cleaned dataset is used consistently across the different analytical tools in the project.


### Your `Excel` folder should now be

```text
Excel/
│
├── README.md
└── Ecommerce_Cleaned.xlsx

This README is detailed enough for a portfolio/recruiter review and accurately describes your actual cleaning workflow.

give me complete readme for excel

Yes. Below is the complete final README.md for your Excel cleaning folder. It is written for your actual e-commerce project and does not include Azure ETL or the temporary helper columns.

Copy everything below into:

Excel/README.md
# Excel Data Cleaning

## Overview

This folder contains the Excel-based data cleaning stage of the E-commerce Analytics Project.

The raw e-commerce transaction dataset was cleaned and prepared using **Microsoft Excel and Power Query**.

The purpose of this stage was to improve data quality, consistency, and reliability before using the dataset for:

- SQL analysis
- Python analysis
- Power BI dashboard development
- Business insights

The original raw dataset was preserved separately so that the cleaning process could be reviewed and reproduced.

---

# Tools Used

- Microsoft Excel
- Power Query
- Excel Filters
- Go To Special
- Excel formulas
- PivotTables
- Power Query Transform tools
- Power Query Format tools

---

# Dataset Structure

The cleaned dataset contains the original business fields required for analysis.

### Transaction Information

- `TransactionID`
- `TransactionDate`
- `OrderStatus`

### Customer Information

- `CustomerName`
- `CustomerEmail`

### Geographic Information

- `City`
- `State`

### Product Information

- `ProductCategory`

### Payment Information

- `PaymentMode`

### Sales and Pricing Information

- `Quantity`
- `UnitPrice`
- `DiscountPercent`
- `TransactionAmount`

Temporary calculation and validation columns were not included in the final cleaned dataset.

---

# Data Cleaning Workflow

The following workflow was used:

```text
Raw E-commerce Data
        ↓
Initial Data Inspection
        ↓
Data Type Correction
        ↓
Missing Value Handling
        ↓
Duplicate Check
        ↓
Negative Value Handling
        ↓
Numerical Validation
        ↓
Text Cleaning
        ↓
Text Standardization
        ↓
Date Validation
        ↓
Final Data Quality Check
        ↓
Cleaned E-commerce Dataset
1. Initial Data Inspection

The raw dataset was first inspected to identify potential data-quality problems.

The following issues were checked:

Missing values
Blank records
Duplicate TransactionIDs
Incorrect data types
Negative numerical values
Invalid dates
Inconsistent text values
Extra spaces
Unwanted characters
Invalid numerical values
Inconsistent categorical values

Excel filters and Power Query were used to identify problematic records.

2. Data Type Correction

The data types were reviewed according to the business meaning of each field.

Text Columns

The following columns were treated as text:

TransactionID
CustomerName
CustomerEmail
City
State
ProductCategory
PaymentMode
OrderStatus
Numerical Columns

The following columns were treated as numerical:

Quantity
UnitPrice
DiscountPercent
TransactionAmount
Date Column
TransactionDate

was converted to the proper Date data type after resolving formatting and invalid-date issues.

Correct data types were important for accurate calculations, filtering, SQL analysis, Python analysis, and Power BI reporting.

3. Missing Value Handling

Missing values were handled according to the business meaning of each column.

A single replacement method was not applied to every column.

3.1 TransactionID

TransactionID is a critical transaction-level identifier.

Blank or null TransactionIDs were investigated.

If a TransactionID could not be reliably recovered, the affected transaction was removed rather than assigning an artificial identifier.

The following values were not used as replacement IDs:

0
Unknown
Random numbers
Random text

This prevented duplicate or misleading transaction identifiers.

3.2 TransactionDate

Missing and invalid transaction dates were investigated.

If a date could be reliably corrected, it was corrected.

If the date could not be reliably recovered, the transaction was excluded from the final analytical dataset because TransactionDate is important for time-based sales analysis.

The following were not used:

Today's date
Random date
Average date
3.3 City

Missing City values were checked for possible recovery using available customer information.

CustomerEmail and CustomerName were checked for duplicate customer records that could provide a reliable City value.

No reliable duplicate customer information was available for the affected records.

Therefore, unrecoverable City values were replaced with:

Unknown

This prevented incorrect geographic information from being introduced.

3.4 State

Missing State values were handled using the same approach as City.

Customer information was checked for possible recovery.

Where the State could not be reliably recovered, it was replaced with:

Unknown

The most common State was not automatically assigned because doing so could introduce incorrect geographic information.

3.5 Quantity

Missing Quantity values were investigated to determine whether they could be reliably calculated.

The relationship between:

TransactionAmount
UnitPrice
DiscountPercent

was tested.

A calculation based on these fields did not consistently match the transaction amounts in the source dataset.

Therefore, Quantity was not blindly calculated from TransactionAmount.

For remaining missing Quantity values, median-based imputation was used where appropriate.

The calculated median Quantity was:

2.5

Since Quantity represents whole units, the imputed value was rounded to:

3

Only missing Quantity values were replaced. Existing valid Quantity values were preserved.

3.6 UnitPrice

Missing UnitPrice values were handled using a category-based median approach.

Because different product categories can have significantly different price distributions, category-level median was preferred over using one overall median.

The process was:

Missing UnitPrice
        ↓
Identify ProductCategory
        ↓
Calculate category median
        ↓
Fill missing UnitPrice

Existing valid UnitPrice values were not changed.

Category-based median was preferred because it provides a more representative estimate when prices differ between product categories.

3.7 DiscountPercent

Missing DiscountPercent values were reviewed based on the business meaning of the field.

Where a blank discount represented no discount, the value was replaced with:

0

Discount values were also checked for invalid values.

The expected range for a standard sales discount was:

0% to 100%

Negative discount percentages were identified as invalid and corrected where they represented data-entry errors.

3.8 TransactionAmount

Missing TransactionAmount values were investigated.

A direct calculation using:

Quantity × UnitPrice × (1 - DiscountPercent / 100)

was tested against the original transaction amounts.

The calculated results did not consistently match the source TransactionAmount values.

Therefore, the formula was not blindly used to reconstruct transaction amounts.

Where appropriate, missing TransactionAmount values were handled using category-level median imputation.

Category-level median was preferred because transaction values can vary significantly between product categories.

4. Duplicate Transaction Check

TransactionID was checked for duplicate values.

Duplicate records were investigated before removal.

Confirmed duplicate transactions were removed.

This prevented:

Double-counting transactions
Inflated revenue
Incorrect transaction counts
Incorrect customer analysis
Incorrect product analysis
5. Negative Value Handling

Negative numerical values were reviewed individually.

Different numerical columns can have different business meanings, so the same correction was not applied to every column.

5.1 Negative UnitPrice

Negative UnitPrice values were identified as invalid for normal sales transactions.

Where confirmed as data-entry errors, negative prices were converted to their absolute values.

Example:

-5000  → 5000
-12000 → 12000
-30000 → 30000

The ABS() approach was used rather than replacing the value with a statistical estimate.

5.2 Negative Quantity

Negative Quantity values were reviewed.

For normal sales transactions, Quantity should represent the number of units sold.

Confirmed negative Quantity values that represented data-entry errors were corrected.

5.3 Negative DiscountPercent

Negative discount percentages were treated as invalid for standard sales transactions.

Confirmed erroneous negative discount values were corrected.

Discount values were also checked to ensure they remained within the expected:

0% to 100%

range.

5.4 Negative TransactionAmount

Negative TransactionAmount values were not automatically converted to positive values.

They were investigated against:

Quantity
UnitPrice
DiscountPercent
OrderStatus

This was important because negative transaction amounts can potentially represent returns, refunds, or reversals.

Where negative TransactionAmount values were inconsistent with the available transaction information and could not be reliably corrected, the affected records were excluded rather than applying ABS().

This prevented artificial revenue values from being created.

6. Text Cleaning

Text-based columns were cleaned using Power Query.

The following transformations were applied using:

Transform → Format
6.1 Trim

Leading and trailing spaces were removed using Trim.

Example:

"  Mumbai  "

became:

"Mumbai"

This prevented visually identical values from being treated as different categories.

6.2 Clean

The Clean transformation was used to remove non-printing and unwanted characters from text values.

This improved consistency and reduced hidden-character problems.

6.3 Text Standardization

Text values were standardized to maintain consistent representations.

The following fields were reviewed:

TransactionID
CustomerName
CustomerEmail
City
State
ProductCategory
PaymentMode
OrderStatus

The cleaning process addressed:

Leading spaces
Trailing spaces
Unwanted characters
Inconsistent capitalization
Inconsistent text representations
Formatting inconsistencies
7. Customer Email Cleaning

CustomerEmail values were reviewed as text.

The cleaning process focused on:

Removing unnecessary spaces
Removing unwanted characters where applicable
Maintaining consistent text formatting
Preserving valid email information

Missing emails were not replaced with invented email addresses.

8. City and State Standardization

City and State values were standardized after applying Trim and Clean transformations.

Examples of inconsistent representations such as:

Mumbai
mumbai
MUMBAI
 Mumbai

were standardized to a consistent representation.

The same approach was applied to State values.

9. Product Category Standardization

ProductCategory values were reviewed for inconsistent representations.

Examples such as:

Electronics
electronics
ELECTRONICS

were standardized.

Missing or unrecoverable categories were represented as:

Unknown

where appropriate.

10. Payment Mode Standardization

PaymentMode was reviewed for inconsistent text representations.

Values were standardized so that the same payment method was represented consistently.

Examples of possible formatting differences included:

UPI
upi
UPI 

These were standardized into a consistent value.

11. Order Status Standardization

OrderStatus was reviewed and standardized.

Values were checked for:

Different capitalization
Leading/trailing spaces
Unwanted characters
Inconsistent representations

This ensured that statuses could be accurately grouped during SQL and Power BI analysis.

12. Date Validation

TransactionDate required additional validation because the raw data contained inconsistent date formats.

Examples included values similar to:

15-10-2025
19-06-2025
04-26-2025

These formats were reviewed and standardized before converting the column to the Date data type.

Invalid Dates

Invalid dates were identified and investigated.

Examples of invalid dates include:

31-02-2025
45-13-2025
00-00-2025

If the intended date could be reliably determined, the value was corrected.

If it could not be reliably determined, the value was treated as missing and the affected transaction was excluded where necessary.

Random dates were never assigned.

13. Blank Row Handling

Completely blank or invalid rows were identified during the cleaning process.

Rows containing no meaningful transaction information were removed.

Particular attention was given to rows where:

TransactionID was blank
TransactionDate was blank
Customer information was blank
Product information was blank
Numerical transaction information was blank

Only meaningful transaction records were retained.

14. Numerical Data Validation

After cleaning, all numerical columns were reviewed.

The following columns were validated:

Quantity
UnitPrice
DiscountPercent
TransactionAmount

Checks included:

Blank values
Negative values
Error values
Invalid ranges
Unexpected values
Incorrect data types
15. Statistical Imputation Strategy

Statistical methods were used only when direct recovery was not possible and when imputation was appropriate.

The following principle was followed:

Can the value be reliably recovered?
        ↓
       YES
        ↓
Recover the value
        ↓
       NO
        ↓
Does the field have a valid business default?
        ↓
       YES
        ↓
Use business default
        ↓
       NO
        ↓
Use appropriate statistical imputation

Median was preferred over mean where numerical values contained potential outliers.

Category-level median was preferred over overall median when the numerical variable was expected to differ between product categories.

16. Final Data Quality Check

After all transformations, the cleaned dataset was checked again.

The following checks were performed:

TransactionID
No missing critical IDs
No confirmed duplicate IDs
TransactionDate
Correct Date data type
No unresolved date errors
Invalid dates handled
Unrecoverable dates removed where necessary
Quantity
No inappropriate negative values
Missing values handled
Whole-number quantities maintained
UnitPrice
Negative values corrected where confirmed as errors
Missing values handled
Error values reviewed
Appropriate numerical data type applied
DiscountPercent
Missing values handled
Negative values corrected
Values checked against the 0–100% range
TransactionAmount
Missing values handled
Negative values investigated
Invalid values reviewed
Numerical data type confirmed
Text Columns
Trim applied
Clean applied
Values standardized
Unrecoverable geographic values represented as Unknown
17. Data Cleaning Rules Summary
Column	Cleaning Rule
TransactionID	Recover if possible; otherwise remove invalid transaction
TransactionDate	Standardize and validate; remove unrecoverable dates
CustomerName	Trim, Clean, standardize
CustomerEmail	Trim, Clean, validate formatting
City	Standardize; unrecoverable missing values → Unknown
State	Standardize; unrecoverable missing values → Unknown
ProductCategory	Standardize; unrecoverable missing values → Unknown
PaymentMode	Standardize text
Quantity	Validate; median-based imputation where appropriate
UnitPrice	Category-wise median for missing values; correct confirmed negative errors
DiscountPercent	Missing → 0 where blank means no discount; validate 0–100%
TransactionAmount	Recover/impute where appropriate; investigate negative values
OrderStatus	Trim, Clean, standardize
18. Data Quality Principles

The following principles were followed during the cleaning process:

Do not invent missing information.
Do not replace every missing numerical value with zero.
Use business rules before statistical imputation.
Prefer category-level median when appropriate.
Do not automatically convert negative transaction amounts to positive values.
Preserve valid original values.
Do not create artificial TransactionIDs.
Do not assign random dates to missing dates.
Investigate anomalies before removing records.
Keep the raw dataset unchanged.
Use the same cleaned dataset consistently for downstream analysis.
19. Final Dataset

The final cleaned dataset is used as the common data source for the remaining stages of the project.

Raw Dataset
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

The final cleaned dataset contains the original business columns and does not include temporary calculation or validation columns.

20. Project Files

The Excel folder contains:

Excel/
│
├── README.md
└── Ecommerce_Cleaned.xlsx
README.md

This document describes the complete Excel/Power Query cleaning methodology.

Ecommerce_Cleaned.xlsx

The final cleaned e-commerce dataset produced after the data-quality and transformation process.

21. Outcome

The Excel and Power Query stage transformed the raw e-commerce transaction data into a cleaner and more consistent dataset suitable for analytical use.

The cleaned dataset provides a reliable foundation for:

SQL business analysis
Python exploratory data analysis
Power BI dashboard development
Customer analysis
Product analysis
Sales analysis
Geographic analysis
Payment analysis
Order-status analysis
Business insight generation

The same cleaned dataset is used throughout the project to maintain consistency between different analytical tools.

Project Workflow
                    E-COMMERCE ANALYTICS PROJECT

                           Raw Data
                              │
                              ▼
                    Excel / Power Query
                              │
                 ┌────────────┴────────────┐
                 │                         │
          Data Cleaning              Data Validation
                 │                         │
                 └────────────┬────────────┘
                              │
                              ▼
                       Cleaned Dataset
                              │
              ┌───────────────┼───────────────┐
              │               │               │
              ▼               ▼               ▼
             SQL           Python         Power BI
              │               │               │
              └───────────────┼───────────────┘
                              │
                              ▼
                       Business Insights
Final Status

Excel Data Cleaning: Completed

The cleaned dataset is ready for the next stages of the E-commerce Analytics Project.


### GitHub folder

Your folder should now be:

```text
Excel/
├── README.md
└── Ecommerce_Cleaned.xlsx

This is the final Excel README I recommend using. It accurately separates data cleaning from the later SQL, Python, and Power BI analysis and doesn't claim that you used the Azure ETL pipeline in this version of the project.
