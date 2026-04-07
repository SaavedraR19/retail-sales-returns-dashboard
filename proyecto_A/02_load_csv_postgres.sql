-- Carga desde CSV (PostgreSQL)
-- Ajusta la ruta a donde tengas los CSV en tu PC.
-- En Windows, conviene usar rutas tipo: C:\ruta\a\archivo.csv

-- Ejemplo (Linux/Mac):
-- COPY retail.customers FROM '/path/customers.csv' WITH (FORMAT csv, HEADER true);

COPY retail.customers FROM 'customers.csv' WITH (FORMAT csv, HEADER true);
COPY retail.products FROM 'products.csv' WITH (FORMAT csv, HEADER true);
COPY retail.stores FROM 'stores.csv' WITH (FORMAT csv, HEADER true);
COPY retail.orders FROM 'orders.csv' WITH (FORMAT csv, HEADER true);
COPY retail.order_items FROM 'order_items.csv' WITH (FORMAT csv, HEADER true);
COPY retail.returns FROM 'returns.csv' WITH (FORMAT csv, HEADER true);
