-- Total sales by customer
SELECT c.CustomerID, c.FirstName, c.LastName,
       ROUND(SUM(p.Price * od.Quantity), 2) AS TotalSales
FROM prj_Customers c
JOIN prj_Orders o ON c.CustomerID = o.CustomerID
JOIN prj_OrderDetails od ON o.OrderID = od.OrderID
JOIN prj_Products p ON od.ProductID = p.ProductID
GROUP BY c.CustomerID, c.FirstName, c.LastName
ORDER BY TotalSales DESC;

-- Product performance by quantity and revenue
SELECT p.ProductID, p.ProductName, ca.CategoryName,
       SUM(od.Quantity) AS UnitsSold,
       ROUND(SUM(od.Quantity * p.Price), 2) AS Revenue
FROM prj_Products p
JOIN prj_Categories ca ON p.CategoryID = ca.CategoryID
JOIN prj_OrderDetails od ON p.ProductID = od.ProductID
GROUP BY p.ProductID, p.ProductName, ca.CategoryName
ORDER BY Revenue DESC;

-- Sales by category
SELECT ca.CategoryName,
       SUM(od.Quantity) AS UnitsSold,
       ROUND(SUM(od.Quantity * p.Price), 2) AS Revenue
FROM prj_Categories ca
JOIN prj_Products p ON ca.CategoryID = p.CategoryID
JOIN prj_OrderDetails od ON p.ProductID = od.ProductID
GROUP BY ca.CategoryName
ORDER BY Revenue DESC;
