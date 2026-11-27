CREATE DATABASE IF NOT EXISTS shopsphere;
USE shopsphere;

DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    country VARCHAR(50) NOT NULL
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price DECIMAL(10,2) NOT NULL
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO customers (customer_id, customer_name, country) VALUES
(1, 'Aisha Bello', 'Nigeria'),
(2, 'Daniel Okoro', 'Nigeria'),
(3, 'Priya Shah', 'India'),
(4, 'Thabo Mokoena', 'South Africa'),
(5, 'Grace Mensah', 'Ghana'),
(6, 'David Smith', 'Kenya'),
(7, 'Zainab Yusuf', 'Nigeria'),
(8, 'Chinedu Eze', 'Nigeria'),
(9, 'Amara Johnson', 'Ghana'),
(10, 'Fatima Ibrahim', 'Nigeria'),
(11, 'Brian Otieno', 'Kenya'),
(12, 'Naledi Dlamini', 'South Africa');

INSERT INTO products (product_id, product_name, category, price) VALUES
(101, 'Wireless Mouse', 'Electronics', 8500),
(102, 'Bluetooth Speaker', 'Electronics', 25000),
(103, 'USB Keyboard', 'Electronics', 12000),
(104, 'Laptop Stand', 'Accessories', 18000),
(105, 'Phone Case', 'Accessories', 5000),
(106, 'Water Bottle', 'Home & Living', 7500),
(107, 'Backpack', 'Fashion', 22000),
(108, 'Wristwatch', 'Fashion', 35000),
(109, 'Notebook', 'Stationery', 3000),
(110, 'Desk Lamp', 'Home & Living', 15000),
(111, 'Earphones', 'Electronics', 14000),
(112, 'Sunglasses', 'Fashion', 18000);

INSERT INTO orders (order_id, customer_id, order_date) VALUES
(1001, 1, '2026-08-01'),
(1002, 2, '2026-08-02'),
(1003, 3, '2026-08-03'),
(1004, 1, '2026-08-05'),
(1005, 4, '2026-08-06'),
(1006, 5, '2026-08-08'),
(1007, 7, '2026-08-10'),
(1008, 8, '2026-08-11'),
(1009, 2, '2026-08-13'),
(1010, 10, '2026-08-15'),
(1011, 3, '2026-08-17'),
(1012, 6, '2026-08-18'),
(1013, 7, '2026-08-20'),
(1014, 8, '2026-08-21'),
(1015, 1, '2026-08-22');

INSERT INTO order_items (order_item_id, order_id, product_id, quantity) VALUES
(1, 1001, 101, 2),
(2, 1001, 105, 1),
(3, 1002, 102, 1),
(4, 1002, 109, 3),
(5, 1003, 108, 1),
(6, 1003, 112, 2),
(7, 1004, 103, 1),
(8, 1004, 111, 2),
(9, 1005, 107, 1),
(10, 1005, 106, 2),
(11, 1006, 104, 1),
(12, 1006, 109, 5),
(13, 1007, 102, 2),
(14, 1007, 105, 1),
(15, 1008, 110, 1),
(16, 1008, 101, 2),
(17, 1009, 108, 1),
(18, 1009, 111, 1),
(19, 1010, 107, 2),
(20, 1010, 105, 2),
(21, 1011, 103, 2),
(22, 1011, 109, 4),
(23, 1012, 106, 3),
(24, 1012, 110, 1),
(25, 1013, 101, 1),
(26, 1013, 102, 1),
(27, 1014, 112, 1),
(28, 1014, 105, 3),
(29, 1015, 104, 1),
(30, 1015, 111, 2);
