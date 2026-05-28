CREATE DATABASE food_delivery_db;
USE food_delivery_db;
CREATE TABLE customers (

    customer_id INT AUTO_INCREMENT PRIMARY KEY,

    customer_name VARCHAR(100),

    phone VARCHAR(15),

    address VARCHAR(255)

);
CREATE TABLE restaurants (

    restaurant_id INT AUTO_INCREMENT PRIMARY KEY,

    restaurant_name VARCHAR(100),

    location VARCHAR(255)

);
CREATE TABLE food_items (

    food_id INT AUTO_INCREMENT PRIMARY KEY,

    restaurant_id INT,

    food_name VARCHAR(100),

    price DECIMAL(10,2),

    FOREIGN KEY (restaurant_id)
    REFERENCES restaurants(restaurant_id)

);
CREATE TABLE orders (

    order_id INT AUTO_INCREMENT PRIMARY KEY,

    customer_id INT,

    food_id INT,

    quantity INT,

    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (customer_id)
    REFERENCES customers(customer_id),

    FOREIGN KEY (food_id)
    REFERENCES food_items(food_id)

);
CREATE TABLE payments (

    payment_id INT AUTO_INCREMENT PRIMARY KEY,

    order_id INT,

    amount DECIMAL(10,2),

    payment_method VARCHAR(50),

    FOREIGN KEY (order_id)
    REFERENCES orders(order_id)

);
INSERT INTO customers(customer_name, phone, address)
VALUES
('Manikandan', '9876543210', 'Chennai'),
('Rahul', '9876543211', 'Bangalore');

INSERT INTO restaurants(restaurant_name, location)
VALUES
('Food Palace', 'Chennai'),
('Spicy Hub', 'Bangalore');

INSERT INTO food_items(restaurant_id, food_name, price)
VALUES
(1, 'Burger', 120),
(1, 'Pizza', 250),
(2, 'Fried Rice', 180);

INSERT INTO orders(customer_id, food_id, quantity)
VALUES
(1, 1, 2),
(2, 3, 1);

INSERT INTO payments(order_id, amount, payment_method)
VALUES
(1, 240, 'UPI'),
(2, 180, 'Card');

SELECT * FROM customers;
SELECT * FROM restaurants;
SELECT * FROM food_items;

SELECT

customers.customer_name,
food_items.food_name,
orders.quantity,
food_items.price

FROM orders

JOIN customers
ON orders.customer_id = customers.customer_id

JOIN food_items
ON orders.food_id = food_items.food_id;

SELECT

customers.customer_name,

SUM(food_items.price * orders.quantity)
AS total_amount

FROM orders

JOIN customers
ON orders.customer_id = customers.customer_id

JOIN food_items
ON orders.food_id = food_items.food_id

GROUP BY customers.customer_name;

CREATE VIEW order_summary AS

SELECT

customers.customer_name,
food_items.food_name,
orders.quantity

FROM orders

JOIN customers
ON orders.customer_id = customers.customer_id

JOIN food_items
ON orders.food_id = food_items.food_id;

SELECT * FROM order_summary;



CREATE PROCEDURE GetCustomerOrders()


SELECT

customers.customer_name,
food_items.food_name,
orders.quantity

FROM orders

JOIN customers
ON orders.customer_id = customers.customer_id

JOIN food_items
ON orders.food_id = food_items.food_id;



CALL GetCustomerOrders();




CREATE TRIGGER check_quantity

BEFORE INSERT ON orders

FOR EACH ROW


IF NEW.quantity <= 0 THEN

SIGNAL SQLSTATE '45000'
SET MESSAGE_TEXT = 'Quantity must be greater than zero';

END IF;

