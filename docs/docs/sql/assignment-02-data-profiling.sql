
-- =====================================================
-- PROJECT: Enterprise Payment Data Engineering Platform
-- ASSIGNMENT 02: SQL DATA PROFILING
-- SOURCE: Google FraudFinder
-- TOOL: Google BigQuery
-- =====================================================

-- TASK 02.1: Total Transaction Count

SELECT
  COUNT(*) AS total_transactions
FROM `cymbal-fraudfinder.tx.tx`;


-- TASK 02.2: Missing Value Validation

SELECT
  COUNT(*) AS total_rows,
  COUNTIF(TX_ID IS NULL) AS missing_tx_id,
  COUNTIF(TX_TS IS NULL) AS missing_timestamp,
  COUNTIF(CUSTOMER_ID IS NULL) AS missing_customer_id,
  COUNTIF(TERMINAL_ID IS NULL) AS missing_terminal_id,
  COUNTIF(TX_AMOUNT IS NULL) AS missing_amount
FROM `cymbal-fraudfinder.tx.tx`;


-- TASK 02.3: Duplicate Transaction ID Validation

SELECT
  COUNT(*) AS total_rows,
  COUNT(DISTINCT TX_ID) AS unique_tx_ids,
  COUNT(*) - COUNT(DISTINCT TX_ID) AS duplicate_count
FROM `cymbal-fraudfinder.tx.tx`;


-- TASK 02.4: Transaction Amount Analysis

SELECT
  MIN(TX_AMOUNT) AS minimum_amount,
  MAX(TX_AMOUNT) AS maximum_amount,
  AVG(TX_AMOUNT) AS average_amount,
  SUM(TX_AMOUNT) AS total_transaction_value
FROM `cymbal-fraudfinder.tx.tx`;


-- TASK 02.5: Transaction Timestamp Range

SELECT
  MIN(TX_TS) AS first_transaction,
  MAX(TX_TS) AS latest_transaction
FROM `cymbal-fraudfinder.tx.tx`;


-- TASK 02.6: Customer and Terminal Relationship Validation

SELECT
  COUNT(*) AS total_transactions,
  COUNTIF(c.CUSTOMER_ID IS NULL) AS unmatched_customers,
  COUNTIF(t.TERMINAL_ID IS NULL) AS unmatched_terminals
FROM `cymbal-fraudfinder.tx.tx` AS tx
LEFT JOIN `cymbal-fraudfinder.demographics.customers` AS c
  ON tx.CUSTOMER_ID = c.CUSTOMER_ID
LEFT JOIN `cymbal-fraudfinder.demographics.terminals` AS t
  ON tx.TERMINAL_ID = t.TERMINAL_ID;


-- TASK 02.7: Fraud Label Profiling

SELECT
  COUNT(*) AS total_label_rows,
  COUNT(DISTINCT TX_ID) AS unique_label_ids,
  COUNTIF(TX_FRAUD = 1) AS fraud_label_count,
  COUNTIF(TX_FRAUD = 0) AS normal_label_count,
  COUNTIF(TX_FRAUD IS NULL) AS missing_labels
FROM `cymbal-fraudfinder.tx.txlabels`;


-- TASK 02.8: Fraud Label-to-Transaction Relationship Validation

SELECT
  COUNT(*) AS total_label_records,
  COUNTIF(tx.TX_ID IS NULL) AS unmatched_transaction_ids
FROM `cymbal-fraudfinder.tx.txlabels` AS labels
LEFT JOIN `cymbal-fraudfinder.tx.tx` AS tx
  ON labels.TX_ID = tx.TX_ID;

-- =====================================================
-- END OF ASSIGNMENT 02
-- =====================================================
