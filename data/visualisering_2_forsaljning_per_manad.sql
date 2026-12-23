-- Analys 2 – Försäljning per månad
-- Steg 1: Undersöka orderdatum

SELECT TOP 10
    soh.SalesOrderID,
    soh.OrderDate
FROM Sales.SalesOrderHeader soh
ORDER BY soh.OrderDate ASC;

-- Steg 2: Undersöka försäljningsbelopp

SELECT TOP 10
    sod.SalesOrderID,
    sod.ProductID,
    sod.OrderQty,
    sod.LineTotal
FROM Sales.SalesOrderDetail sod
ORDER BY sod.SalesOrderID ASC;

-- Steg 3: Koppla ihop order och orderrader

SELECT TOP 10
    soh.SalesOrderID,
    soh.OrderDate,
    sod.ProductID,
    sod.OrderQty,
    sod.LineTotal
FROM Sales.SalesOrderHeader soh
INNER JOIN Sales.SalesOrderDetail sod
    ON soh.SalesOrderID = sod.SalesOrderID
ORDER BY soh.SalesOrderID ASC, sod.SalesOrderDetailID ASC;

-- Steg 4: Hämta år och månad

SELECT TOP 10
    soh.SalesOrderID,
    soh.OrderDate,
    YEAR(soh.OrderDate) AS OrderYear,
    MONTH(soh.OrderDate) AS OrderMonth,
    sod.LineTotal
FROM Sales.SalesOrderHeader soh
INNER JOIN Sales.SalesOrderDetail sod
    ON soh.SalesOrderID = sod.SalesOrderID
ORDER BY soh.OrderDate ASC;


-- Steg 5: Total försäljning per år och månad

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
ORDER BY
    OrderYear ASC,
    OrderMonth ASC;

-- Steg 6: Kontrollera försäljningsperioden

SELECT
    MIN(OrderDate) AS FirstOrderDate,
    MAX(OrderDate) AS LastOrderDate
FROM Sales.SalesOrderHeader;