DROP DATABASE IF EXISTS ss5_bai5;
CREATE DATABASE ss5_bai5;
USE ss5_bai5;

CREATE TABLE products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100),
    price DECIMAL(10,2),
    stock INT,
    sold_quantity INT DEFAULT 0,
    status VARCHAR(20) 
);

INSERT INTO products (product_name, price, stock, sold_quantity,  status) VALUES
('Laptop', 1500000, 10, 5, 'ACTIVE'),
('Mouse', 20000, 100, 40, 'ACTIVE'),
('Keyboard', 50000, 50, 20, 'ACTIVE'),
('Monitor', 300000, 20, 10, 'ACTIVE'),
('Printer', 200000, 0, 0, 'INACTIVE'),
('USB Cable', 10000, 200, 60, 'ACTIVE'),
('Webcam', 80000, 15, 8, 'ACTIVE'),
('Headphone', 120000, 0, 0, 'INACTIVE'),
('Tablet', 600000, 8, 6, 'ACTIVE'),
('Speaker', 150000, 12, 15, 'ACTIVE'),
('Smartphone', 700000, 25, 12, 'ACTIVE'),
('Router Wifi', 180000, 30, 10, 'ACTIVE'),
('External HDD', 950000, 18, 7, 'ACTIVE'),
('Power Bank', 220000, 40, 22, 'ACTIVE'),
('Scanner', 350000, 5, 1, 'INACTIVE');

select *
from products
where status = 'active'
limit 5 offset 0;

select *
from products
where status = 'active'
limit 5 offset 5;

select *
from products
where status = 'active'
limit 5 offset 10;