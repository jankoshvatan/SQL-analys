SELECT
pc.Name,
CAST(ROUND(SUM(so.OrderQty * so.UnitPrice), 0) AS BIGINT) AS TotalSalesPerCategory
FROM Sales.SalesOrderDetail so
INNER JOIN Production.Product p ON p.ProductID = so.ProductID
INNER JOIN Production.ProductSubcategory psc ON psc.ProductSubcategoryID = p.ProductSubcategoryID
INNER JOIN Production.ProductCategory pc ON psc.ProductCategoryID = pc.ProductCategoryID
GROUP BY pc.Name
ORDER BY TotalSalesPerCategory DESC