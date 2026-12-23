-- Del 3: Kontrollera och förklara lösningen

-- Steg 1: Beräkna total försäljning utan JOIN

SELECT
    SUM(LineTotal) AS TotalSales
FROM Sales.SalesOrderDetail;


-- Steg 2: Kontrollera försäljning per produktkategori

SELECT
    SUM(TotalSales) AS CategoryTotal
FROM (
    SELECT
        COALESCE(pc.Name, 'Okänd kategori') AS CategoryName,
        SUM(sod.LineTotal) AS TotalSales
    FROM Sales.SalesOrderDetail sod
    LEFT JOIN Production.Product p
        ON sod.ProductID = p.ProductID
    LEFT JOIN Production.ProductSubcategory psc
        ON p.ProductSubcategoryID = psc.ProductSubcategoryID
    LEFT JOIN Production.ProductCategory pc
        ON psc.ProductCategoryID = pc.ProductCategoryID
    GROUP BY pc.ProductCategoryID, pc.Name
) AS CategorySales;


-- Steg 3: Kontrollera försäljning per månad

SELECT
    SUM(TotalSales) AS MonthlyTotal
FROM (
    SELECT
        YEAR(soh.OrderDate) AS OrderYear,
        MONTH(soh.OrderDate) AS OrderMonth,
        SUM(sod.LineTotal) AS TotalSales
    FROM Sales.SalesOrderHeader soh
    INNER JOIN Sales.SalesOrderDetail sod
        ON soh.SalesOrderID = sod.SalesOrderID
    GROUP BY
        YEAR(soh.OrderDate),
        MONTH(soh.OrderDate)
) AS MonthlySales;


-- Steg 4: Kontrollera försäljning per region

SELECT
    SUM(TotalSales) AS RegionTotal
FROM (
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
) AS RegionSales;


-- Steg 6: Kontrollera antal orderrader och unika kunder

DECLARE @RegionName NVARCHAR(50) = 'Southwest';

SELECT
    st.Name AS RegionName,
    COUNT(*) AS OrderLineCount,
    COUNT(DISTINCT soh.CustomerID) AS CustomerCount
FROM Sales.SalesOrderHeader soh
INNER JOIN Sales.SalesOrderDetail sod
    ON soh.SalesOrderID = sod.SalesOrderID
INNER JOIN Sales.SalesTerritory st
    ON soh.TerritoryID = st.TerritoryID
WHERE st.Name = @RegionName
GROUP BY st.TerritoryID, st.Name;