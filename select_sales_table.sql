USE Sales_ETL_DB;
GO


-- ==========================================
-- 1. Retrieve All Records from Core Tables
-- ==========================================
SELECT * FROM sales.Customers;

SELECT * FROM sales.Products;

SELECT * FROM sales.Orders;


-- ==========================================
-- Retrieve Unique Cities from Customers
-- ==========================================
SELECT DISTINCT city 
FROM sales.Customers;


-- ==========================================
-- Retrieve Maximum Product Unit Price
-- ==========================================
SELECT MAX(unit_price) AS unit_price 
FROM sales.Products;

-- ==========================================
-- Retrieve Average Product Unit Price
-- ==========================================
SELECT AVG(unit_price) AS avg_unit_price 
FROM sales.Products;

-- ===============================================================
-- Total Revenue by Product and Category (Top-Performing Products)
-- ===============================================================
SELECT 
    p.product_name,
    p.category,
    SUM(o.quantity) AS total_units_sold,
    SUM(o.quantity * p.unit_price) AS total_revenue
FROM sales.Orders o
INNER JOIN sales.Products p ON o.product_id = p.product_id
GROUP BY p.product_name, p.category
ORDER BY total_revenue DESC;

-- ==========================================================
-- Total Sales and Order Count by City (Regional Performance)
-- ==========================================================
SELECT 
    c.city,
    COUNT(o.order_id) AS total_orders,
    SUM(o.quantity) AS total_units_sold,
    SUM(o.quantity * p.unit_price) AS total_revenue
FROM sales.Orders o
INNER JOIN sales.Customers c ON o.customer_id = c.customer_id
INNER JOIN sales.Products p ON o.product_id = p.product_id
GROUP BY c.city
ORDER BY total_revenue DESC;

-- ============================================================================================
-- Check for foreign key relationships between tables and display details of the linked columns
-- ============================================================================================
SELECT 
    fk.name AS ForeignKeyName,
    tp.name AS ParentTable,
    cp.name AS ParentColumn,
    tr.name AS ReferencedTable,
    cr.name AS ReferencedColumn
FROM sys.foreign_keys fk
INNER JOIN sys.tables tp ON fk.parent_object_id = tp.object_id
INNER JOIN sys.tables tr ON fk.referenced_object_id = tr.object_id
INNER JOIN sys.foreign_key_columns fkc ON fk.object_id = fkc.constraint_object_id
INNER JOIN sys.columns cp ON fkc.parent_object_id = cp.object_id AND fkc.parent_column_id = cp.column_id
INNER JOIN sys.columns cr ON fkc.referenced_object_id = cr.object_id AND fkc.referenced_column_id = cr.column_id;

-- ============================================================================================
-- Check for foreign key relationships between tables and display details of the linked columns
-- ============================================================================================
SELECT 
    fk.name AS ForeignKeyName,
    tp.name AS ParentTable,
    cp.name AS ParentColumn,
    tr.name AS ReferencedTable,
    cr.name AS ReferencedColumn
FROM sys.foreign_keys fk
INNER JOIN sys.tables tp ON fk.parent_object_id = tp.object_id
INNER JOIN sys.tables tr ON fk.referenced_object_id = tr.object_id
INNER JOIN sys.foreign_key_columns fkc ON fk.object_id = fkc.constraint_object_id
INNER JOIN sys.columns cp ON fkc.parent_object_id = cp.object_id AND fkc.parent_column_id = cp.column_id
INNER JOIN sys.columns cr ON fkc.referenced_object_id = cr.object_id AND fkc.referenced_column_id = cr.column_id;


-- ============================================================================================
-- Count the total number of orders grouped by order quantity
-- ============================================================================================
SELECT COUNT(order_id), quantity
FROM sales.Orders
GROUP BY quantity;


-- ============================================================================================
-- Count total orders per quantity and sort the results in ascending order
-- ============================================================================================
SELECT 
    quantity,
    COUNT(order_id) AS total_orders
FROM sales.Orders
GROUP BY quantity
ORDER BY quantity ASC;


-- ============================================================================================
-- Calculate total orders and units sold per quantity, filtering for quantities with more than 5 orders
-- ============================================================================================
SELECT 
    quantity,
    COUNT(order_id) AS total_orders,
    SUM(quantity) AS total_units_sold
FROM sales.Orders
GROUP BY quantity
HAVING COUNT(order_id) > 5
ORDER BY quantity ASC;


-- ============================================================================================
-- Compare each customer's current order quantity with their previous order quantity using LAG
-- ============================================================================================
SELECT 
    order_id,
    customer_id,
    order_date,
    quantity AS CurrentQuantity,
    LAG(quantity, 1, 0) OVER (
        PARTITION BY customer_id 
        ORDER BY order_date, order_id
    ) AS PreviousQuantity
FROM sales.Orders
ORDER BY customer_id, order_date;


-- ============================================================================================
-- Retrieve the highest order ID for each order date, sorted in ascending order
-- ============================================================================================
SELECT 
    MAX(order_id) AS order_id,
    order_date
FROM sales.Orders
GROUP BY 
    order_date
ORDER BY 
    order_id ASC;


-- ============================================================================================
-- Retrieve the highest order ID per date where the max order ID is greater than 1021, sorted descending
-- ============================================================================================
SELECT 
    MAX(order_id) AS order_id,
    order_date
FROM sales.Orders
GROUP BY 
    order_date
HAVING 
    MAX(order_id) > 1021
ORDER BY 
    order_id DESC;



