# 🔵 Olist – Tableau Dashboard

**File:** `olist_dashboard.twbx` (packaged workbook with data extract, ~24 MB; tracked with Git LFS)

![Tableau Dashboard](https://github.com/surajrc4/Data-Analytics-Portfolio/blob/main/Projects/Olist-ECommerce-Sales-Analysis/Tableau/Olist-Ecommerce-Tableau-Dashboard.png)

## Requirements

- Tableau Desktop or the free Tableau Public desktop app. The `.twbx` includes the extract.

## Data source

`olist_orders_dataset.csv` joined to the other Olist tables (customers, payments, reviews, items, products, translation) using multiple connections.

## Worksheets (17)

KPI tiles: `total sales`, `total customers`, `Total Revenue`, `Total Orders` · Charts: `review score`, `Monthly Trend`, `Top Categories`, `Weekday VS Weekend`, `Avg of price and pay of Sao paulo`, `avg pay value by pet shop` · KPI helper sheets: `KPI1 Day Type`, `KPI 2 Orders`, `KPI3 Pet Shop`, `KPI4 SP`, `KPI5 chart`, `KPI 5`.

## Calculated fields

| Field | Logic |
|---|---|
| Delivery Days | `DATEDIFF('second', purchase, delivered) / 86400` |
| Day Type | Weekday vs Weekend from the purchase date |
| Quarter | `'Q' + quarter` from the purchase timestamp |
| Total Orders | `COUNTD([order_id])` |
| Total Revenue | `SUM([payment_value])` |
| Avg Order Value | `SUM([payment_value]) / COUNTD([order_id])` |
| KPI2 Orders | distinct orders with 5-star review and credit-card payment |
| KPI 5 Correlation | `CORR(Delivery Days, review_score)` |

## Dashboard contents

- **KPI tiles:** Total Sales 13M · Total Customers 96K · Total Revenue 15.42M · Total Orders 43.8K
- **Charts:** review score vs avg delivery days (with trend line), yearly trend (0.05M in 2016, 6.92M in 2017, 8.45M in 2018), average payment (eletrodomésticos, pet_shop, audio), avg price vs payment value in São Paulo (106.87 vs 134.30), top product categories by revenue, weekday vs weekend payments (11.91M / 3.51M)
- **Filters:** Year, Month, Customer State

## Known quirk

The *Total Orders* tile shows 43.8K, well below the ~96–99K orders in the SQL, Power BI and Excel versions. It is worth checking whether that tile is filtered by a calculation or a join before quoting it.

Back to the [project README](../README.md).
