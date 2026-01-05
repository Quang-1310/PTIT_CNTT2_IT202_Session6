DROP database session06_ex2;
CREATE database session06_ex2;

use session06_ex2;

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

INSERT INTO customers (full_name, city) VALUES
('Nguyen Van An', 'Ha Noi'),
('Tran Thi Binh', 'Da Nang'),
('Le Van Cuong', 'Ho Chi Minh'),
('Pham Thi Dao', 'Ha Noi'),
('Hoang Van Em', 'Can Tho');

INSERT INTO orders (customer_id, order_date, status, total_amount) VALUES
(1, '2025-01-01', 'completed',1000000),
(2, '2025-01-03', 'pending', 2000000),
(3, '2025-01-05', 'completed',1500000),
(1, '2025-01-07', 'cancelled', 20000000),
(2, '2025-01-09', 'completed', 3600000);

SELECT c.full_name, ifnull(SUM(o.total_amount), 0) as total
FROM customers as c
LEFT JOIN orders as o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.full_name;

SELECT c.full_name, MAX(o.total_amount) as max_price
FROM customers as c
LEFT JOIN orders as o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.full_name;

SELECT c.full_name, ifnull(SUM(o.total_amount), 0) as total
FROM customers as c
LEFT JOIN orders as o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.full_name
ORDER BY total desc;





