-- ========================================================
-- 1. Create a dedicated database for the Sales ETL project
-- ========================================================
CREATE DATABASE Sales_ETL_DB;
GO

USE Sales_ETL_DB;
GO
-- =======================================================
-- 2. Create schemas to organize raw and clean data layers
-- =======================================================
-- Schema for raw incoming data
CREATE SCHEMA staging;
GO

-- ===========================================================
-- 3. Created the 'sales' schema for clean, production-ready data
-- ===========================================================
-- Schema for clean, production-ready data
CREATE SCHEMA sales;
GO

-- ========================================================
-- 4. Create core tables inside the 'sales.Customers' schema
-- ========================================================
CREATE TABLE sales.Customers (
    customer_id INT PRIMARY KEY,
    full_name VARCHAR(150) NOT NULL,
    city VARCHAR(100),
    email VARCHAR(150)
);
-- ========================================================
-- 5. Create core tables inside the 'sales.Products' schema
-- ========================================================
CREATE TABLE sales.Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL,
    category VARCHAR(100),
    unit_price DECIMAL(10, 2) NOT NULL
);

-- ========================================================
-- 6. Create core tables inside the 'sales.Products' schema
-- ========================================================
CREATE TABLE sales.Orders (
    order_id INT PRIMARY KEY,
    customer_id INT FOREIGN KEY REFERENCES sales.Customers(customer_id),
    product_id INT FOREIGN KEY REFERENCES sales.Products(product_id),
    quantity INT NOT NULL,
    order_date DATE
);
GO
