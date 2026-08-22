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
