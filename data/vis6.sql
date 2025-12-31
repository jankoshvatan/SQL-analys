SELECT 
   st.CountryRegionCode,
   SUM(sa.SubTotal) AS TotalSalePerRegion,
   COUNT(DISTINCT c.CustomerID) AS UniqueCustomers
FROM Sales.SalesOrderHeader sa
INNER JOIN Sales.SalesTerritory st 
    ON sa.TerritoryID = st.TerritoryID
INNER JOIN Sales.Customer c 
    ON sa.CustomerID = c.CustomerID
    GROUP BY st.CountryRegionCode
    ORDER BY TotalSalePerRegion