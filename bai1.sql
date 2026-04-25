-- 1. TẠO BẢNG VỚI CÁC RÀNG BUỘC
CREATE TABLE customers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    address VARCHAR(255),
    customer_type ENUM('Normal', 'VIP') DEFAULT 'Normal'
);

CREATE TABLE products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    price DECIMAL(10, 2) CHECK (price >= 0),
    stock INT CHECK (stock >= 0)
);

CREATE TABLE orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE,
    status ENUM('completed', 'cancelled') DEFAULT 'completed',
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

CREATE TABLE order_details (
    id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT CHECK (quantity > 0),
    total_price DECIMAL(10, 2),
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

-- 2. THÊM DỮ LIỆU
INSERT INTO customers (full_name, phone, address, customer_type) VALUES
('Nguyen Van A', '0901', 'Hanoi', 'VIP'),
('Tran Thi B', '0902', 'HCM', 'VIP'),
('Le Van C', '0903', 'Da Nang', 'Normal'),
('Pham Thi D', '0904', 'Hue', 'Normal'),
('Hoang Van E', '0905', 'Can Tho', 'Normal'),
('Ngo Thi F', '0906', 'Hai Phong', 'Normal'), 
('Do Van G', '0907', 'Vinh', 'Normal');      

INSERT INTO products (product_name, category, price, stock) VALUES
('iPhone 15', 'Electronics', 1000, 10),
('Samsung S23', 'Electronics', 900, 5),
('Macbook Pro', 'Electronics', 2000, 0),
('T-Shirt', 'Fashion', 20, 50),
('Jeans', 'Fashion', 40, 30),
('Jacket', 'Fashion', 60, 20),
('Bread', 'Food', 2, 100),
('Milk', 'Food', 3, 80),
('Snack', 'Food', 1, 200),
('Coke', 'Food', 1, 150);

INSERT INTO orders (customer_id, order_date, status) VALUES
(1, '2023-10-01', 'completed'),
(2, '2023-10-02', 'completed'),
(3, '2023-10-03', 'cancelled'),
(4, '2023-10-04', 'completed'),
(5, '2023-10-05', 'completed');

INSERT INTO order_details (order_id, product_id, quantity, total_price) VALUES
(1, 1, 1, 1000), (1, 4, 2, 40), (1, 7, 5, 10), 
(2, 2, 1, 900), (2, 5, 1, 40), (2, 8, 2, 6),   
(3, 1, 1, 1000), (3, 10, 10, 10),              
(4, 4, 3, 60), (4, 9, 2, 2),                   
(5, 5, 1, 40), (5, 6, 1, 60);                  

-- 3. CẬP NHẬT KHO
UPDATE products 
SET stock = stock - 5 
WHERE id = 1;