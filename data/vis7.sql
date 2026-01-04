
    SELECT
    st.CountryRegionCode AS Region,
    CASE 
        WHEN c.StoreID IS NOT NULL THEN 'Company'
        ELSE 'PrivatePerson'
    END AS CustomerType,
    SUM(soh.TotalDue) / COUNT(DISTINCT soh.SalesOrderID) AS AVGOrderSale
FROM Sales.SalesOrderHeader soh
JOIN Sales.SalesTerritory st
    ON soh.TerritoryID = st.TerritoryID
JOIN Sales.Customer c
    ON soh.CustomerID = c.CustomerID
LEFT JOIN Sales.Store s
    ON c.StoreID = s.BusinessEntityID
GROUP BY
    st.CountryRegionCode,
    CASE 
        WHEN c.StoreID IS NOT NULL THEN 'Company'
        ELSE 'PrivatePerson'
    END
ORDER BY
    AVGOrderSale DESC;