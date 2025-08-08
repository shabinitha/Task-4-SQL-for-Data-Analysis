CREATE DATABASE Ecommerce;
USE Ecommerce;

SELECT * FROM ecommerce;

SELECT CustomerID FROM ecommerce WHERE Country='China';

--  SELECT with WHERE and ORDER BY
SELECT OrderID, OrderDate, CustomerID, Product, Quantity, SalesAmount
FROM ecommerce
WHERE CAST(SalesAmount AS DECIMAL(10,2)) > 300
ORDER BY CAST(SalesAmount AS DECIMAL(10,2)) DESC;

--  GROUP BY 
SELECT Category, SUM(CAST(SalesAmount AS DECIMAL(10,2))) AS total_sales
FROM ecommerce
GROUP BY Category
ORDER BY total_sales DESC;


-- INNER JOIN
SELECT e.OrderID, e.OrderDate, e.CustomerName, e.Product, 
       e.Quantity, CAST(e.SalesAmount AS DECIMAL(10,2)) AS SalesAmount
FROM ecommerce e
ORDER BY CAST(e.SalesAmount AS DECIMAL(10,2)) DESC;

-- LEFT JOIN

SELECT Product, Category, SUM(CAST(Quantity AS INT)) AS total_quantity_sold
FROM ecommerce
GROUP BY Product, Category
ORDER BY total_quantity_sold DESC;

-- RIGHT JOIN
SELECT PaymentMethod, OrderID, CAST(SalesAmount AS DECIMAL(10,2)) AS SalesAmount
FROM ecommerce
ORDER BY PaymentMethod;

--SUBQUERIS
-- Customers who spent above the average spend
SELECT CustomerID, SUM(CAST(SalesAmount AS DECIMAL(10,2))) AS total_spent
FROM ecommerce
GROUP BY CustomerID
HAVING SUM(CAST(SalesAmount AS DECIMAL(10,2))) > (
    SELECT AVG(customer_total)
    FROM (
        SELECT SUM(CAST(SalesAmount AS DECIMAL(10,2))) AS customer_total
        FROM ecommerce
        GROUP BY CustomerID
    ) AS customer_totals
);

--- Aggregate functions (SUM, AVG)

SELECT Category,
       SUM(CAST(Quantity AS INT) * CAST(UnitPrice AS DECIMAL(10,2))) AS total_sales,
       AVG(CAST(UnitPrice AS DECIMAL(10,2))) AS avg_unit_price
FROM ecommerce
GROUP BY Category
ORDER BY total_sales DESC;

--view 

CREATE VIEW vw_customer_sales AS
SELECT CustomerID, CustomerName,
       COUNT(OrderID) AS order_count,
       SUM(CAST(SalesAmount AS DECIMAL(10,2))) AS total_spent,
       AVG(CAST(SalesAmount AS DECIMAL(10,2))) AS avg_order_value
FROM ecommerce
GROUP BY CustomerID, CustomerName;

SELECT * FROM vw_customer_sales
ORDER BY total_spent DESC;

-- Index 
CREATE INDEX idx_orders_customer_date
ON ecommerce (CustomerID, OrderDate);

SELECT OrderID, OrderDate, CAST(SalesAmount AS DECIMAL(10,2)) AS SalesAmount
FROM ecommerce
WHERE CustomerID = 1099
ORDER BY OrderDate DESC;
