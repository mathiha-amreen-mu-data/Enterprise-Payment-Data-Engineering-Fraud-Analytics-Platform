# Assignment 02 – SQL Data Profiling

## Project
Enterprise Payment Data Engineering & Real-Time Fraud Intelligence Platform

## Objective
To perform SQL-based data profiling on the Google FraudFinder dataset using Google BigQuery.

## Source Tables
- `cymbal-fraudfinder.tx.tx`
- `cymbal-fraudfinder.tx.txlabels`
- `cymbal-fraudfinder.demographics.customers`
- `cymbal-fraudfinder.demographics.terminals`

## 1. Transaction Volume
- Total transactions: 111,033,227

## 2. Missing Value Validation

| Column | Missing Records |
|---|---:|
| TX_ID | 0 |
| TX_TS | 0 |
| CUSTOMER_ID | 0 |
| TERMINAL_ID | 0 |
| TX_AMOUNT | 0 |

## 3. Duplicate Validation
- Total rows: 111,033,227
- Unique transaction IDs: 111,033,227
- Duplicate records: 0

## 4. Transaction Amount Analysis
- Minimum amount: 0
- Maximum amount: 1,025.92
- Average amount: 54.971034395
- Total transaction value: 6,103,611,340.44

## 5. Timestamp Analysis
- First transaction: 2024-01-01 00:00:00 UTC
- Latest transaction: 2026-12-31 23:59:59 UTC

## 6. Customer and Terminal Validation
- Unmatched customers: 0
- Unmatched terminals: 0

## 7. Fraud Label Analysis

| Label | Records |
|---|---:|
| Fraud | 2,228,521 |
| Normal | 108,804,706 |
| Total | 111,033,227 |

Fraud records represent approximately 2.007% of the dataset.

## 8. Label Relationship Validation
- Total label records: 111,033,227
- Unmatched transaction IDs: 0

## Key Observations
1. The dataset contains more than 111 million transactions.
2. No missing values were found in the profiled transaction columns.
3. No duplicate transaction IDs were identified.
4. Customer and terminal relationships passed the initial join validation.
5. Fraud labels matched transaction records.
6. Fraud labels are imbalanced, with approximately 2.007% fraud records.
7. Zero-value transactions require further investigation.

## Tools Used
- Google BigQuery
- Standard SQL
- Google Cloud Platform

## Conclusion
Completed initial SQL data profiling and validation of the Google FraudFinder dataset. The results establish a baseline for historical batch ingestion and subsequent data quality checks.

**Status: Completed**
