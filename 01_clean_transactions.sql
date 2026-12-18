create database Oretail;
USE oretail;

DROP TABLE IF EXISTS clean_transactions;

CREATE TABLE clean_transactions AS
SELECT
    TRIM(CAST(`Invoice` AS CHAR)) AS invoice_no,
    TRIM(`StockCode`) AS stock_code,
    TRIM(`Description`) AS description,
    `Quantity` AS quantity,
    STR_TO_DATE(TRIM(`InvoiceDate`), '%c/%e/%Y %k:%i') AS invoice_dt,
    CAST(`Price` AS DECIMAL(10, 2)) AS unit_price,
    `Customer ID` AS customer_id,
    TRIM(`Country`) AS country,
    CAST(`Quantity` * `Price` AS DECIMAL(10, 2)) AS line_total
FROM `online retail`
WHERE `Customer ID` IS NOT NULL
  AND `Quantity` > 0
  AND `Price` > 0;
  
  USE oretail;
  SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT customer_id) AS unique_customers,
    SUM(CASE WHEN invoice_dt IS NULL THEN 1 ELSE 0 END) AS null_dates,
    MIN(invoice_dt) AS min_date,
    MAX(invoice_dt) AS max_date
FROM clean_transactions;

