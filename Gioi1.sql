--Yêu cầu 1
CREATE DATABASE SalesDB;

CREATE SCHEMA sales;

--Yêu cầu 2
CREATE TABLE sales.Customers(
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(200) UNIQUE NOT NULL,
    phone CHAR(10)
);
CREATE TABLE sales.Products (
product_id SERIAL PRIMARY KEY,
product_name VARCHAR(100) NOT NULL,
price NUMERIC NOT NULL,
stock_quantity INT NOT NULL
);
CREATE TABLE sales.Orders (
order_id SERIAL PRIMARY KEY,
customer_id INT NOT NULL,
FOREIGN KEY (customer_id) REFERENCES sales.Customers(customer_id),
order_date DATE NOT NULL 
);

CREATE TABLE sales.OrderItems (
order_item_id SERIAL PRIMARY KEY,
order_id INT NOT NULL,
product_id INT NOT NULL,
FOREIGN KEY (order_id) REFERENCES sales.Orders(order_id),
FOREIGN KEY (product_id) REFERENCES sales.Products(product_id),
quantity INT CHECK (quantity >= 1)

);
