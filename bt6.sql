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
('Laptop', 2900000, 10, 5, 'ACTIVE'),
('Mouse', 2000000, 100, 40, 'ACTIVE'),
('Keyboard', 5000000, 50, 20, 'ACTIVE'),
('Monitor', 3000000, 20, 10, 'ACTIVE'),
('Printer', 2000000, 0, 0, 'INACTIVE'),
('USB Cable', 1000000, 200, 60, 'ACTIVE'),
('Webcam', 2700000, 15, 8, 'ACTIVE'),
('Headphone', 1200000, 0, 0, 'INACTIVE'),
('Tablet', 6000000, 8, 6, 'ACTIVE'),
('Speaker', 1500000, 12, 15, 'ACTIVE'),
('Smartphone', 7000000, 25, 12, 'ACTIVE'),
('Router Wifi', 1800000, 30, 10, 'ACTIVE'),
('External HDD', 9500000, 18, 7, 'ACTIVE'),
('Power Bank', 2200000, 40, 22, 'ACTIVE'),
('Scanner', 2500000, 5, 1, 'INACTIVE');

select *
from products
where status = 'active' and price between 1000000 and 3000000
order by price desc
limit 5 offset 0;

select *
from products
where status = 'active' and price between 1000000 and 3000000
order by price desc
limit 5 offset 5;