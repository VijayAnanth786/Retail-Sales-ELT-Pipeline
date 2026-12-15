-- Row count
SELECT COUNT(*) AS total_rows FROM workspace.raw.superstore_raw;

-- Duplicate rows
SELECT row_id, COUNT(*) AS c
FROM workspace.raw.superstore_raw
GROUP BY row_id HAVING COUNT(*) > 1;

-- Nulls in key columns
SELECT
  COUNT_IF(order_id IS NULL) AS null_orders,
  COUNT_IF(sales IS NULL)    AS null_sales,
  COUNT_IF(region IS NULL)   AS null_region
FROM workspace.raw.superstore_raw;

-- Bad dates
SELECT COUNT(*) AS bad_dates
FROM workspace.raw.superstore_raw
WHERE try_to_date(order_date, 'M/d/yyyy') IS NULL;
