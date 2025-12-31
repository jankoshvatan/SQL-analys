
SELECT
    DATEFROMPARTS(
    YEAR(OrderDate),
    MONTH(OrderDate),
    1
) AS Date,
    SUM(TotalDue) AS TotalPrice
FROM Sales.SalesOrderHeader
WHERE OrderDate > '2022-12-31' AND OrderDate < '2025-01-01'
GROUP BY YEAR(OrderDate), MONTH(OrderDate)
ORDER BY Date