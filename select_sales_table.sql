
-- ==========================================
-- Retrieve All Order Records
-- ==========================================
SELECT * FROM sales.Orders;


-- ==========================================
-- Retrieve All Product Records
-- ==========================================
SELECT * FROM sales.Products;


-- ==========================================
-- Retrieve All Customer Records
-- ==========================================
SELECT * FROM sales.Customers;


-- ==========================================
-- Retrieve Unique Cities from Customers
-- ==========================================
SELECT DISTINCT city FROM sales.Customers;


-- ==========================================
-- Retrieve Maximum Product Unit Price
-- ==========================================
SELECT MAX(unit_price) AS unit_price FROM sales.Products;

-- ==========================================
-- Retrieve All Product Records
-- ==========================================
SELECT * FROM sales.Products;

select * from sales.Orders where product_id = 4; No newline at end of file
select * from sales.Orders where product_id = 4;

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