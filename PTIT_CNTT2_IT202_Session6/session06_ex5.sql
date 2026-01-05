CREATE database session06_ex5;
drop database session06_ex5;
use session06_ex5;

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
    c.full_name, 
    COUNT(o.order_id) AS total_orders,        
    ifnull(SUM(o.total_amount), 0) as total_spent,        
    ifnull(AVG(o.total_amount), 0) as average_order_value  
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.full_name;

SELECT 
    c.full_name, 
    COUNT(o.order_id) AS total_orders,        
    ifnull(SUM(o.total_amount), 0) as total_spent,        
    ifnull(AVG(o.total_amount), 0) as average_order_value  
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.full_name
HAVING COUNT(o.order_id) >= 3 and SUM(o.total_amount) > 10000000
ORDER BY total_spent desc;






