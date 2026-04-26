CREATE DATABASE minimart_db;
USE minimart_db;

CREATE TABLE customers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(255) NOT NULL,
    phone VARCHAR(20),
    address VARCHAR(255),
    customer_type ENUM('Normal', 'VIP') DEFAULT 'Normal'
);

CREATE TABLE products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(255) NOT NULL,
    category VARCHAR(100),
    price DECIMAL(10, 2),
    stock INT DEFAULT 0
);

CREATE TABLE orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    status ENUM('completed', 'cancelled') DEFAULT 'completed',
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

CREATE TABLE order_details (
    id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT,
    total_price DECIMAL(10, 2),
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

INSERT INTO customers (full_name, phone, address, customer_type) VALUES
('Nguyễn Văn An', '0912345678', 'Hà Nội', 'VIP'),
('Trần Thị Bình', '0922345678', 'Đà Nẵng', 'VIP'),
('Lê Văn Cường', '0932345678', 'TP.HCM', 'Normal'),
('Phạm Thị Dung', '0942345678', 'Cần Thơ', 'Normal'),
('Hoàng Văn Em', '0952345678', 'Hải Phòng', 'Normal'),
('Vũ Thị Hoa', '0962345678', 'Huế', 'Normal'),
('Đỗ Văn Giang', '0972345678', 'Nha Trang', 'Normal');

INSERT INTO products (product_name, category, price, stock) VALUES
('Sữa tươi', 'Thực phẩm', 15000, 50),
('Bánh mì', 'Thực phẩm', 10000, 20),
('Trứng gà', 'Thực phẩm', 30000, 0),
('Nước suối', 'Đồ uống', 5000, 100),
('Bia Larue', 'Đồ uống', 12000, 48),
('Nước ngọt Coca', 'Đồ uống', 10000, 60),
('Bột giặt Omo', 'Hóa mỹ phẩm', 45000, 15),
('Dầu gội Sunsilk', 'Hóa mỹ phẩm', 55000, 10),
('Kem đánh răng', 'Hóa mỹ phẩm', 25000, 25),
('Xà phòng', 'Hóa mỹ phẩm', 12000, 30);

INSERT INTO orders (customer_id, order_date, status) VALUES
(1, '2024-03-01 08:30:00', 'completed'),
(2, '2024-03-01 09:45:00', 'completed'),
(3, '2024-03-02 10:15:00', 'completed'),
(4, '2024-03-02 14:20:00', 'cancelled'),
(5, '2024-03-03 16:00:00', 'completed');

INSERT INTO order_details (order_id, product_id, quantity, total_price) VALUES
(1, 1, 2, 30000), (1, 2, 1, 10000), (1, 4, 3, 15000),
(2, 5, 2, 24000), (2, 6, 2, 20000),
(3, 7, 1, 45000), (3, 8, 1, 55000),
(4, 9, 1, 25000),
(5, 1, 1, 15000), (5, 4, 2, 10000), (5, 10, 1, 12000), (5, 2, 2, 20000);

UPDATE products 
SET stock = stock - 5 
WHERE id = 1;

USE minimart_db;

SELECT * FROM products 
WHERE category = 'Nước giải khát' 
  AND price BETWEEN 10000 AND 50000 
  AND stock > 0;

SELECT * FROM customers 
WHERE full_name LIKE 'Nguyễn %' 
   OR address = 'Hà Nội';

SELECT o.id, o.order_date, o.status, c.full_name 
FROM orders o 
JOIN customers c ON o.customer_id = c.id 
ORDER BY o.order_date DESC;

SELECT c.full_name, o.order_date, p.product_name, od.quantity, p.price 
FROM customers c 
JOIN orders o ON c.id = o.customer_id 
JOIN order_details od ON o.id = od.order_id 
JOIN products p ON od.product_id = p.id;

SELECT * FROM customers 
WHERE id NOT IN (SELECT DISTINCT customer_id FROM orders);