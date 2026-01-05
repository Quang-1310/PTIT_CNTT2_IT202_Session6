DROP database session06_ex1;
CREATE database session06_ex1;

use session06_ex1;

CREATE table customers(
	customer_id int primary key auto_increment,
    full_name varchar(255) not null,
    city varchar(255) not null
);

CREATE table orders(
	order_id int primary key auto_increment,
    customer_id int,
    order_date Date,
    status enum('pending', 'completed', 'cancelled')
);

INSERT INTO customers (full_name, city) VALUES
('Nguyen Van An', 'Ha Noi'),
('Tran Thi Binh', 'Da Nang'),
('Le Van Cuong', 'Ho Chi Minh'),
('Pham Thi Dao', 'Ha Noi'),
('Hoang Van Em', 'Can Tho');

INSERT INTO orders (customer_id, order_date, status) VALUES
(1, '2025-01-01', 'completed'),
(2, '2025-01-03', 'pending'),
(3, '2025-01-05', 'completed'),
(1, '2025-01-07', 'cancelled'),
(2, '2025-01-09', 'completed');

SELECT o.*, c.full_name 
FROM orders as o
JOIN customers as c ON o.customer_id = c.customer_id;

SELECT c.full_name, COUNT(o.order_id) as total_order
FROM customers as c
LEFT JOIN orders as o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.full_name;

SELECT c.full_name, COUNT(o.order_id) as total_order
FROM customers as c
LEFT JOIN orders as o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.full_name
HAVING COUNT(o.order_id) >= 1;

