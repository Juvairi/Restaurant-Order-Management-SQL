CREATE DATABASE restaurants;
USE restaurants;
CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50),
    phone VARCHAR(15),
    email VARCHAR(50)
);
CREATE TABLE seating_tables (
    table_id INT PRIMARY KEY AUTO_INCREMENT,
    table_number INT,
    capacity INT,
    status VARCHAR(20)
);
CREATE TABLE staff (
    staff_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50),
    role VARCHAR(30)   
);
CREATE TABLE food_groups (
    group_id INT PRIMARY KEY AUTO_INCREMENT,
    group_name VARCHAR(50) 
);
CREATE TABLE menu_items (
    item_id INT PRIMARY KEY AUTO_INCREMENT,
    item_name VARCHAR(50),
    food_type VARCHAR(10),   
    cuisine VARCHAR(30),     
    price DECIMAL(10,2),
    group_id INT,
    FOREIGN KEY (group_id) REFERENCES food_groups(group_id)
);
CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    table_id INT,
    staff_id INT,
    status VARCHAR(20),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (table_id) REFERENCES seating_tables(table_id),
    FOREIGN KEY (staff_id) REFERENCES staff(staff_id)
);
CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    item_id INT,
    quantity INT,
    price DECIMAL(10,2),

    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (item_id) REFERENCES menu_items(item_id)
);
CREATE TABLE bills (
    bill_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    total_amount DECIMAL(10,2),
    tax DECIMAL(10,2),
    final_amount DECIMAL(10,2),

    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);
CREATE TABLE payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    bill_id INT,
    method VARCHAR(20),
    status VARCHAR(20),

    FOREIGN KEY (bill_id) REFERENCES bills(bill_id)
);
CREATE TABLE reservations (
    reservation_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    table_id INT,
    date DATE,
    time TIME,

    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (table_id) REFERENCES seating_tables(table_id)
);
CREATE TABLE inventory (
    inventory_id INT PRIMARY KEY AUTO_INCREMENT,
    item_name VARCHAR(50),
    quantity INT,
    unit VARCHAR(20)
);
INSERT INTO food_groups (group_name) VALUES
('Tiffin'),
('Rice'),
('Noodles'),
('Biryani'),
('Starter'),
('Beverages');

INSERT INTO menu_items (item_name, price, food_type, cuisine, group_id) VALUES

-- IDLI 
('Idli',15,'Veg','South Indian',1),
('Podi Idli',20,'Veg','South Indian',1),

-- DOSA
('Dosa',15,'Veg','South Indian',1),
('Podi Dosa',20,'Veg','South Indian',1),
('Onion Dosa',25,'Veg','South Indian',1),

-- UTTAPAM
('Plain Uttapam',40,'Veg','South Indian',1),
('Onion Uttapam',50,'Veg','South Indian',1),
('Podi Uttapam',40,'Veg','South Indian',1),

-- ROAST
('Plain Roast',50,'Veg','South Indian',1),
('Ghee Roast',60,'Veg','South Indian',1),
('Onion Roast',65,'Veg','South Indian',1),

-- RICE
('Veg Fried Rice',90,'Veg','Chinese',2),
('Mushroom Fried Rice',100,'Veg','Chinese',2),
('Paneer Fried Rice',100,'Veg','Chinese',2),
('Egg Fried Rice',100,'Non-Veg','Chinese',2),
('Chicken Fried Rice',120,'Non-Veg','Chinese',2),

-- NOODLES
('Veg Noodles',90,'Veg','Chinese',3),
('Mushroom Noodles',120,'Veg','Chinese',3),
('Paneer Noodles',120,'Veg','Chinese',3),

-- BIRYANI
('Veg Biryani',100,'Veg','South Indian',4),
('Mushroom Biryani',120,'Veg','South Indian',4),
('Chicken Biryani',150,'Non-Veg','South Indian',4);
INSERT INTO menu_items (item_name, price, food_type, cuisine, group_id) VALUES
-- STARTERS
('Paneer Manchurian',120,'Veg','Chinese',5),
('Mushroom Manchurian',110,'Veg','Chinese',5),
('Chicken Manchurian',140,'Non-Veg','Chinese',5),
('Paneer Fry',130,'Veg','South Indian',5),
('Mushroom Fry',120,'Veg','South Indian',5),
('Chicken Fry',150,'Non-Veg','South Indian',5),

--  BEVERAGES
('Apple Juice',70,'Veg','Beverages',6),
('Orange Juice',50,'Veg','Beverages',6),
('Lemon Juice',20,'Veg','Beverages',6),
('Watermelon Juice',50,'Veg','Beverages',6),
('Pomegranate Juice',80,'Veg','Beverages',6),

('Tea',20,'Veg','Beverages',6),
('Coffee',20,'Veg','Beverages',6);

INSERT INTO customers (name, phone, email) VALUES
('Aisha','9000000001','a1@gmail.com'),
('Rahul','9000000002','a2@gmail.com'),
('John','9000000003','a3@gmail.com'),
('Priya','9000000004','a4@gmail.com'),
('Arun','9000000005','a5@gmail.com'),
('Meena','9000000006','a6@gmail.com'),
('Kiran','9000000007','a7@gmail.com'),
('Ravi','9000000008','a8@gmail.com'),
('Sneha','9000000009','a9@gmail.com'),
('Vijay','9000000010','a10@gmail.com'),
('Ajay','9000000011','a11@gmail.com'),
('Divya','9000000012','a12@gmail.com'),
('Sita','9000000013','a13@gmail.com'),
('Ram','9000000014','a14@gmail.com'),
('Anu','9000000015','a15@gmail.com');
INSERT INTO seating_tables (table_number, capacity, status) VALUES
(1,2,'Available'),
(2,4,'Occupied'),
(3,6,'Reserved'),
(4,2,'Available'),
(5,4,'Occupied'),
(6,6,'Available'),
(7,2,'Reserved'),
(8,4,'Available'),
(9,6,'Occupied'),
(10,2,'Available'),
(11,4,'Reserved'),
(12,6,'Available'),
(13,2,'Occupied'),
(14,4,'Available'),
(15,6,'Reserved');
INSERT INTO staff (name, role) VALUES
('Staff1','Waiter'),
('Staff2','Waiter'),
('Staff3','Chef'),
('Staff4','Manager'),
('Staff5','Chef'),
('Staff6','Waiter'),
('Staff7','Waiter'),
('Staff8','Chef'),
('Staff9','Manager'),
('Staff10','Waiter'),
('Staff11','Chef'),
('Staff12','Waiter'),
('Staff13','Manager'),
('Staff14','Chef'),
('Staff15','Waiter');

INSERT INTO orders (customer_id, table_id, staff_id, status) VALUES
(1,1,1,'Pending'),
(2,2,2,'Served'),
(3,3,3,'Pending'),
(4,4,4,'Served'),
(5,5,5,'Pending'),
(6,6,6,'Served'),
(7,7,7,'Pending'),
(8,8,8,'Served'),
(9,9,9,'Pending'),
(10,10,10,'Served'),
(11,11,11,'Pending'),
(12,12,12,'Served'),
(13,13,13,'Pending'),
(14,14,14,'Served'),
(15,15,15,'Pending');

INSERT INTO order_items (order_id, item_id, quantity, price) VALUES
(1,1,2,30),    -- Idli
(2,3,1,15),    -- Dosa
(3,5,2,50),    -- Onion Dosa
(4,7,1,50),    -- Onion Uttapam
(5,10,1,60),   -- Ghee Roast
(6,12,1,90),   -- Veg Fried Rice
(7,15,1,120),  -- Chicken Fried Rice
(8,17,1,90),   -- Veg Noodles
(9,18,1,120),  -- Mushroom Noodles
(10,20,1,100), -- Veg Biryani
(11,22,1,150), -- Chicken Biryani
(12,24,1,110), -- Mushroom Manchurian
(13,26,1,130), -- Paneer Fry
(14,30,2,40),  -- Lemon Juice
(15,35,2,40);  -- Coffee

INSERT INTO bills (order_id, total_amount, tax, final_amount) VALUES
(1,30,3,33),
(2,15,2,17),
(3,50,5,55),
(4,60,6,66),
(5,100,10,110),
(6,240,24,264),
(7,120,12,132),
(8,120,12,132),
(9,280,28,308),
(10,130,13,143),
(11,70,7,77),
(12,100,10,110),
(13,60,6,66),
(14,20,2,22),
(15,40,4,44);

INSERT INTO payments (bill_id, method, status) VALUES
(1,'Cash','Paid'),
(2,'UPI','Paid'),
(3,'Card','Paid'),
(4,'Cash','Paid'),
(5,'UPI','Pending'),
(6,'Card','Paid'),
(7,'Cash','Paid'),
(8,'UPI','Paid'),
(9,'Card','Pending'),
(10,'Cash','Paid'),
(11,'UPI','Paid'),
(12,'Card','Paid'),
(13,'Cash','Pending'),
(14,'UPI','Paid'),
(15,'Card','Paid');

INSERT INTO reservations (customer_id, table_id, date, time) VALUES
(1,1,'2026-04-01','18:00:00'),
(2,2,'2026-04-01','19:00:00'),
(3,3,'2026-04-02','18:30:00'),
(4,4,'2026-04-02','20:00:00'),
(5,5,'2026-04-03','19:30:00'),
(6,6,'2026-04-03','18:00:00'),
(7,7,'2026-04-04','20:00:00'),
(8,8,'2026-04-04','19:00:00'),
(9,9,'2026-04-05','18:30:00'),
(10,10,'2026-04-05','20:30:00'),
(11,11,'2026-04-06','18:00:00'),
(12,12,'2026-04-06','19:00:00'),
(13,13,'2026-04-07','20:00:00'),
(14,14,'2026-04-07','18:30:00'),
(15,15,'2026-04-08','19:30:00');

INSERT INTO inventory (item_name, quantity, unit) VALUES
('Rice',50,'kg'),
('Oil',20,'liters'),
('Onion',30,'kg'),
('Tomato',25,'kg'),
('Potato',40,'kg'),
('Chicken',50,'kg'),
('Paneer',20,'kg'),
('Mushroom',15,'kg'),
('Spices',10,'kg'),
('Salt',5,'kg'),
('Sugar',10,'kg'),
('Milk',30,'liters'),
('Tea Powder',5,'kg'),
('Coffee Powder',5,'kg'),
('Flour',25,'kg');

-- 1 Insert new customer
INSERT INTO customers (name, phone, email)
VALUES ('Ali', '9000000000', 'ali@gmail.com');

-- 2 Update item price
UPDATE menu_items
SET price = 10
WHERE item_id = 1;

-- 3 Increase all prices by 5 due to cylinder issue
UPDATE menu_items
SET price = price + 5;
SET SQL_SAFE_UPDATES = 0;


-- 4 Delete a menu item
DELETE FROM menu_items
WHERE item_name = 'Podi Idli';

-- 5 Delete served orders
DELETE FROM orders
WHERE status = 'Served';

-- 6 Add new column
ALTER TABLE customers
ADD address VARCHAR(100);

-- 7 Modify column
ALTER TABLE customers
MODIFY phone VARCHAR(20);

-- 8 Drop column
ALTER TABLE customers
DROP COLUMN address;

-- 9 Update order status
UPDATE orders
SET status = 'Served'
WHERE order_id = 1;

-- 10 Delete pending payments when balance got received
DELETE FROM payments
WHERE status = 'Pending';

-- 1 View all menu items
SELECT * FROM menu_items;

-- 2 Show item name and price
SELECT item_name, price FROM menu_items;

-- 3 Find all veg items
SELECT * FROM menu_items WHERE food_type = 'Veg';

-- 4 Find items above ₹100
SELECT * FROM menu_items WHERE price > 100;

-- 7 Find pending orders
SELECT * FROM orders WHERE status = 'Pending';

-- 8 Find available tables
SELECT * FROM seating_tables WHERE status = 'Available';

-- 9 Staff who are chefs
SELECT * FROM staff WHERE role = 'Chef';

-- 10 Items starting with 'D'
SELECT * FROM menu_items WHERE item_name LIKE 'D%';

-- 11 Manager retired
ALTER TABLE staff
ADD status VARCHAR(20);

UPDATE staff
SET status = 'Retired'
WHERE staff_id = 3;

DELIMITER $$

CREATE TRIGGER check_staff_active
BEFORE INSERT ON orders
FOR EACH ROW
BEGIN
    DECLARE staff_status VARCHAR(20);

    SELECT status INTO staff_status
    FROM staff
    WHERE staff_id = NEW.staff_id;

    IF staff_status = 'Retired' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Cannot assign retired staff to orders';
    END IF;

END $$

DELIMITER ;

-- 12 Highest selling item

SELECT m.item_name, SUM(oi.quantity)
FROM order_items oi
JOIN menu_items m ON oi.item_id = m.item_id
GROUP BY m.item_name
ORDER BY SUM(oi.quantity) DESC
LIMIT 3;

-- 13 Find items never ordered
SELECT item_name
FROM menu_items
WHERE item_id NOT IN (
    SELECT item_id FROM order_items
);



-- 14 Total sales per item

SELECT m.item_name, SUM(oi.quantity)
FROM order_items oi
JOIN menu_items m ON oi.item_id = m.item_id
GROUP BY m.item_name;

-- 15 Find total revenue per order
SELECT order_id, SUM(price)
FROM order_items
GROUP BY order_id;

-- 16 Find total number of reservations per day
SELECT date, COUNT(*)
FROM reservations
GROUP BY date;

-- 17 Find staff who handled more than 3 orders
SELECT staff_id, COUNT(*)
FROM orders
GROUP BY staff_id
HAVING COUNT(*) > 3;

-- 18 Find items with price between 50 and 100
SELECT item_name, price
FROM menu_items
WHERE price BETWEEN 50 AND 100;

-- 19 Find currently occupied tables
SELECT table_number
FROM seating_tables
WHERE status = 'Occupied';

-- 20 Find today's reservations
SELECT *
FROM reservations
WHERE date = CURDATE();

-- 21 Find total sales today
SELECT SUM(final_amount)
FROM bills
WHERE DATE(NOW()) = CURDATE();

-- 22 Find low stock items (inventory alert)
SELECT *
FROM inventory
WHERE quantity < 10;

-- 23 Most profitable item
SELECT 
    m.item_name,
    SUM(oi.quantity * m.price) AS total_revenue
FROM order_items oi
JOIN menu_items m ON oi.item_id = m.item_id
GROUP BY m.item_name
ORDER BY total_revenue DESC
LIMIT 5;
