# 🧮 Olist – SQL Analysis

MySQL queries for the dashboard KPI cards and charts.

**File:** [`Olist-ECommerce-Sales-Analysis.sql`]

## Setup

1. Create a schema called `olist`.
2. Import the CSVs from [`../data`](https://github.com/surajrc4/Data-Analytics-Portfolio/tree/main/Projects/Olist-ECommerce-Sales-Analysis/Datasets) using these table names:

| CSV file | Table name used in the script |
|---|---|
| `olist_orders_dataset.csv` | `orders` |
| `olist_order_items_dataset.csv` | `items` |
| `olist_order_payments_dataset.csv` | `payments` |
| `olist_order_reviews_dataset.csv` | `reviews` |
| `olist_customers_dataset.csv` | `customers` |
| `olist_sellers_dataset.csv` | `sellers` |
| `olist_products_dataset.csv` | `products` |
| `product_category_name_translation.csv` | `product_category_name` |

`olist_geolocation_dataset.csv` is not used by the queries.

3. Make sure timestamp columns (`order_purchase_timestamp`, `order_delivered_customer_date`) are imported as `DATETIME`, otherwise `DATEDIFF` and `DAYOFWEEK` will not work.

## Query index

### KPI cards

| Query | Result | Logic |
|---|---|---|
| Total Sales | ~13.6M | `SUM(price)` from `items` |
| Total Customers | ~96K | `COUNT(DISTINCT customer_unique_id)` |
| Total Sellers | 3,095 | `COUNT(DISTINCT seller_id)` from `sellers` |
| Avg Rating | 4.1 | `AVG(review_score)` |
| Total Orders | ~99K | `COUNT(DISTINCT order_id)` from `orders` |
| Avg Order Value | – | `SUM(price) / COUNT(DISTINCT order_id)` |

### Charts

| # | Chart | Techniques |
|---|---|---|
| 1 | Avg delivery days for audio, electronics, pet_shop | 4-table `JOIN`, `DATEDIFF`, `IN` |
| 2 | Review score vs avg shipping days | `JOIN`, `DATEDIFF`, `GROUP BY` |
| 3 | Weekday vs weekend sales (77% / 23%) | `CASE`, `DAYOFWEEK`, window function `SUM() OVER ()` |
| 4 | Orders by payment type among 5-star reviews | `JOIN`, `COUNT(DISTINCT)` |
| 5 | Avg price and payment in São Paulo | scalar subqueries |

## Notes

- Chart 4 counts **orders** per payment type, not payment value, even though the dashboard title says "Payment Value".
- The chart queries use `#` comments, which are valid in MySQL only. Use `--` for other databases.
- Keep `customer_city = 'sao paulo'` lower-case and without the accent, as in the dataset.

## Why the dashboard totals differ

Each tool measures "sales" slightly differently, so totals are not identical across the Excel, Power BI and Tableau files:

| Metric | SQL / Power BI | Excel | Tableau |
|---|---|---|---|
| Total sales | 13.6M (`SUM(price)`) | 13.88M | 13M, plus a separate Total Revenue of 15.42M (`SUM(payment_value)`) |
| Sellers | 3,095 | 2.97K | – |
| Avg payment, São Paulo | 136 | 152.18 | 134.30 |
| Weekday / weekend split | 77% / 23% | 78% / 22% | ~77% / 23% |

Matching definitions (item price vs payment value, all sellers vs sellers with orders) would be a good follow-up improvement.

Back to the [project README](../README.md).
