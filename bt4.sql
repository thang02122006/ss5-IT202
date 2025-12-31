DROP DATABASE IF EXISTS ss5_bai4;
CREATE DATABASE ss5_bai4;
USE ss5_bai4;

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
('Speaker', 150000, 12, 15, 'ACTIVE');

select *
from products 
order by sold_quantity asc 
limit 5 offset 0;

select *
from products 
order by sold_quantity asc 
limit 3 offset 5;

select *
from products 
where price < 200000
order by price asc;
 