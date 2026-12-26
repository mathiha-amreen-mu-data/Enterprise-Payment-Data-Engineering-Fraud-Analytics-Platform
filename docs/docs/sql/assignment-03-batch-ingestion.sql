
-- ============================================================
-- PROJECT: Enterprise Payment Data Engineering & Fraud Analytics
-- ASSIGNMENT 03: Historical Batch Ingestion
-- SOURCE: Google FraudFinder
-- DESTINATION: BigQuery Bronze Layer
-- ============================================================

-- TASK 03.1: Create Bronze transaction table
-- Note: 1% sample of the source table, not a full copy.

CREATE OR REPLACE TABLE
  `data-engineering-e2e-project.payment_bronze.transactions_raw`
AS
SELECT *
FROM `cymbal-fraudfinder.tx.tx`
TABLESAMPLE SYSTEM (1 PERCENT);


-- TASK 03.2: Validate total rows and missing values

SELECT
  COUNT(*) AS total_rows,
  COUNT(DISTINCT TX_ID) AS unique_tx_ids,
  COUNTIF(TX_ID IS NULL) AS missing_tx_ids,
  COUNTIF(TX_TS IS NULL) AS missing_timestamps,
  COUNTIF(CUSTOMER_ID IS NULL) AS missing_customers,
  COUNTIF(TERMINAL_ID IS NULL) AS missing_terminals,
  COUNTIF(TX_AMOUNT IS NULL) AS missing_amounts
FROM
  `data-engineering-e2e-project.payment_bronze.transactions_raw`;


-- TASK 03.3: Validate transaction amounts

SELECT
  COUNT(*) AS total_rows,
  COUNTIF(TX_AMOUNT < 0) AS negative_amounts,
  COUNTIF(TX_AMOUNT = 0) AS zero_amounts,
  MIN(TX_AMOUNT) AS minimum_amount,
  MAX(TX_AMOUNT) AS maximum_amount,
  AVG(TX_AMOUNT) AS average_amount
FROM
  `data-engineering-e2e-project.payment_bronze.transactions_raw`;


-- TASK 03.4: Investigate zero-amount transactions

SELECT
  TX_ID,
  TX_TS,
  CUSTOMER_ID,
  TERMINAL_ID,
  TX_AMOUNT
FROM
  `data-engineering-e2e-project.payment_bronze.transactions_raw`
WHERE
  TX_AMOUNT = 0;


-- END OF ASSIGNMENT 03
