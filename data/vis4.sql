SELECT
YEAR(OrderDate) AS [Year],
COUNT(*) AS OrderAmount,
SUM(TotalDue) AS TotalSales
FROM Sales.SalesOrderHeader
WHERE OrderDate > '2022-12-31' AND OrderDate < '2025-01-01'
GROUP BY YEAR(OrderDate)
ORDER BY [Year] ASC