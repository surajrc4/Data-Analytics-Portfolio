# Adventure Works – Sales Performance Analysis

Analysis of Adventure Works internet sales: revenue, profit, products, customers and regions, delivered as SQL queries plus Excel, Power BI and Tableau dashboards.

![Power BI Dashboard](https://github.com/surajrc4/Data-Analytics-Portfolio/blob/main/Projects/Adventure%20Works%20Sales%20Analysis/Images/Adventure%20Works_PowerBI_Dashboard.png)

## 🎯 Business questions

- How much revenue, profit and margin did the business generate?
- How do sales trend by year, quarter and month?
- How do sales compare against production cost?
- Which products, customers and regions drive the most revenue?
- Which product categories perform best?

## 📈 KPIs (from the Power BI dashboard)

| Total Sales | Total Profit | Profit % | Total Orders | Products Sold |
|---|---|---|---|---|
| $29.36M | $12.08M | 41.15% | 28K | 60K |

## 🔎 Key observations

- **2013 was the peak year** at $16.35M, far ahead of 2011 ($7.08M) and 2012 ($5.84M). 2010 and 2014 hold only partial data ($0.04–0.05M).
- **Q4 is the strongest quarter** (31% of sales); Q1 is the weakest (19%).
- **Australia is the top region** ($9.06M), followed by Southwest US ($5.72M).
- **Top-selling products** are Mountain-200 variants (Black/Silver).
- Sales exceed production cost in every full year, giving a 41% margin.

## 🗂️ Data

Star schema in `data/`:

| File | Description |
|---|---|
| `FactInternetSales.xlsx` | Historical internet sales (fact) |
| `Fact_Internet_Sales_New.xlsx` | Newer sales records, same schema (appended to the above) |
| `Dimcustomer.xlsx` | Customer attributes |
| `DimProduct.xlsx` | Product attributes |
| `DimProductSubCategory.xlsx` / `DimProductCategory.xlsx` | Product hierarchy |
| `DimSalesterritory.xlsx` | Region / country / group |
| `DimDate.xlsx` | Calendar table |

## 🧮 SQL (`sql/adventure_works_analysis.sql`)

MySQL queries covering:

1. `UNION ALL` of old + new fact tables
2. KPIs – total sales, profit, profit %, orders, quantity
3. Year, month, year-month and quarter sales
4. Sales vs production cost
5. Top 10 products and customers
6. Sales by region and by product category (multi-table joins)

**Setup note:** the queries run against a `Fact_Sales_Combined` table/view that holds the combined fact data plus derived columns (`Year`, `Month`, `MonthName`, `Quarter`, `Profit`, `ProductName`, `CustomerFullName`). Load the Excel files into MySQL (schema `adventureworks`), then create it, e.g. from query #1:

```sql
CREATE TABLE Fact_Sales_Combined AS
SELECT * FROM Fact_Sales_Old
UNION ALL
SELECT * FROM Fact_Sales_New;
-- then add the derived columns (Profit = SalesAmount - TotalProductCost, date parts from DimDate, etc.)
```

## 📊 Dashboards

| Tool | File | Preview |
|---|---|---|
| Excel | [Download Excel Dashboard File](https://github.com/surajrc4/Data-Analytics-Portfolio/raw/refs/heads/main/Projects/Adventure%20Works%20Sales%20Analysis/Excel/Adventure%20Works%20Sales%20Analysis.xlsx?download=) | [Preview Excel Dashboard](https://github.com/surajrc4/Data-Analytics-Portfolio/blob/main/Projects/Adventure%20Works%20Sales%20Analysis/Images/Adventure%20Works_Excel_Dashboard.png) |
| Power BI | [Download Power BI Dashboard File](https://github.com/surajrc4/Data-Analytics-Portfolio/raw/refs/heads/main/Projects/Adventure%20Works%20Sales%20Analysis/PowerBI/Adventure%20Works%20Sales%20Analysis.pbix?download=) | [Preview Power BI Dashboard](https://github.com/surajrc4/Data-Analytics-Portfolio/blob/main/Projects/Adventure%20Works%20Sales%20Analysis/Images/Adventure%20Works_PowerBI_Dashboard.png) |
| Tableau | [Download Tableau Dashboard File](https://github.com/surajrc4/Data-Analytics-Portfolio/raw/refs/heads/main/Projects/Adventure%20Works%20Sales%20Analysis/Tableau/Adventure%20Works%20Sales%20Analysis.twbx?download=) | [Preview Tableau Dashboard](https://github.com/surajrc4/Data-Analytics-Portfolio/blob/main/Projects/Adventure%20Works%20Sales%20Analysis/Images/Adventure%20Works_Tableau_Dashboard.png) |

Interactive filters: Year, Month, Quarter, Product Category, Region.

<details><summary>Excel dashboard</summary>

![Excel](https://github.com/surajrc4/Data-Analytics-Portfolio/blob/main/Projects/Adventure%20Works%20Sales%20Analysis/Images/Adventure%20Works_Excel_Dashboard.png)
</details>

<details><summary>Tableau dashboard</summary>

![Tableau](https://github.com/surajrc4/Data-Analytics-Portfolio/blob/main/Projects/Adventure%20Works%20Sales%20Analysis/Images/Adventure%20Works_Tableau_Dashboard.png)
</details>

## 🛠️ Tools
MySQL · Excel · Power BI · Tableau
