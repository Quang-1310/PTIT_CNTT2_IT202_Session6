CREATE database session06_ex6;

use session06_ex6;

CREATE table customers(
	customer_id int primary key auto_increment,
    full_name varchar(255) not null,
    city varchar(255) not null
);

CREATE table orders(
	order_id int primary key auto_increment,
    customer_id int,
    order_date Date,
    status enum('pending', 'completed', 'cancelled'),
    total_amount decimal(10,2) check(total_amount >= 0)
);

CREATE table products(
	product_id int primary key auto_increment,
    product_name varchar(255) not null,
    price decimal(10,2) check(price >= 0)
);

CREATE table order_item(
	order_item_id int primary key auto_increment,
    order_id int,
    product_id int,
    quantity int check(quantity >= 0)
);

INSERT INTO customers (full_name, city) VALUES
('Nguyen Van An', 'Ha Noi'),
('Tran Thi Binh', 'Da Nang'),
('Le Van Cuong', 'Ho Chi Minh'),
('Pham Thi Dao', 'Ha Noi'),
('Hoang Van Em', 'Can Tho');

INSERT INTO orders (customer_id, order_date, status, total_amount) VALUES
(1, '2025-01-01', 'completed',10000000),
(2, '2025-01-01', 'completed', 2000000),
(3, '2025-01-05', 'completed',1400000),
(1, '2025-01-02', 'completed', 20000000),
(2, '2025-01-05', 'completed', 3600000),
(1, '2025-01-01', 'completed', 5000000),
(1, '2025-01-02', 'completed', 7000000),
(1, '2025-01-03', 'completed', 2000000);

INSERT INTO products (product_name, price) VALUES
('iPhone 15 Pro Max', 30000000),
('Samsung Galaxy S24', 25000000),
('MacBook Air M2', 22000000),
('Chuột Logitech G502', 1200000),
('Bàn phím cơ Akko', 1500000);

INSERT INTO order_item (order_id, product_id, quantity) VALUES
(1, 1, 1), 
(1, 4, 10), 
(2, 2, 1),
(3, 5, 1), 
(4, 1, 1);

SELECT 
    p.product_name, 
    SUM(oi.quantity) AS total_quantity,             
    SUM(oi.quantity * p.price) AS total_revenue,         
    AVG(p.price) AS average_price               
FROM products p
JOIN order_item oi ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name;

SELECT 
    p.product_name, 
    SUM(oi.quantity) AS total_quantity,             
    SUM(oi.quantity * p.price) AS total_revenue,         
    AVG(p.price) AS average_price               
FROM products p
JOIN order_item oi ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name
HAVING total_quantity >= 10;

SELECT 
    p.product_name, 
    SUM(oi.quantity) AS total_quantity,             
    SUM(oi.quantity * p.price) AS total_revenue,         
    AVG(p.price) AS average_price               
FROM products p
JOIN order_item oi ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name                      
ORDER BY total_revenue DESC                             
LIMIT 5; 

                                             






