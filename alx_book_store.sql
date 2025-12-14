-- ===========================================
-- ALX Book Store Database SQL Script
-- Database Name: alx_book_store
-- ===========================================

-- Step 1: Create the database
CREATE DATABASE IF NOT EXISTS alx_book_store;

-- Step 2: Select the database
USE alx_book_store;

-- ===========================================
-- Step 3: Create Authors Table
-- ===========================================
CREATE TABLE Authors (
    author_id INT AUTO_INCREMENT PRIMARY KEY,
    author_name VARCHAR(215) NOT NULL
);

-- ===========================================
-- Step 4: Create Books Table
-- ===========================================
CREATE TABLE Books (
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(130) NOT NULL,
    author_id INT NOT NULL,
    price DOUBLE NOT NULL,
    publication_date DATE,
    FOREIGN KEY (author_id) REFERENCES Authors(author_id)
);

-- ===========================================
-- Step 5: Create Customers Table
-- ===========================================
CREATE TABLE Customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(215) NOT NULL,
    email VARCHAR(215) NOT NULL,
    address TEXT
);

-- ===========================================
-- Step 6: Create Orders Table
-- ===========================================
CREATE TABLE Orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

-- ===========================================
-- Step 7: Create Order_Details Table
-- ===========================================
CREATE TABLE Order_Details (
    orderdetailid INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    book_id INT NOT NULL,
    quantity DOUBLE NOT NULL,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (book_id) REFERENCES Books(book_id)
);

-- ===========================================
-- Optional: Insert Sample Data
-- ===========================================

-- Insert Authors
INSERT INTO Authors (author_name) VALUES
('J.K. Rowling'),
('George Orwell'),
('Neal Stephenson');

-- Insert Books
INSERT INTO Books (title, author_id, price, publication_date) VALUES
('Harry Potter and the Sorcerer''s Stone', 1, 29.99, '1997-06-26'),
('1984', 2, 15.50, '1949-06-08'),
('Snow Crash', 3, 19.99, '1992-06-01');

-- Insert Customers
INSERT INTO Customers (customer_name, email, address) VALUES
('Alice Smith', 'alice@example.com', '123 Wonderland Ave'),
('Bob Johnson', 'bob@example.com', '456 Fantasy Rd');

-- Insert Orders
INSERT INTO Orders (customer_id, order_date) VALUES
(1, '2025-12-14'),
(2, '2025-12-14');

-- Insert Order Details
INSERT INTO Order_Details (order_id, book_id, quantity) VALUES
(1, 1, 2),
(2, 2, 1),
(1, 3, 1);
