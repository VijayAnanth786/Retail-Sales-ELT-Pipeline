CREATE OR REPLACE TABLE workspace.staging.orders_clean AS
SELECT
  order_id,
  try_to_date(CAST(order_date AS STRING), 'M/d/yyyy') AS order_date,
  try_to_date(CAST(ship_date  AS STRING), 'M/d/yyyy') AS ship_date,
  ship_mode,
  customer_id,
  TRIM(segment)       AS segment,
  TRIM(region)        AS region,
  TRIM(state)         AS state,
  TRIM(city)          AS city,
  product_id,
  TRIM(category)      AS category,
  TRIM(sub_category)  AS sub_category,
  product_name,
  try_cast(sales    AS DECIMAL(12,2)) AS sales,
  try_cast(quantity AS INT)           AS quantity,
  try_cast(discount AS DECIMAL(5,2))  AS discount,
  try_cast(profit   AS DECIMAL(12,2)) AS profit
FROM workspace.raw.superstore_raw
WHERE order_id IS NOT NULL;
