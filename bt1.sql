DROP DATABASE IF EXISTS ss5_bai1;
CREATE DATABASE ss5_bai1;
USE ss5_bai1;

CREATE TABLE products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100),
    price DECIMAL(10,2),
    stock INT,
    status VARCHAR(20) -- ACTIVE, INACTIVE
);

INSERT INTO products (product_name, price, stock, status) VALUES
('Laptop', 1500000, 10, 'ACTIVE'),
('Mouse', 20000, 100, 'ACTIVE'),
('Keyboard', 50000, 50, 'ACTIVE'),
('Monitor', 300000, 20, 'ACTIVE'),
('Printer', 200000, 0, 'INACTIVE'),
('USB Cable', 10000, 200, 'ACTIVE'),
('Webcam', 80000, 15, 'ACTIVE'),
('Headphone', 120000, 0, 'INACTIVE'),
('Tablet',  600000, 8, 'ACTIVE'),
('Speaker', 150000, 12, 'ACTIVE');

SELECT *
FROM products;

Select *
FROM products
where status = 'active';

select *
from products
where price > 1000000;

select *
from products 
where status = 'ACTIVE'
order by price asc;