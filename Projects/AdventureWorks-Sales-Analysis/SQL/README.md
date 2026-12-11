# 🧮 Adventure Works – SQL Analysis

MySQL queries that reproduce the dashboard KPIs and charts directly from the database.

**File:** [`AdventureWorks-Sales-Analysis.sql`](https://github.com/surajrc4/Data-Analytics-Portfolio/blob/main/Projects/AdventureWorks-Sales-Analysis/SQL/AdventureWorks-Sales-Analysis.sql)

## Setup

1. Create a schema called `adventureworks` and import the tables from [Datasets](https://github.com/surajrc4/Data-Analytics-Portfolio/tree/main/Projects/AdventureWorks-Sales-Analysis/Datasets) (MySQL Workbench → *Table Data Import Wizard*, or convert the sheets to CSV first).
2. Use these table names, because the script refers to them:

| Source file | Table name used in the script |
|---|---|
| `FactInternetSales.xlsx` | `Fact_Sales_Old` |
| `Fact_Internet_Sales_New.xlsx` | `Fact_Sales_New` |
| `DimProduct.xlsx` | `DimProduct` |
| `DimProductSubCategory.xlsx` | `DimProdSubCategory` |
| `DimProductCategory.xlsx` | `DimProdCategory` |
| `DimSalesterritory.xlsx` | `DimSalesTerritory` |
| `Dimcustomer.xlsx` | `Dimcustomer` |
| `DimDate.xlsx` | `DimDate` |

> MySQL on Linux treats table names as case-sensitive, so keep the capitalisation exactly as shown.

3. **Create `Fact_Sales_Combined`.** Query 1 only *returns* the combined rows; every later query reads from a table called `Fact_Sales_Combined`, which the script does not create. Build it from query 1 and add these derived columns (they mirror the Excel/Power Query steps):

| Column | Logic |
|---|---|
| `ProductName` | lookup from `DimProduct` on `ProductKey` |
| `CustomerFullName` | `FirstName`, `MiddleName`, `LastName` from `Dimcustomer` joined with spaces |
| `Date` | `OrderDateKey` (yyyymmdd) converted to a date |
| `Year`, `Month`, `MonthName`, `Quarter` | date parts of `Date` (Excel stores quarter as `Q1`–`Q4`) |
| `Profit` | `SalesAmount - TotalProductCost` |

```sql
CREATE TABLE Fact_Sales_Combined AS
SELECT * FROM Fact_Sales_Old
UNION ALL
SELECT * FROM Fact_Sales_New;
-- then ALTER TABLE ... ADD COLUMN / UPDATE for the derived columns above
```

## Query index

| # | Purpose | Techniques |
|---|---|---|
| 1 | Combine old and new sales data | `UNION ALL` |
| 2–6 | KPIs: total sales, profit, profit %, orders, quantity | `SUM`, `COUNT(DISTINCT)`, `ROUND` |
| 7 | Sales by year and month | `GROUP BY`, `ORDER BY` |
| 8 | Sales by year | aggregation |
| 9 | Sales by month | aggregation |
| 10 | Sales by quarter | aggregation |
| 11 | Sales vs production cost | multiple aggregates |
| 12 | Top 10 products | `ORDER BY … LIMIT` |
| 13 | Top 10 customers | `ORDER BY … LIMIT` |
| 14 | Sales by region | `JOIN` to `DimSalesTerritory` |
| 15 | Sales by product category | 3-table `JOIN` through the product hierarchy |

## Expected results (should match the dashboards)

| Metric | Value |
|---|---|
| Total sales | ~29.36M |
| Total profit | ~12.08M |
| Profit % | ~41.15% |
| Total orders | ~27.7K (shown as 28K in Power BI/Tableau) |
| Quantity sold | ~60.4K |

Back to the [project README](../README.md).
