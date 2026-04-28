DROP DATABASE IF EXISTS SalesManagement;
CREATE DATABASE SalesManagement;
USE SalesManagement;

CREATE TABLE Product (
    product_id VARCHAR(10) PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    manufacturer VARCHAR(100),
    price DECIMAL(15,0) NOT NULL,
    stock INT NOT NULL
);

CREATE TABLE Customer (
    customer_id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255),
    phone VARCHAR(20),
    address TEXT
);

CREATE TABLE Orders (
    order_id VARCHAR(10) PRIMARY KEY,
    order_date DATE,
    total_amount DECIMAL(15,0),
    customer_id VARCHAR(10),
    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id)
);

CREATE TABLE Order_Detail (
    order_id VARCHAR(10),
    product_id VARCHAR(10),
    quantity INT,
    price DECIMAL(15,0),

    PRIMARY KEY (order_id, product_id),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Product(product_id)
);

ALTER TABLE Orders
ADD note TEXT;

-- Đổi tên cột manufacturer → nha_san_xuat
ALTER TABLE Product
CHANGE manufacturer nha_san_xuat VARCHAR(100);

INSERT INTO Product VALUES
('P01', 'MacBook Air M2', 'Apple', 25000000, 10),
('P02', 'iPhone 15', 'Apple', 22000000, 15),
('P03', 'Dell XPS 13', 'Dell', 20000000, 8),
('P04', 'Asus ROG', 'Asus', 30000000, 5),
('P05', 'Logitech Mouse', 'Logitech', 500000, 50);

-- Customer
INSERT INTO Customer VALUES
('C01', 'Nguyễn Văn A', 'a@gmail.com', '0123456789', 'Hà Nội'),
('C02', 'Trần Thị B', 'b@gmail.com', '0123456790', 'HCM'),
('C03', 'Lê Văn C', 'c@gmail.com', NULL, 'Đà Nẵng'),
('C04', 'Phạm Thị D', 'd@gmail.com', '0123456792', 'Huế'),
('C05', 'Hoàng Văn E', 'e@gmail.com', NULL, 'Cần Thơ');

INSERT INTO Orders (order_id, order_date, total_amount, customer_id) VALUES
('DH001', '2024-01-01', 25000000, 'C01'),
('DH002', '2024-01-02', 22000000, 'C02'),
('DH003', '2024-01-03', 20000000, 'C01'),
('DH004', '2024-01-04', 30000000, 'C04'),
('DH005', '2024-01-05', 500000, 'C02');

INSERT INTO Order_Detail VALUES
('DH001', 'P01', 1, 25000000),
('DH002', 'P02', 1, 22000000),
('DH003', 'P03', 1, 20000000),
('DH004', 'P04', 1, 30000000),
('DH005', 'P05', 1, 500000);

SET SQL_SAFE_UPDATES = 0;
UPDATE Product
SET price = price * 1.1
WHERE nha_san_xuat = 'Apple';

DELETE FROM Customer
WHERE phone IS NULL;

SELECT *
FROM Product
WHERE price BETWEEN 10000000 AND 20000000;

SELECT p.product_name
FROM Order_Detail od
JOIN Product p ON od.product_id = p.product_id
WHERE od.order_id = 'DH001';

SELECT DISTINCT c.*
FROM Customer c
JOIN Orders o ON c.customer_id = o.customer_id
JOIN Order_Detail od ON o.order_id = od.order_id
JOIN Product p ON od.product_id = p.product_id
WHERE p.product_name = 'MacBook Air M2';

DROP TABLE Order_Detail;
DROP TABLE Orders;