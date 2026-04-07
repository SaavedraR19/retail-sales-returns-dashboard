-- Proyecto A - Retail Sales Analytics (PostgreSQL)

CREATE SCHEMA IF NOT EXISTS retail;

DROP TABLE IF EXISTS retail.returns;
DROP TABLE IF EXISTS retail.order_items;
DROP TABLE IF EXISTS retail.orders;
DROP TABLE IF EXISTS retail.customers;
DROP TABLE IF EXISTS retail.products;
DROP TABLE IF EXISTS retail.stores;

CREATE TABLE retail.customers (
  customer_id        INT PRIMARY KEY,
  segment            TEXT NOT NULL,
  province           TEXT NOT NULL,
  city               TEXT NOT NULL,
  first_purchase_date DATE NOT NULL
);

CREATE TABLE retail.products (
  product_id     INT PRIMARY KEY,
  category       TEXT NOT NULL,
  subcategory    TEXT NOT NULL,
  brand          TEXT NOT NULL,
  product_name   TEXT NOT NULL,
  unit_cost_ars  INT NOT NULL,
  list_price_ars INT NOT NULL
);

CREATE TABLE retail.stores (
  store_id    INT PRIMARY KEY,
  store_name  TEXT NOT NULL,
  province    TEXT NOT NULL,
  city        TEXT NOT NULL
);

CREATE TABLE retail.orders (
  order_id            INT PRIMARY KEY,
  order_date          DATE NOT NULL,
  customer_id         INT NOT NULL REFERENCES retail.customers(customer_id),
  channel             TEXT NOT NULL,
  store_id            INT NULL REFERENCES retail.stores(store_id),
  payment_method      TEXT NOT NULL,
  shipping_cost_ars   INT NOT NULL,
  order_discount_ars  INT NOT NULL
);

CREATE TABLE retail.order_items (
  order_id           INT NOT NULL REFERENCES retail.orders(order_id),
  product_id         INT NOT NULL REFERENCES retail.products(product_id),
  quantity           INT NOT NULL,
  unit_price_ars     INT NOT NULL,
  unit_cost_ars      INT NOT NULL,
  line_discount_pct  NUMERIC(4,2) NOT NULL,
  PRIMARY KEY (order_id, product_id)
);

CREATE TABLE retail.returns (
  return_id          INT PRIMARY KEY,
  order_id           INT NOT NULL,
  product_id         INT NOT NULL,
  return_date        DATE NOT NULL,
  return_qty         INT NOT NULL,
  return_reason      TEXT NOT NULL,
  refund_amount_ars  INT NOT NULL,
  FOREIGN KEY (order_id, product_id) REFERENCES retail.order_items(order_id, product_id)
);
