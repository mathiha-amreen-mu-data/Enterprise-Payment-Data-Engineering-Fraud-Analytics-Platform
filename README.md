# Enterprise Payment Data Engineering & Fraud Analytics Platform

An end-to-end payment data engineering project focused on building batch and streaming data pipelines, implementing data quality checks, and analysing fraudulent transaction patterns using **Python, SQL, Google BigQuery and Power BI**.

**Career Track:** Data Engineer | Data Analyst

## Project Status

**In Progress** — Assignments 01–02 of 08 completed.

| Assignment | Description | Status |
|---|---|---|
| 01 | Source Data Assessment | Completed |
| 02 | SQL Data Profiling using BigQuery | Completed |
| 03 | Historical Batch Data Ingestion | Next |
| 04 | Data Transformation – Bronze, Silver & Gold | Planned |
| 05 | Data Quality & Validation | Planned |
| 06 | Streaming Data Pipeline | Planned |
| 07 | Fraud Analytics & Power BI Dashboard | Planned |
| 08 | Testing, Documentation & Final Submission | Planned |

Implementation code, SQL scripts, dashboards and supporting documentation will be added progressively as each assignment is completed.

## Business Problem

Payment platforms generate large volumes of transactions. Maintaining data accuracy, consistency and reliable fraud analytics is essential for identifying suspicious transaction patterns.

This project aims to develop an end-to-end data engineering workflow covering data ingestion, profiling, validation, transformation and fraud analytics.

The planned architecture follows a **Bronze, Silver and Gold data layer approach**:

- **Bronze:** Raw ingested transaction data.
- **Silver:** Cleaned, standardised and validated data.
- **Gold:** Analysis-ready data for reporting and fraud analytics.

## Data Source

**Google FraudFinder**

Source Project: `cymbal-fraudfinder`

Source datasets:
- `tx`
- `demographics`

Source tables:
- `tx.tx` – Transaction records
- `tx.txlabels` – Fraud labels
- `demographics.customers` – Customer information
- `demographics.terminals` – Terminal information
- `demographics.customersterminals` – Customer-terminal relationships

**Dataset note:** Google FraudFinder is synthetic data used for learning and engineering demonstrations, not real banking customer transactions.

## Technology Stack

| Technology | Purpose |
|---|---|
| Python | Data processing and pipeline development |
| SQL | Data profiling, transformation and validation |
| Google BigQuery | Cloud data warehouse and SQL processing |
| Google Cloud Storage | Planned data storage |
| Google Cloud Pub/Sub | Planned event ingestion |
| Apache Beam | Planned pipeline development |
| Google Cloud Dataflow | Planned batch and streaming processing |
| Google Colab | Browser-based Python development |
| Power BI | Fraud analytics and dashboards |
| Git & GitHub | Version control and project documentation |

## Project Workflow

1. **Source Assessment:** Identify source tables, schemas and relationships.
2. **Data Profiling:** Analyse transaction volume, missing values, duplicates, amounts, timestamps and fraud labels.
3. **Historical Batch Ingestion:** Build a workflow to ingest historical transaction data.
4. **Data Transformation:** Develop Bronze, Silver and Gold data layers.
5. **Data Quality:** Implement completeness, uniqueness, validity and relationship checks.
6. **Streaming Pipeline:** Explore event-based transaction ingestion and processing.
7. **Fraud Analytics:** Analyse transaction patterns and develop Power BI dashboards.
8. **Testing & Documentation:** Validate the pipeline and prepare final project documentation.

## Completed Work

### Assignment 01 – Source Data Assessment

- Identified five Google FraudFinder source tables.
- Examined table schemas and data types.
- Documented transaction, customer, terminal and fraud-label relationships.

### Assignment 02 – SQL Data Profiling

- Profiled 111,033,227 transaction records.
- Checked missing values and duplicate transaction IDs.
- Analysed transaction amounts and timestamp coverage.
- Validated customer and terminal relationships.
- Analysed fraud and normal transaction labels.

**Key profiling findings:**
- Total transactions: 111,033,227
- Missing values in profiled transaction columns: 0
- Duplicate transaction IDs: 0
- Fraud records: 2,228,521
- Normal records: 108,804,706
- Fraud proportion: approximately 2.007%

## Repository Structure

```text
Enterprise-Payment-Data-Engineering-Fraud-Analytics-Platform/
│
├── README.md
│
├── docs/
