DROP DATABASE IF EXISTS canteen_db;

CREATE DATABASE canteen_db;

USE canteen_db;

-- Create menu_items table first
CREATE TABLE menu_items (
    item_id INT PRIMARY KEY,
    item_name VARCHAR(100),
    price DECIMAL(10,2),
    stock INT
);

-- Create orders table with foreign key
CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    item_id INT,
    quantity INT,
    order_date DATE,
    CONSTRAINT fk_orders_menu_item
        FOREIGN KEY (item_id) REFERENCES menu_items(item_id)
);

-- Insert 6 fictional canteen items
INSERT INTO menu_items (item_id, item_name, price, stock)
VALUES
(1, 'Samosa', 15.00, 30),
(2, 'Sandwich', 40.00, 50),
(3, 'Tea', 10.00, 80),
(4, 'Burger', 60.00, 40),
(5, 'Pizza', 80.00, 20),
(6, 'Dhokla', 30.00, 100);
