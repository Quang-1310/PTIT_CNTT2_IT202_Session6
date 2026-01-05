CREATE database session06_ex3;

use session06_ex3;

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
(1, '2025-01-01', 'completed',10000000),
(2, '2025-01-01', 'completed', 2000000),
(3, '2025-01-05', 'completed',1400000),
(1, '2025-01-02', 'completed', 20000000),
(2, '2025-01-05', 'completed', 3600000);

SELECT order_date, SUM(total_amount)
FROM orders
GROUP BY order_date; 

SELECT order_date, COUNT(customer_id) as total_order
FROM orders
GROUP BY order_date;

SELECT order_date, SUM(total_amount) as total_amount
FROM orders
GROUP BY order_date
HAVING SUM(total_amount) > 10000000;








