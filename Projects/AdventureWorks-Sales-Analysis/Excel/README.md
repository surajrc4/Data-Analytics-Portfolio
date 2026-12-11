# 📗 Adventure Works – Excel Dashboard

**File:** `adventure_works_dashboard.xlsx` (~37 MB, tracked with Git LFS)

![Excel dashboard](https://github.com/surajrc4/Data-Analytics-Portfolio/blob/main/Projects/AdventureWorks-Sales-Analysis/Excel/AdventureWorks-Excel-Dashboard.png)

## What's inside

| Sheet | Contents |
|---|---|
| `Fact_Sales_Old`, `Fact_Sales_New` | Raw sales data (about 5.6K and 54.8K rows) |
| `DimSalesTerritory`, `DimProdCategory`, `DimProdSubCategory`, `DimProduct`, `DimDate`, `Dimcustomer` | Dimension tables |
| `Fact_Sales_Combined` | Appended fact table (~60K rows) with lookups and calculated columns |
| `PowerPivots & Charts` | 8 PivotTables and 7 charts behind the dashboard |
| `Sales & Performance Dashboard` | Final dashboard sheet |
| `Ques` | The original assignment questions (Q0–Q13) |
| `Steps Exl`, `Steps PBI` | Step-by-step build notes for Excel and for Power BI |

## How it was built

1. **Power Query:** imported all 8 files, appended `Fact_Sales_Old` + `Fact_Sales_New` into `Fact_Sales_Combined`, fixed data types, removed all-null columns and filled nulls (details in `Steps Exl`).
2. **Added `CustomerFullName`** in `Dimcustomer` from first, middle and last name.
3. **`XLOOKUP`** to bring `ProductName`, `CustomerFullName` and `LookupUnitPrice` into the fact table.
4. **Date columns** from `OrderDateKey`: Year, Month, MonthName, Quarter, YearMonth, WeekDayNo, WeekDayName, FinancialMonth, FinancialQuarter.
5. **Recalculated measures:** `SalesAmntRecalculated = UnitPrice × OrderQuantity × (1 − UnitPriceDiscountPct)`, `ProductCostRecalculated = ProductStandardCost × OrderQuantity`, then `Profit`.
6. **Data Model (Power Pivot)** with relationships across the fact and dimension tables.
7. **PivotTables → charts → dashboard**, with slicers.

## Dashboard contents

- **KPI cards:** Total Sales 29.36M · Total Profit 12.08M · Profit % 41.15% · Orders 27.66K · Qty Sold 60.40K · Avg Order Value $1,061.45
- **Charts:** yearly sales (bar), monthly sales (line), quarterly sales (pie), sales vs production cost (combo), sales by region, top 10 products, top 10 customers
- **Slicers:** Quarter, Month, Year, Region, Product Category

## Measures used (from `Steps PBI` / `Steps Exl`)

```
Total Sales    = SUM(Fact_Sales_Combined[SalesAmntRecalculated])
Total Profit   = SUM(Fact_Sales_Combined[Profit])
Profit %       = DIVIDE(SUM([Profit]), SUM([SalesAmntRecalculated]), 0)
# Orders       = DISTINCTCOUNT(Fact_Sales_Combined[SalesOrderNumber])
Avg Order Value = DIVIDE([Total Sales], [# Orders], 0)
```

## Tips

- Open in desktop Excel (Windows) for full Power Query, Data Model and slicer support.
- If the PivotTables look empty, use **Data → Refresh All**.
- Years 2010 and 2014 contain only a few records, so they look tiny next to 2011–2013.

Back to the [project README](../README.md).
