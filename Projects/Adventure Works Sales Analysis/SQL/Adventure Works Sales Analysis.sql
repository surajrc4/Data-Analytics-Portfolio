-- ============================================================
-- Adventure Works Sales Analysis
-- ============================================================
Use adventureworks;
-- ============================================================
-- 1. UNION of Fact_Sales_Old and Fact_Sales_New

SELECT * FROM Fact_Sales_Old
UNION ALL
SELECT * FROM Fact_Sales_New;

-- ============================================================
-- ---- KPI Queries ----
-- ============================================================

-- 2. KPI - Total Sales
SELECT ROUND(SUM(SalesAmount), 2) AS TotalSales FROM Fact_Sales_Combined;

-- 3. KPI - Total Profit
SELECT ROUND(SUM(Profit), 2) AS TotalProfit FROM Fact_Sales_Combined;

-- 4. KPI - Total Profit %
SELECT ROUND(SUM(Profit) / SUM(SalesAmount) * 100, 2) AS TotalProfitPct FROM Fact_Sales_Combined;

-- 5. KPI - Total Orders
SELECT COUNT(DISTINCT SalesOrderNumber) AS TotalOrders FROM Fact_Sales_Combined;

-- 6. KPI - Total Quantity Sold
SELECT ROUND(SUM(OrderQuantity), 2) AS TotalQuantity FROM Fact_Sales_Combined;

-- ============================================================

-- ---- 7. Year and Month-wise Sales ----
SELECT Year, MonthName, SUM(SalesAmount) AS TotalSales
FROM Fact_Sales_Combined
GROUP BY Year, Month, MonthName
ORDER BY Year, Month;

-- ---- 8. Year-wise Sales ----
SELECT Year, SUM(SalesAmount) AS TotalSales
FROM Fact_Sales_Combined
GROUP BY Year
ORDER BY Year;

-- ---- 9. Month-wise Sales ----
SELECT MonthName, SUM(SalesAmount) AS TotalSales
FROM Fact_Sales_Combined
GROUP BY Month, MonthName
ORDER BY Month;

-- ---- 10. Quarter-wise Sales ----
SELECT Quarter, SUM(SalesAmount) AS TotalSales
FROM Fact_Sales_Combined
GROUP BY Quarter
ORDER BY Quarter;

-- ---- 11. Sales Amount and Production Cost together ----
SELECT SUM(SalesAmount) AS TotalSalesAmount,
       SUM(TotalProductCost) AS TotalProductionCost
FROM Fact_Sales_Combined;

-- ---- 12. Top 10 Products ----
SELECT ProductName, SUM(SalesAmount) AS TotalSales
FROM Fact_Sales_Combined
GROUP BY ProductName
ORDER BY TotalSales DESC
LIMIT 10;

-- ---- 13. Top 10 Customers ----
SELECT CustomerFullName, SUM(SalesAmount) AS TotalSales
FROM Fact_Sales_Combined
GROUP BY CustomerFullName
ORDER BY TotalSales DESC
LIMIT 10;

-- ---- 14. Region-wise Sales ----
SELECT t.SalesTerritoryRegion, SUM(f.SalesAmount) AS TotalSales
FROM Fact_Sales_Combined f
JOIN DimSalesTerritory t ON f.SalesTerritoryKey = t.SalesTerritoryKey
GROUP BY t.SalesTerritoryRegion
ORDER BY TotalSales DESC;

-- ---- 15. Product Category-wise Sales ----
SELECT c.EnglishProductCategoryName AS ProductCategory, SUM(f.SalesAmount) AS TotalSales
FROM Fact_Sales_Combined f
JOIN DimProduct p ON f.ProductKey = p.ProductKey
JOIN DimProdSubCategory s ON p.ProductSubcategoryKey = s.ProductSubcategoryKey
JOIN DimProdCategory c ON s.ProductCategoryKey = c.ProductCategoryKey
GROUP BY c.EnglishProductCategoryName
ORDER BY TotalSales DESC;