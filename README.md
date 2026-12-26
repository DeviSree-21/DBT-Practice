# Telecom Customer & Revenue Analytics Platform

## Project Overview

This project demonstrates an end-to-end telecom analytics solution built using **Snowflake, SQL, and dbt**.

The objective is to transform raw telecom data into structured analytics models that help analyze customer information, recharge transactions, payments, data usage, plans, and mobile number portability (MNP) requests.

## Technology Stack

- **Cloud Data Warehouse:** Snowflake
- **Transformation Tool:** dbt Cloud
- **Query Language:** SQL
- **Version Control:** Git & GitHub
- **Data Format:** CSV

## Project Architecture

```text
Synthetic CSV Files
        |
        v
Snowflake - TELECOM_RAW
        |
        v
      dbt
        |
        v
   Staging Layer
        |
        v
 Intermediate Layer
        |
        v
     Marts Layer
        |
        v
Snowflake - TELECOM_ANALYTICS
```

## Source Data

The project uses six synthetic telecom datasets:

| Dataset | Description |
|---|---|
| CUSTOMERS | Customer information |
| PLANS | Telecom plan details |
| RECHARGES | Customer recharge transactions |
| USAGE | Data, call and SMS usage |
| PAYMENTS | Payment transactions |
| MNP_REQUESTS | Mobile number portability requests |

## Snowflake Implementation

- Created database `DBT_PRACTICE`.
- Created `TELECOM_RAW` and `TELECOM_ANALYTICS` schemas.
- Created CSV file format and internal stages.
- Loaded CSV files into Snowflake using `COPY INTO`.
- Performed data quality checks for duplicates, NULL values and referential mismatches.

## dbt Transformation Layers

### 1. Staging Layer
Created six staging models to select and prepare raw source data.

### 2. Intermediate Layer
Created four intermediate models using joins to combine related customer, recharge, plan, payment and MNP information.

### 3. Marts Layer
Created six analytics models:

- `dim_customers`
- `dim_plans`
- `fct_recharges`
- `fct_payments`
- `fct_usage`
- `fct_mnp_requests`

**Total: 16 dbt models.**

## Data Quality & Testing

Implemented dbt generic tests:

- `unique`
- `not_null`
- `relationships`
- `accepted_values`

Also created custom SQL tests to validate:

- Non-negative usage values
- Non-negative call minutes and SMS counts
- Recharge data quality
- Payment data quality
- MNP business rules
- Completion date validation for completed MNP requests

The project has successfully completed the configured dbt tests and deployment build runs.

## Project Structure

```text
models/
  Telecom/
    staging/
    intermediate/
    marts/
    schema.yml
    sources.yml

tests/
macros/
dbt_project.yml
README.md
```

## Key Learning Outcomes

- Snowflake database and schema management
- CSV ingestion using stages and COPY INTO
- SQL joins and data transformations
- dbt sources and model references
- Staging, intermediate and marts architecture
- Data quality testing using dbt
- YAML-based model and column documentation
- GitHub version control and dbt Cloud deployment jobs

## Project Status

**Completed:** Snowflake raw data loading, 16 dbt models, configured data quality tests, model descriptions and successful dbt build runs.

**Future Enhancement:** Add reporting dashboards and business KPI analysis.

---

*This project uses synthetic data for learning and demonstration purposes.*
