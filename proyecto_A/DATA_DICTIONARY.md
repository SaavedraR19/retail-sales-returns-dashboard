# Proyecto A - Diccionario de datos (dataset sintético)

Moneda: ARS (pesos argentinos)

## customers.csv
- customer_id (int)
- segment (text) -> Nuevo | Recurrente | VIP
- province (text)
- city (text)
- first_purchase_date (date)

## products.csv
- product_id (int)
- category (text)
- subcategory (text)
- brand (text)
- product_name (text)
- unit_cost_ars (int)
- list_price_ars (int)

## stores.csv
- store_id (int)
- store_name (text)
- province (text)
- city (text)

## orders.csv
- order_id (int)
- order_date (date)
- customer_id (int)
- channel (text) -> Tienda | E-commerce | Mayorista | Marketplace
- store_id (int, nullable) -> solo canal Tienda
- payment_method (text) -> Credito | Debito | Transferencia | Efectivo | Billetera
- shipping_cost_ars (int)
- order_discount_ars (int) -> descuento a nivel pedido

## order_items.csv
- order_id (int)
- product_id (int)
- quantity (int)
- unit_price_ars (int) -> precio final por unidad
- unit_cost_ars (int)
- line_discount_pct (numeric) -> descuento de linea (0 a 0.20)

## returns.csv
- return_id (int)
- order_id (int)
- product_id (int)
- return_date (date)
- return_qty (int)
- return_reason (text)
- refund_amount_ars (int)
