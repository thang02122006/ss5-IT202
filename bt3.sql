
DROP DATABASE IF EXISTS ss5_bai3;
CREATE DATABASE ss5_bai3;
USE ss5_bai3;

CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY, 
    customer_id INT NOT NULL,    
    total_amount DECIMAL(10,2) NOT NULL, 
    order_date DATE NOT NULL,   
    status ENUM('pending', 'completed', 'cancelled') 
           NOT NULL DEFAULT 'pending'   
);

INSERT INTO orders (customer_id, total_amount, order_date, status) VALUES
(1, 15000000.00, '2024-01-05', 'pending'),
(2, 25000000.50, '2024-01-06', 'completed'),
(3,  8900000.00, '2024-01-07', 'cancelled'),
(1, 32000000.75, '2024-01-08', 'completed'),
(4,  4500000.00, '2024-01-09', 'pending'),
(2, 17500000.00, '2024-01-10', 'completed');

select *
from orders 
where status = 'completed';

select *
from orders
where total_amount > 5000000;

select *
from orders
limit 5 offset 0;

select *
from orders 
where status = 'completed'
order by total_amount desc
