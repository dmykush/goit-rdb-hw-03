-- ============================================================================
-- СТВОРЕННЯ БАЗИ ДАНИХ ТА ТАБЛИЦЬ
-- ============================================================================

CREATE DATABASE IF NOT EXISTS northwind_db 
    CHARACTER SET utf8mb4 
    COLLATE utf8mb4_unicode_ci;

USE northwind_db;

-- Таблиця категорій
CREATE TABLE categories (
    id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT
);

-- Таблиця постачальників
CREATE TABLE suppliers (
    id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    contact_name VARCHAR(100),
    address VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    phone VARCHAR(50)
);

-- Таблиця відправників
CREATE TABLE shippers (
    id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    phone VARCHAR(50)
);

-- Таблиця продуктів
CREATE TABLE products (
    id INT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    supplier_id INT,
    category_id INT,
    unit VARCHAR(100),
    price DECIMAL(10, 2),
    FOREIGN KEY (supplier_id) REFERENCES suppliers(id),
    FOREIGN KEY (category_id) REFERENCES categories(id)
);

-- Таблиця клієнтів
CREATE TABLE customers (
    id INT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    contact_name VARCHAR(100),
    address VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100)
);

-- Таблиця співробітників
CREATE TABLE employees (
    id INT PRIMARY KEY,
    last_name VARCHAR(100) NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    birthdate DATE,
    photo VARCHAR(255),
    notes TEXT
);

-- Таблиця замовлень
CREATE TABLE orders (
    id INT PRIMARY KEY,
    customer_id INT,
    employee_id INT,
    order_date DATE,
    shipper_id INT,
    FOREIGN KEY (customer_id) REFERENCES customers(id),
    FOREIGN KEY (employee_id) REFERENCES employees(id),
    FOREIGN KEY (shipper_id) REFERENCES shippers(id)
);

-- Таблиця деталей замовлень
CREATE TABLE order_details (
    id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

-- ============================================================================
-- ЗАВДАННЯ 1: Вибрати всі стовпчики з products та name, phone з shippers
-- ============================================================================

-- 1.1 Вибрати всі стовпчики з таблиці products
SELECT * FROM products;

-- 1.2 Вибрати тільки name та phone з таблиці shippers
SELECT name, phone FROM shippers;


-- ============================================================================
-- ЗАВДАННЯ 2: Середнє, максимальне та мінімальне значення price
-- ============================================================================

SELECT 
    AVG(price) AS average_price,
    MAX(price) AS max_price,
    MIN(price) AS min_price
FROM products;


-- ============================================================================
-- ЗАВДАННЯ 3: Унікальні значення category_id та price, ORDER BY price DESC, LIMIT 10
-- ============================================================================

SELECT DISTINCT 
    category_id, 
    price
FROM products
ORDER BY price DESC
LIMIT 10;


-- ============================================================================
-- ЗАВДАННЯ 4: Кількість продуктів в ціновому діапазоні від 20 до 100
-- ============================================================================

SELECT 
    COUNT(*) AS product_count
FROM products
WHERE price BETWEEN 20 AND 100;


-- ============================================================================
-- ЗАВДАННЯ 5: Кількість продуктів та середня ціна по кожному постачальнику
-- ============================================================================

SELECT 
    supplier_id,
    COUNT(*) AS product_count,
    AVG(price) AS average_price
FROM products
GROUP BY supplier_id
ORDER BY supplier_id;
