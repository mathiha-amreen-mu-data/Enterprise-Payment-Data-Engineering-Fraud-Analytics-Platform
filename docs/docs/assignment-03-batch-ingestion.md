# Assignment 03 – Historical Batch Ingestion

## Objective
Ingest a sample of historical payment transactions from Google FraudFinder into a BigQuery Bronze layer.

## Environment
- Source: `cymbal-fraudfinder.tx.tx`
- Destination project: `data-engineering-e2e-project`
- Destination dataset: `payment_bronze`
- Destination table: `transactions_raw`
- Location: `us-central1`
- Tool: Google BigQuery Sandbox

## Ingestion Method
Used BigQuery CTAS (CREATE TABLE AS SELECT) with TABLESAMPLE SYSTEM (1 PERCENT) to create a sampled raw transaction table.

## Ingestion Results
- Rows ingested: 1,012,681
- Logical storage: 90.78 MB
- Columns: 5
- Negative amounts: 0
- Zero amounts: 1

## Data Quality Validation
- Unique transaction IDs: 1,012,681
- Duplicate transaction IDs: 0
- Missing transaction IDs: 0
- Missing timestamps: 0
- Missing customer IDs: 0
- Missing terminal IDs: 0
- Missing transaction amounts: 0

## Zero-Amount Investigation
One transaction with an amount of $0.00 was identified. The record was retained in the Bronze layer without modification pending further business-rule investigation.

## Outcome
Successfully created and validated a sampled Bronze transaction table in BigQuery.

**Note:** This is a sampled ingestion, not a complete copy of the 111-million-plus source transactions.
