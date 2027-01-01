-- Setup 01 | Create the ShopMart tables
-- ShopMart | PostgreSQL

-- Run once in an empty database or schema. Expect three tables. Next run
-- setup/02_sample_data.sql.
BEGIN;

CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    signup_date DATE NOT NULL,
    channel VARCHAR(50) NOT NULL
);

CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER NOT NULL
        REFERENCES customers(customer_id),
    order_at TIMESTAMP NOT NULL,
    status VARCHAR(20) NOT NULL,
    gross_value NUMERIC(10,2) NOT NULL,
    discount_amount NUMERIC(10,2)
);

CREATE TABLE order_items (
    item_id INTEGER PRIMARY KEY,
    order_id INTEGER NOT NULL
        REFERENCES orders(order_id),
    product_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL
);

COMMIT;
