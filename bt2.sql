DROP DATABASE IF EXISTS ss5_bai2;
CREATE DATABASE ss5_bai2;
USE ss5_bai2;

CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(200),
    email VARCHAR(200),
    city VARCHAR(200),
    status VARCHAR(20) -- ACTIVE, INACTIVE
);

INSERT INTO customers (full_name, email, city, status) VALUES
('Tien', 'Tien@gmail.com', 'Ha Noi', 'INACTIVE'),
('Linh', 'Linh@gmail.com', 'Da Nang', 'ACTIVE'),
('Hung', 'Hung@gmail.com', 'Ho Chi Minh', 'ACTIVE'),
('Thao', 'Thao@gmail.com', 'Ha Noi', 'ACTIVE'),
('Chien', 'Chien@gmail.com', 'Can Tho', 'INACTIVE'),
('Duyen', 'Duyen@gmail.com', 'Hai Phong', 'ACTIVE');

select *
from customers;

select *
from customers
where city = 'Ho Chi Minh';

select *
from customers
where status = 'ACTIVE' and city = 'Ha Noi';

select *
from customers
ORDER BY full_name ASC;