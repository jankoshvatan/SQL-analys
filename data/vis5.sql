SELECT TOP 10
    ProductName,
    AVG(Totalsales) AS TotalSales
FROM (
    SELECT 
        p.Name AS ProductName,
        SUM(so.LineTotal) OVER (PARTITION BY p.ProductID) AS TotalSales
    FROM Sales.SalesOrderDetail so
    INNER JOIN Production.Product p ON so.ProductID = p.ProductID 
) t 
GROUP BY ProductName ORDER BY TotalSales DESC


--Alternativ
SELECT 
p.ProductID AS ProductID,
P.Name AS [Name],
t.SalePerProduct AS [SalePerProduct]
FROM Production.Product p
INNER JOIN (
    SELECT TOP 10
    P.ProductID AS ProductID,
    SUM(so.LineTotal) AS SalePerProduct
    FROM Sales.SalesOrderDetail so
    INNER JOIN Production.Product p ON so.ProductID = p.ProductID
    GROUP BY p.ProductID
    ORDER BY SalePerProduct DESC
)t ON p.ProductID = t.ProductID