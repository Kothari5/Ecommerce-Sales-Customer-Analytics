CREATE TABLE customers (
 customer_id INT PRIMARY KEY, customer_name VARCHAR(100), city VARCHAR(80),
 state VARCHAR(80), signup_date DATE
);
CREATE TABLE products (
 product_id INT PRIMARY KEY, product_name VARCHAR(100), category VARCHAR(50),
 unit_price NUMERIC(12,2), unit_cost NUMERIC(12,2)
);
CREATE TABLE orders (
 order_id INT PRIMARY KEY, customer_id INT REFERENCES customers(customer_id),
 product_id INT REFERENCES products(product_id), order_date DATE, quantity INT,
 discount_pct NUMERIC(5,2), sales_amount NUMERIC(12,2), order_status VARCHAR(20),
 payment_method VARCHAR(40), delivery_date DATE
);
