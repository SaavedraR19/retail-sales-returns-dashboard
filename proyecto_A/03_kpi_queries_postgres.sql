-- KPI base (PostgreSQL)

-- Ventas brutas y netas
WITH lines AS (
  SELECT
    oi.order_id,
    o.order_date,
    o.channel,
    o.customer_id,
    (oi.quantity * oi.unit_price_ars) AS line_sales_ars,
    (oi.quantity * oi.unit_cost_ars)  AS line_cogs_ars
  FROM retail.order_items oi
  JOIN retail.orders o ON o.order_id = oi.order_id
),
returns AS (
  SELECT
    order_id,
    product_id,
    SUM(refund_amount_ars) AS refund_ars
  FROM retail.returns
  GROUP BY 1,2
),
agg AS (
  SELECT
    l.order_date,
    l.channel,
    SUM(l.line_sales_ars) AS gross_sales_ars,
    SUM(l.line_cogs_ars)  AS cogs_ars,
    SUM(COALESCE(r.refund_ars,0)) AS refunds_ars
  FROM lines l
  LEFT JOIN returns r
    ON r.order_id = l.order_id
  GROUP BY 1,2
)
SELECT
  order_date,
  channel,
  gross_sales_ars,
  refunds_ars,
  (gross_sales_ars - refunds_ars) AS net_sales_ars,
  cogs_ars,
  (gross_sales_ars - refunds_ars - cogs_ars) AS gross_profit_ars,
  CASE WHEN (gross_sales_ars - refunds_ars) = 0 THEN NULL
       ELSE ROUND(((gross_sales_ars - refunds_ars - cogs_ars)::numeric / (gross_sales_ars - refunds_ars)) * 100, 2)
  END AS gross_margin_pct
FROM agg
ORDER BY order_date, channel;
