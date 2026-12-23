USE AdventureWorks2025


SELECT*FROM Production.ProductCategory

SELECT
  pc.Name As categryName
FROM Produktion.ProductCategory PROC
INNER JOIN production.Productsubcatagory psc on pc.ProductCategory-psc.productCatagoryID


SELECT*FROM Production.ProductCategory
SELECT*FROM Production.ProductSubcategory
SELECT*FROM Production.Product

SELECT
    pc.Name AS CategoryName,
    COUNT(DISTINCT p.ProductID) AS ProductCount
FROM Production.ProductCategory pc
INNER JOIN Production.ProductSubcategory psc
    ON pc.ProductCategoryID = psc.ProductCategoryID
INNER JOIN Production.Product p
    ON psc.ProductSubcategoryID = p.ProductSubcategoryID
GROUP BY pc.Name
ORDER BY ProductCount DESC;


SELECT TOP 10
    sod.ProductID,
    sod.LineTotal
FROM Sales.SalesOrderDetail sod;



SELECT TOP 10
    sod.ProductID,
    p.Name AS ProductName,
    sod.LineTotal
FROM Sales.SalesOrderDetail sod
LEFT JOIN Production.Product p
    ON sod.ProductID = p.ProductID;



SELECT TOP 10
    sod.ProductID,
    p.Name AS ProductName,
    psc.Name AS SubcategoryName,
    sod.LineTotal
FROM Sales.SalesOrderDetail sod
LEFT JOIN Production.Product p
    ON sod.ProductID = p.ProductID
LEFT JOIN Production.ProductSubcategory psc
    ON p.ProductSubcategoryID = psc.ProductSubcategoryID;


SELECT TOP 10
    sod.ProductID,
    p.Name AS ProductName,
    psc.Name AS SubcategoryName,
    pc.Name AS CategoryName,
    sod.LineTotal
FROM Sales.SalesOrderDetail sod
LEFT JOIN Production.Product p
    ON sod.ProductID = p.ProductID
LEFT JOIN Production.ProductSubcategory psc
    ON p.ProductSubcategoryID = psc.ProductSubcategoryID
LEFT JOIN Production.ProductCategory pc
    ON psc.ProductCategoryID = pc.ProductCategoryID;

-- Analys 1 – Försäljning per produktkategori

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
ORDER BY TotalSales DESC;