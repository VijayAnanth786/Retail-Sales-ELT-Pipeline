CREATE OR REPLACE TABLE workspace.reporting.sales_summary AS
SELECT
  DATE_TRUNC('MONTH', order_date)  AS order_month,
  region,
  category,
  sub_category,
  COUNT(DISTINCT order_id)         AS orders,
  SUM(quantity)                    AS units_sold,
  ROUND(SUM(sales), 2)             AS revenue,
  ROUND(SUM(profit), 2)            AS profit,
  ROUND(SUM(profit) / NULLIF(SUM(sales), 0) * 100, 2) AS profit_margin_pct
FROM workspace.staging.orders_clean
WHERE order_date IS NOT NULL
GROUP BY 1, 2, 3, 4;
