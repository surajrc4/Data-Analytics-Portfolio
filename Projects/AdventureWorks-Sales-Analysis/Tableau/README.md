# 🟣 Adventure Works – Tableau Dashboard

**File:** [`AdventureWorks-Sales-Analysis.twbx`](https://github.com/surajrc4/Data-Analytics-Portfolio/tree/main/Projects/AdventureWorks-Sales-Analysis/Tableau) (packaged workbook with data extract, ~2 MB; tracked with Git LFS)

![Tableau Dashboard](https://github.com/surajrc4/Data-Analytics-Portfolio/blob/main/Projects/AdventureWorks-Sales-Analysis/Tableau/AdventureWorks-Tableau-Dashboard.png))

## Requirements

- Tableau Desktop or the free **Tableau Public** desktop app. The `.twbx` is packaged, so the data extract is included.

## Data source

One combined source based on `Fact_Sales_Combined` (the appended sales table with product, customer, territory and category fields joined in).

## Worksheets (14)

| Worksheet | Shows |
|---|---|
| `total sales`, `profit`, `total orders`, `PRODUCTS SOLD` | KPI tiles |
| `yearwise sales` | Sales by year (bar) |
| `MWS` / `monthly sales` | Sales by month (line) |
| `QWS` | Sales by quarter (pie) |
| `sales amount vs production cost` | Combined bar and line chart |
| `sales by region` | Sales by territory (area) |
| `10 products` / `TP` | Top 10 products |
| `top 10 customers` | Top 10 customers |
| `Sheet 14` | Scratch/supporting sheet |

## Calculated field

```
PROFIT % = (SUM([SalesAmount]) - SUM([ProductCostRecalculated])) / SUM([SalesAmount])
```

## Dashboard

Title *ADVENTURE WORKS* with 5 KPI tiles (Total Sales 29.36M, Total Profit 12.08M, Total Orders 28K, Profit 41.15%, Products Sold 60.40K), the charts above, and filters for **Year, Quarter, Product Category, Month Name and Territory/Region**. Selecting a region acts as a dashboard filter action on the other charts.

## Tips

- Tableau shows the dashboard on its own tab; the worksheets feed it.
- If values look off after opening, use **Data → Refresh**.

Back to the [project README](../README.md).
