# 📊 Adventure Works – Power BI Dashboard

**File:** `adventure_works_dashboard.pbix` (~32 MB, tracked with Git LFS)

![Power BI dashboard](https://github.com/surajrc4/Data-Analytics-Portfolio/blob/main/Projects/AdventureWorks-Sales-Analysis/PowerBI/AdventureWorks-PowerBI-Dashboard.png)

## Requirements

- Power BI Desktop (free, Windows). Open the `.pbix` directly; the data is embedded in the file.

## Report layout

**Title:** *Sales Performance Dashboard* (Adventure Works logo, Tidal theme)

| Section | Visuals |
|---|---|
| KPI cards | Total Sales 29.36M · Total Orders 28K · Total Profit 12.08M · Profit % 41.15% · Products Sold 60K |
| Slicers | Year, Month, Quarter, Product Category, Region |
| Time | Yearwise sales (bar), Monthwise sales (line), Quarterwise sales (pie) |
| Cost vs revenue | Sales vs Production Cost (combo chart) |
| Breakdowns | Sales by Region (treemap), Sales by Product (table), Sales by Customer (table) |

## Data model

Snowflake schema, built from the same tables as the Excel and SQL versions:

```
DimProdCategory ─< DimProdSubCategory ─< DimProduct ─< Fact_Sales_Combined >─ Dimcustomer
                                                              │
                                  DimSalesTerritory >─────────┤
                                  DimDate           >─────────┘
```

`Fact_Sales_Combined` is the append of the old and new sales tables, with the same calculated columns as in the Excel version.

## DAX measures

The measure definitions are documented in the Excel workbook's `Steps PBI` sheet:

```DAX
Total Sales     := SUM(Fact_Sales_Combined[SalesAmntRecalculated])
Total Profit    := SUM(Fact_Sales_Combined[Profit])
Profit %        := DIVIDE(SUM(Fact_Sales_Combined[Profit]),
                          SUM(Fact_Sales_Combined[SalesAmntRecalculated]), 0)
# Orders        := DISTINCTCOUNT(Fact_Sales_Combined[SalesOrderNumber])
Production Cost := SUM(Fact_Sales_Combined[ProductCostRecalculated])
Avg Order Value := DIVIDE([Total Sales], [# Orders], 0)
Sales LY        := CALCULATE([Total Sales], DATEADD('Date'[Date], -1, YEAR))
YoY Growth %    := DIVIDE([Total Sales] - [Sales LY], [Sales LY], 0)
```

> Open **Model view** and **Modeling → Manage measures** in the file to see the measures actually used on this page; the list above is the documented set.

## Key insights

- 2013 is the peak year (~16.35M); Q4 contributes ~31% of sales.
- Australia leads regions (~9.06M), then Southwest (~5.72M).
- Mountain-200 and Road-150 bikes lead product sales.

Back to the [project README](../README.md).
