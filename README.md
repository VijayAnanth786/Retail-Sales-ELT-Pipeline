# Retail Sales ELT Pipeline on Databricks

An end-to-end ELT (Extract, Load, Transform) pipeline built on **Databricks Free Edition**. It loads raw retail sales data, cleans it with SQL, models it into a reporting table, and shows revenue and profit in a dashboard.

## Business Problem

A retail company wants to know:

- How does revenue change month by month?
- Which regions earn the most revenue and profit?
- Which product categories and sub-categories perform best?

This project answers those questions with a repeatable pipeline instead of one-off spreadsheets.

## Architecture

```
superstore.csv
     |
     v
Databricks Volume (raw landing zone)
     |
     v
raw.superstore_raw          (loaded as-is)
     |
     v
staging.orders_clean        (cleaned, typed, validated)
     |
     v
reporting.sales_summary     (aggregated for dashboards)
     |
     v
Databricks Dashboard
```

A Databricks **Job** runs the three SQL steps in order:
`raw_load -> staging -> reporting`

### Job run

All three tasks run successfully in order (total run time about 35 seconds on the Serverless Starter Warehouse).

![Databricks job run](images/job_run.png)

## Tech Stack

| Component | Tool |
|---|---|
| Platform | Databricks Free Edition |
| Storage | Unity Catalog Volume |
| Tables | Delta tables |
| Transformation | SQL |
| Orchestration | Databricks Jobs |
| Visualization | Databricks AI/BI Dashboard |

## Dataset

**Sample Superstore** sales data (about 10,000 order lines, 21 columns) from Kaggle.
Key fields: Order ID, Order Date, Region, Category, Sub-Category, Sales, Quantity, Discount, Profit.

The dataset is not included in this repository. Download it from Kaggle and place it in the Volume (see "How to Run").

## Data Layers

| Layer | Schema | Table | Purpose |
|---|---|---|---|
| Raw | `raw` | `superstore_raw` | Exact copy of the source CSV with renamed columns |
| Staging | `staging` | `orders_clean` | Trimmed text, typed numbers, parsed dates, null orders removed |
| Reporting | `reporting` | `sales_summary` | Monthly totals by region, category and sub-category |

## Data Quality Checks

Checks run on the raw table before transformation (see `sql/04_data_quality_checks.sql`):

| Check | Result |
|---|---|
| Total rows | _fill in_ |
| Duplicate Row IDs | _fill in_ |
| Null Order IDs | _fill in_ |
| Null Sales values | _fill in_ |
| Null Regions | _fill in_ |
| Dates that failed to parse | _fill in_ |

**Findings:** _Write 2-3 sentences about what you found and how the staging layer handles it._

## Transformations

- Renamed columns to lowercase with underscores so Delta tables accept them
- Trimmed whitespace in text fields
- Converted order and ship dates from `M/d/yyyy` text to `DATE`
- Used `try_cast` and `try_to_date` so one bad value becomes `NULL` instead of failing the job
- Removed rows with no Order ID
- Aggregated to month, region, category and sub-category, with profit margin calculated safely using `NULLIF`

## Dashboard

The dashboard shows:

- Total revenue, total profit and total orders
- Revenue by month (line chart)
- Revenue by region (bar chart)
- Revenue by category (bar chart)
- Top sub-categories by profit (table)
- Filters for region, category and date

![Retail Sales Dashboard](images/dashboard.png)

### Key results

| Metric | Value |
|---|---|
| Total revenue | about 2.27M |
| Total profit | about 285.71K |
| Total orders | about 9.16K |

- Revenue covers January 2014 to late 2017 and trends upward, with peaks toward the end of each year.
- Among the four regions, **West** and **East** generate the most revenue, and **South** the least.
- Among the three categories, **Technology** has the highest revenue, followed closely by Furniture and Office Supplies.

## Repository Structure

```
.
├── README.md
├── sql/
│   ├── 00_setup.sql
│   ├── 01_raw_load.sql
│   ├── 02_staging.sql
│   ├── 03_reporting.sql
│   └── 04_data_quality_checks.sql
└── images/
    ├── job_run.png
    └── dashboard.png
```

## How to Run

1. Sign up for **Databricks Free Edition**.
2. Download the Superstore CSV from Kaggle and save it as `superstore.csv`.
3. In the SQL Editor, run `sql/00_setup.sql` to create the schemas and the Volume.
4. Upload `superstore.csv` to the Volume at `/Volumes/workspace/raw/landing/`.
5. Run the SQL files in order: `01_raw_load.sql`, `02_staging.sql`, `03_reporting.sql`.
6. Optional: create a Databricks Job with three SQL tasks (one per file), each depending on the previous one.
7. Create a dashboard on `workspace.reporting.sales_summary`.

## Challenges and Solutions

- **Zip file upload:** Kaggle downloads come as a zip. The CSV has to be extracted before upload because the loader reads CSV only.
- **Staging task failed in the first Job run:** the raw load succeeded but the staging task failed, which stopped the reporting task. I rebuilt the staging query with `try_cast` and `try_to_date`, made sure the saved query contained a single statement, and used the Repair run option. The next run completed successfully.

## What I Learned

- How ELT differs from ETL: load raw data first, then transform inside the warehouse
- Why a layered design (raw, staging, reporting) makes pipelines easier to debug
- How to write defensive SQL with `try_cast` and `try_to_date`
- How to orchestrate dependent SQL tasks with Databricks Jobs
- How to build a dashboard on top of a reporting table

## Future Improvements

- Add a second dataset (such as returns) and join it
- Add automated data quality tests
- Use dbt for the transformations
- Load new files incrementally instead of rebuilding tables

## Author

**Your Name**
[LinkedIn](https://www.linkedin.com/) | [GitHub](https://github.com/)
