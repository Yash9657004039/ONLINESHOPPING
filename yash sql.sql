CREATE DATABASE OnlineShopping;
USE OnlineShopping;

CREATE TABLE Users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(100) NOT NULL,
    phone VARCHAR(15),
    address TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE Categories (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100) NOT NULL
);

CREATE TABLE Products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(150) NOT NULL,
    description TEXT,
    price DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL,
    category_id INT,
    FOREIGN KEY (category_id) REFERENCES Categories(category_id)
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount DECIMAL(10,2),
    status VARCHAR(50) DEFAULT 'Pending',
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);

CREATE TABLE Payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    payment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    amount DECIMAL(10,2),
    payment_method VARCHAR(50),
    payment_status VARCHAR(50),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);

INSERT INTO Categories (category_name)
VALUES ('Electronics'), ('Clothing'), ('Books');

INSERT INTO Products (product_name, description, price, stock, category_id)
VALUES 
('Laptop', 'Gaming Laptop', 75000.00, 10, 1),
('T-Shirt', 'Cotton T-Shirt', 500.00, 50, 2),
('SQL Book', 'Learn SQL', 300.00, 30, 3);

SELECT * FROM Products;

SELECT p.product_name, p.price, c.category_name
FROM Products p
JOIN Categories c ON p.category_id = c.category_id;

INSERT INTO Users (full_name, email, password)
VALUES ('John', 'john@example.com', '12345');

SELECT * FROM Users;

INSERT INTO Orders (user_id, total_amount, status)
VALUES (1, 75500.00, 'Confirmed');

SELECT o.order_id, u.full_name, o.total_amount, o.status
FROM Orders o
JOIN Users u ON o.user_id = u.user_id;

SELECT SUM(total_amount) AS Total_Sales FROM Orders;
SELECT p.product_name, SUM(oi.quantity) AS total_sold
FROM Order_Items oi
JOIN Products p ON oi.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_sold DESC;

SELECT MONTH(order_date) AS Month, SUM(total_amount) AS Sales
FROM Orders
GROUP BY MONTH(order_date);

INSERT INTO Products (product_name, description, price, stock, category_id)
VALUES
('Smartphone', '5G Android Smartphone', 25000.00, 20, 1),
('Headphones', 'Wireless Bluetooth Headphones', 2000.00, 40, 1),
('Smart Watch', 'Fitness Smart Watch', 3500.00, 25, 1),
('Jeans', 'Blue Denim Jeans', 1200.00, 60, 2),
('Jacket', 'Winter Jacket', 2500.00, 30, 2),
('Sneakers', 'Sports Running Shoes', 3000.00, 35, 2),
('Data Structures Book', 'Computer Science Book', 600.00, 50, 3),
('Novel Book', 'Fiction Story Book', 400.00, 45, 3),
('Tablet', '10-inch Android Tablet', 18000.00, 15, 1),
('Backpack', 'Laptop Backpack', 1500.00, 40, 2);
SELECT * FROM Products;