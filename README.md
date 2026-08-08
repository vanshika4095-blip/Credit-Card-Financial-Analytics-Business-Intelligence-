<<<<<<< HEAD
# Credit Card Financial Analytics & Business Intelligence

## Project Overview

This project analyzes credit card customer, card, and transaction data to generate
business insights related to customer behavior, transaction performance,
card utilization, revenue, and portfolio trends.

The project follows an end-to-end analytics workflow:

Raw Data → Data Quality Analysis → Data Cleaning → SQL Analysis → Power BI Dashboard → Business Insights

The objective is not only to analyze the data, but also to understand how data
can support business decisions, performance monitoring, risk identification,
and process improvement.

---

## Business Objective

The main objective of this project is to answer business questions such as:

- Which customer segments contribute the most transaction value?
- Which card types generate the highest transaction volume and revenue?
- How does transaction performance change over time?
- Which merchant categories contribute the most spending?
- What is the activation status of the card portfolio?
- Which customer segments have higher transaction activity?
- How do credit limits relate to customer and transaction behavior?
- Are there any unusual patterns or potential areas of business risk?
- What actions could improve customer engagement and portfolio performance?

The final analysis will convert these findings into actionable business
recommendations.

---

## Dataset

The project uses three relational datasets:

### 1. Customers

Contains customer-level information such as:

- customer_id
- age
- annual_income
- customer_segment
- employment_type

### 2. Cards

Contains card-level information such as:

- card_id
- customer_id
- card_type
- credit_limit
- activation_status

### 3. Transactions

Contains transaction-level information such as:

- transaction_id
- card_id
- transaction_date
- amount
- merchant_category

### Data Relationships

The datasets follow a relational structure:

Customers
    |
    | customer_id
    ↓
Cards
    |
    | card_id
    ↓
Transactions

One customer can have multiple cards, and one card can have multiple
transactions.

---

## Project Workflow

### Phase 1 — Data Quality Analysis

Initial analysis was performed to understand:

- Dataset dimensions
- Column names and data types
- Missing values
- Duplicate records
- Numerical distributions
- Categorical distributions
- Potential data-quality issues

Notebook:

`notebooks/01_data_quality_analysis.ipynb`

---

### Phase 2 — Data Cleaning

The transaction data was cleaned and validated using Python and Pandas.

Tasks performed include:

- Duplicate detection and removal
- Missing-value analysis
- Date conversion
- Date validation
- Transaction amount validation
- Customer data validation
- Card data validation
- Categorical data validation
- Relationship validation
- Feature engineering for time-based analysis

Notebook:

`notebooks/02_data_cleaning.ipynb`

---

## Data Quality Findings

### Duplicate Transactions

The original transaction dataset contained 80,040 records.

During data-quality validation:

- 39 exact duplicate records were identified and removed.
- An additional duplicate transaction ID (`T1042989`) was identified.
- The duplicate transaction contained identical transaction details except
  for an inconsistent merchant category (`Unknown` versus `Online Shopping`).
- The `Unknown` duplicate was removed after investigating the record.

The final cleaned transaction dataset contains 80,000 unique transactions.

---

### Transaction Date Validation

The transaction date was converted to a datetime data type.

Validation confirmed:

- No invalid/missing transaction dates after conversion
- Minimum transaction date: 2025-01-01
- Maximum transaction date: 2026-06-30

Additional time-based features were created:

- year
- month
- month_name
- quarter
- transaction_month

These features will support monthly, quarterly, and yearly performance analysis.

---

### Transaction Amount Validation

Transaction amount analysis showed:

- Number of transactions: 80,001
- Mean transaction amount: 3,871.21
- Median transaction amount: 2,484.42
- Minimum transaction amount: 100
- Maximum transaction amount: 100,000
- Negative transactions: 0
- Zero-value transactions: 0

Large transactions were not automatically removed because a high-value
transaction may represent a legitimate business transaction.

---

### Customer Validation

Customer age analysis showed:

- Number of customers: 5,000
- Minimum age: 21
- Maximum age: 65

Annual income analysis showed:

- Minimum annual income: 25,000
- Maximum annual income: 300,000

No obvious invalid values were identified during the initial validation.

---

### Card Validation

Credit-limit analysis showed:

- Number of card records: 6,064
- Minimum credit limit: 30,001
- Maximum credit limit: 598,812

No non-positive credit limits were identified during the initial validation.

---

### Categorical Data Validation

Customer segments:

- Mass
- Mass Affluent
- Affluent
- Premium

Employment types:

- Salaried
- Self-Employed
- Business

Card types:

- Blue
- Silver
- Gold
- Platinum

Activation statuses:

- Active
- Inactive

Merchant categories include:

- Groceries
- Online Shopping
- Dining
- Fuel
- Travel
- Utilities
- Entertainment
- Education
- Healthcare
- Unknown

There are 30 transactions classified as `Unknown`.

These records represent a very small proportion of the transaction dataset.
They were retained rather than arbitrarily reassigned because their correct
merchant category cannot be reliably inferred from the available data.

---

## Technology Stack

### Programming & Data Analysis

- Python
- Pandas
- NumPy
- Jupyter Notebook

### Database & Querying

- SQL
- PostgreSQL

### Business Intelligence

- Microsoft Power BI
- DAX
- Data Modeling

### Development Environment

- Visual Studio Code
- Git / GitHub

---

## Project Structure

```text
Credit Card Financial Analytics
│
├── data/
│   ├── raw/
│   │   ├── customers.csv
│   │   ├── cards.csv
│   │   └── transactions.csv
│   │
│   └── cleaned/
│       ├── customers_clean.csv
│       ├── cards_clean.csv
│       └── transactions_clean.csv
│
├── notebooks/
│   ├── 01_data_quality_analysis.ipynb
│   └── 02_data_cleaning.ipynb
│
├── sql/
│   └──
│
├── powerbi/
│   └──
│
├── reports/
│   └──
│
├── requirements.txt
├── README.md
└── README_PROJECT_BRIEF.md
=======
# Credit-Card-Financial-Analytics-Business-Intelligence-
>>>>>>> 7ad0d73f426d0dc65839829424dc145232696a24
