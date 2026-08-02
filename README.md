# 🏦 Banking Domain Analysis — Python EDA, SQL & Power BI

## Project Overview

This project analyzes a banking client portfolio of **3,000 customers** to uncover insights into client demographics, account holdings, loyalty tiers, and risk profiles. The workflow spans the full analytics pipeline — **exploratory data analysis in Python**, data storage and querying in **MySQL**, and an interactive **Power BI dashboard** for business reporting.

---

## Objectives

- Explore and clean the client dataset using Python.
- Understand client demographics — age, nationality, occupation, gender.
- Segment clients by income band, loyalty classification, and fee structure.
- Analyze account holdings — deposits, loans, credit cards, savings, business lending.
- Assess client risk profiles using the risk weighting metric.
- Store and query the dataset in MySQL.
- Build an interactive Power BI dashboard for business stakeholders.

---

## Tools & Technologies

- Python (Pandas, NumPy, Seaborn, Matplotlib)
- SQLAlchemy & PyMySQL (Python → MySQL connection)
- MySQL Workbench
- SQL
- Power BI
- CSV Dataset

---

## Dataset Information

The dataset (`Banking.csv`) contains **3,000 client records** with 25 columns, including:

| Category         | Key Columns                                                                 |
|-------------------|-------------------------------------------------------------------------------|
| Client Profile     | Client ID, Name, Age, Location ID, Nationality, Occupation, Joined Bank      |
| Relationship Info  | Banking Contact, Fee Structure, Loyalty Classification, Risk Weighting       |
| Financial Holdings | Estimated Income, Superannuation Savings, Credit Card Balance, Bank Loans, Bank Deposits, Checking Accounts, Saving Accounts, Foreign Currency Account, Business Lending, Properties Owned |
| Reference IDs      | BRId, GenderId, IAId, Amount of Credit Cards                                |

---

## Exploratory Data Analysis (Python)

Performed in `Banking_EDA.ipynb` using Pandas, Seaborn, and Matplotlib:

- **Data overview:** shape, data types, and summary statistics (`.info()`, `.describe()`).
- **Feature engineering:** created an `Income Band` column (Low / Mid / High) by binning `Estimated Income`.
- **Univariate analysis:** count plots for categorical fields — nationality, occupation, fee structure, loyalty classification, risk weighting, income band, and more.
- **Bivariate analysis:** relationships between categorical predictors and the client base.
- **Numerical distribution analysis:** histograms with KDE for Estimated Income, Superannuation Savings, and Credit Card Balance.
- **Correlation heatmap:** correlation matrix across key numerical features.
- **Database load:** pushed the cleaned dataset into MySQL using SQLAlchemy for downstream SQL analysis.

---

## SQL

- Database & table creation (`CREATE DATABASE`)
- SELECT statements for data exploration
- *(Note: current `.sql` file only sets up the database and previews the table — add filtering, aggregation, JOINs, and GROUP BY queries here to showcase deeper SQL analysis alongside the Python EDA and dashboard.)*

---

## Power BI Dashboard

The `BankingDomainPowerbi.pbix` file contains an interactive dashboard built on this dataset, covering:

- Client demographics breakdown (age, nationality, occupation)
- Loyalty classification distribution (Jade, Silver, Gold, Platinum)
- Deposits, loans, and business lending overview
- Risk weighting distribution across the client base

> Open the `.pbix` file in Power BI Desktop to explore the dashboard interactively.

---

## Key Insights

- Total client base: **3,000 customers**, average age **51 years** (range: 17–85).
- **European** clients form the largest nationality group (1,309), followed by **Asian** (754) and **American** (507).
- **Jade** is the most common loyalty tier (1,331 clients), while **Platinum** is the smallest (317).
- Nearly half of all clients (1,476) fall under the **High** fee structure.
- By income band: **1,517 clients** fall in the **Mid** income range, **1,027** in **Low**, and **456** in **High**.
- Total bank deposits across all clients: **$2.01 billion**; total bank loans: **$1.77 billion**.
- Total business lending: **$2.6 billion**; average estimated income per client: **$171,305**.
- Risk Weighting is concentrated at level **2** (1,222 clients), suggesting most clients fall into a moderate risk band.

---

## How to Use

1. Clone this repository:
   ```
   git clone https://github.com/<your-username>/Banking-Domain-Analysis.git
   ```
2. Open `Banking_EDA.ipynb` in Jupyter Notebook to run the Python-based exploratory data analysis.
3. Open MySQL Workbench, run `BankingDomainsql.sql` to create the `BankingDomain` database, and load `Banking.csv` into a table (or use the SQLAlchemy cell in the notebook to push data directly).
4. Open `BankingDomainPowerbi.pbix` in Power BI Desktop to view and interact with the dashboard.

---

## Repository Structure

```
├── Banking_EDA.ipynb             # Python exploratory data analysis
├── BankingDomainsql.sql          # SQL script — database setup & queries
├── Banking.csv                    # Client dataset (3,000 records)
├── BankingDomainPowerbi.pbix       # Power BI dashboard file
└── README.md
```

---

## Learning Outcomes

Through this project, I gained hands-on experience in:

- Performing exploratory data analysis with Pandas, Seaborn, and Matplotlib
- Engineering new features (income banding) from raw financial data
- Connecting Python to MySQL using SQLAlchemy and loading data programmatically
- Setting up and querying a relational database in MySQL
- Building an interactive Power BI dashboard from raw client data
- Deriving business insights around client segmentation, risk, and loyalty

---

## Author

**Mann Sharma**
 
