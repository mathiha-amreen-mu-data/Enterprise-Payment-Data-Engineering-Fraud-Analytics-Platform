# Enterprise Payment Data Engineering & Fraud Analytics

An end-to-end payment data engineering project using **Python, SQL and Google Cloud** to design batch and streaming pipelines, implement data quality checks, and analyse fraudulent transaction patterns with **Power BI**.

**Career track:** Data Engineer

## What this project does

Payment platforms generate high volumes of transactions where data quality and fraud detection matter. This project covers the journey of payment transaction data — ingestion, profiling, validation, transformation and fraud analytics — so that transaction patterns can be trusted and investigated.

## Tools used

- **Python** — data processing and pipeline logic
- **SQL** — profiling, validation and analysis queries
- **Google BigQuery / Google Cloud (GCP)** — cloud data warehouse and querying
- **Power BI** — fraud analytics dashboards
- **Git & GitHub** — version control

## How it works

1. **Ingestion** — payment transaction data is loaded in batch, with a streaming path designed for near-real-time events.
2. **Data profiling** — transaction volume, missing values, duplicate records, amounts, timestamps, and customer/terminal relationships are profiled (see the related [BigQuery data-profiling assignment](https://github.com/mathiha-amreen-mu-data/sql-assignment-02-data-profiling.sql)).
3. **Data quality checks** — completeness, uniqueness, validity and fraud-label consistency checks flag records that need attention.
4. **Transformation** — cleaned, validated transactions are modelled into analysis-ready tables.
5. **Fraud analytics** — fraudulent transaction patterns are analysed and presented in Power BI for investigation.

## How to run

- The SQL profiling and validation queries run in **Google BigQuery**: open the BigQuery console, select your project/dataset, and run the queries from the related profiling repository.
- Python processing steps run in a standard Python environment (`python` with Pandas) or Google Colab.
- Power BI dashboards open in Power BI Desktop and connect to the modelled tables.

> Note: implementation files for this project are being organised into this repository. The profiling SQL is available in the linked repository above.

## Key learnings

- Profiling data before building pipelines prevents downstream surprises.
- Data quality checks (missing values, duplicates, label validation) are essential before fraud analysis.
- Batch and streaming paths need consistent schemas and validation rules.
- Clear documentation of assumptions makes pipelines easier to review and maintain.

## Author

**Mathiha Amreen M U** — Data Engineer | Data Analyst · [LinkedIn](https://www.linkedin.com/in/mathiha-amreen-mu-data/)
