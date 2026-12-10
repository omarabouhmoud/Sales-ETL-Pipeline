USE Sales_ETL_DB;
GO
-- ---------------------------
-- create view vw_SalesSummary
------------------------------
--CREATE VIEW sales.vw_SalesSummary AS
SELECT 
    o.order_id,
    o.order_date,
    c.full_name AS customer_name,
    c.city,
    p.product_name,
    p.category,
    p.unit_price,
    o.quantity,
    (o.quantity * p.unit_price) AS total_sales
FROM sales.Orders o
JOIN sales.Customers c ON o.customer_id = c.customer_id
JOIN sales.Products p ON o.product_id = p.product_id;
GO

-- ==========================================
-- 1. Tabuk City Sales Summary Query
-- ==========================================
select * from sales.vw_SalesSummary 
where city = 'Tabuk';

-- ==========================================
-- 2. Riyadh City Sales Summary Query
-- ==========================================
SELECT * FROM sales.vw_SalesSummary 
WHERE city = 'Riyadh';


-- ==========================================
-- 3. Dammam City Sales Summary Query
-- ==========================================
SELECT * FROM sales.vw_SalesSummary 
WHERE city = 'Dammam';


-- ==========================================
-- 4. Jeddah City Sales Summary Query
-- ==========================================
SELECT * FROM sales.vw_SalesSummary 
WHERE city = 'Jeddah';


-- ==========================================
-- Retrieve Top 5 Sales Summary Records
-- ==========================================
SELECT TOP 5 * FROM sales.vw_SalesSummary;


-- ==========================================
-- Retrieve Top 10 Sales Summary Records
-- ==========================================
SELECT TOP 10 * FROM sales.vw_SalesSummary;


-- ==========================================
-- Retrieve All Sales Summary Records
-- ==========================================
SELECT * FROM sales.vw_SalesSummary;


-- ==========================================
-- Retrieve All Customer Records
-- ==========================================
SELECT * FROM sales.Customers;


-- ==========================================
-- Retrieve Top 7 Customer Records
-- ==========================================
SELECT TOP 7 * FROM sales.Customers;


-- ==========================================
-- Retrieve Top 20 Customer Records
-- ==========================================
SELECT TOP 20 * FROM sales.Customers;




