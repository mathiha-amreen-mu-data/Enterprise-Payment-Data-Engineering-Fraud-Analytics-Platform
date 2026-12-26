# Assignment 01 – Source Assessment

## Project
Enterprise Payment Data Engineering & Real-Time Fraud Intelligence Platform

## Objective
To understand and assess the Google FraudFinder dataset before developing the data engineering pipeline.

## Data Source
Google FraudFinder

Source Project: `cymbal-fraudfinder`

## Source Tables

1. `tx.tx` – Transaction records
2. `tx.txlabels` – Fraud labels
3. `demographics.customers` – Customer information and behavioural metrics
4. `demographics.terminals` – Terminal information
5. `demographics.customersterminals` – Customer-terminal relationships and behavioural metrics

## Transaction Table Schema

| Column | Data Type |
|---|---|
| TX_ID | STRING |
| TX_TS | TIMESTAMP |
| CUSTOMER_ID | STRING |
| TERMINAL_ID | STRING |
| TX_AMOUNT | NUMERIC |

## Other Table Schemas

### 1. txlabels
- TX_ID – STRING
- TX_FRAUD – INTEGER

### 2. customers
- CUSTOMER_ID – STRING
- x_customer_id – FLOAT
- y_customer_id – FLOAT
- mean_amount – FLOAT
- std_amount – FLOAT
- mean_nb_tx_per_day – FLOAT
- mean_nb_tx_per_sec – FLOAT

### 3. terminals
- TERMINAL_ID – STRING
- x_terminal_id – FLOAT
- y_terminal__id – FLOAT

### 4. customersterminals
- CUSTOMER_ID – STRING
- x_customer_id – FLOAT
- y_customer_id – FLOAT
- mean_amount – FLOAT
- std_amount – FLOAT
- mean_nb_tx_per_day – FLOAT
- mean_nb_tx_per_sec – FLOAT
- available_terminals – STRING
- nb_terminals – INTEGER

## Tools Used
- Google BigQuery
- Google Cloud Platform
- Standard SQL

## Outcome
Identified the five source tables, examined their schemas and understood the relationships required for historical transaction processing and fraud analytics.

**Assignment Status: Completed**
