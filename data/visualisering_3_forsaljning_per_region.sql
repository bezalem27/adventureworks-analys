-- Analys 3 – Försäljning per region
-- Steg 1: Undersöka regionerna

SELECT
    st.TerritoryID,
    st.Name AS RegionName,
    st.CountryRegionCode,
    st.[Group] AS RegionGroup
FROM Sales.SalesTerritory st
ORDER BY st.TerritoryID;

-- Steg 2: Undersöka kunder och regioner

SELECT TOP 10
    soh.SalesOrderID,
    soh.CustomerID,
    soh.TerritoryID
FROM Sales.SalesOrderHeader soh
ORDER BY soh.SalesOrderID ASC;

-- Steg 3: Koppla ihop order och regioner

SELECT TOP 10
    soh.SalesOrderID,
    soh.CustomerID,
    soh.TerritoryID,
    st.Name AS RegionName
FROM Sales.SalesOrderHeader soh
LEFT JOIN Sales.SalesTerritory st
    ON soh.TerritoryID = st.TerritoryID
ORDER BY soh.SalesOrderID ASC;



-- Steg 4: Koppla ihop order, orderrader och regioner

SELECT TOP 10
    soh.SalesOrderID,
    soh.CustomerID,
    soh.TerritoryID,
    st.Name AS RegionName,
    sod.LineTotal
FROM Sales.SalesOrderHeader soh
INNER JOIN Sales.SalesOrderDetail sod
    ON soh.SalesOrderID = sod.SalesOrderID
LEFT JOIN Sales.SalesTerritory st
    ON soh.TerritoryID = st.TerritoryID
ORDER BY soh.SalesOrderID ASC,
         sod.SalesOrderDetailID ASC;


-- Steg 5: Total försäljning per region

SELECT
    COALESCE(st.Name, 'Okänd region') AS RegionName,
    SUM(sod.LineTotal) AS TotalSales
FROM Sales.SalesOrderHeader soh
INNER JOIN Sales.SalesOrderDetail sod
    ON soh.SalesOrderID = sod.SalesOrderID
LEFT JOIN Sales.SalesTerritory st
    ON soh.TerritoryID = st.TerritoryID
GROUP BY soh.TerritoryID, st.Name
ORDER BY TotalSales DESC;



-- Steg 6: Försäljning och antal unika kunder per region

SELECT
    COALESCE(st.Name, 'Okänd region') AS RegionName,
    SUM(sod.LineTotal) AS TotalSales,
    COUNT(DISTINCT soh.CustomerID) AS CustomerCount
FROM Sales.SalesOrderHeader soh
INNER JOIN Sales.SalesOrderDetail sod
    ON soh.SalesOrderID = sod.SalesOrderID
LEFT JOIN Sales.SalesTerritory st
    ON soh.TerritoryID = st.TerritoryID
GROUP BY soh.TerritoryID, st.Name
ORDER BY TotalSales DESC;


