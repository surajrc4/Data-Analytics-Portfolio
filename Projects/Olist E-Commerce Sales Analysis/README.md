# Olist – E-Commerce Store Analysis

Analysis of the Brazilian Olist marketplace covering sales, customers, sellers, delivery performance, reviews and payments, with SQL plus Excel, Power BI and Tableau dashboards.

![Power BI Dashboard](https://github.com/surajrc4/Data-Analytics-Portfolio/blob/main/Projects/Olist%20E-Commerce%20Sales%20Analysis/Images/Olist%20E-commerce_PowerBI_Dashboard.png)

## 🎯 Business questions

- What are total sales, customers, sellers, orders and average order value?
- How long does delivery take by product category?
- Does slower shipping lead to worse reviews?
- Do customers spend more on weekdays or weekends?
- Which payment types are used by customers who give 5-star reviews?
- What do average price and payment look like in São Paulo?

## 📈 KPIs

| Total Sales | Customers | Sellers | Avg Rating |
|---|---|---|---|
| $13.6M | 96K | 3,095 | 4.1 |

## 🔎 Key observations

- **Faster shipping = better reviews.** Average shipping time falls steadily from ~21 days (1-star) to ~11 days (5-star).
- **Weekdays dominate revenue:** ~$10.50M (77%) vs ~$3.09M (23%) on weekends.
- **Credit card is the main payment method** among 5-star orders (~44K), ahead of boleto (~11K) and voucher (~2K).
- **Delivery by category:** audio and electronics average ~13 days vs ~11 for pet shop.
- **São Paulo:** average payment (~136) exceeds average item price (~108), reflecting freight and installments.

## 🗂️ Data (`data/`)

Olist public dataset, 9 CSV tables: `customers`, `orders`, `order_items`, `order_payments`, `order_reviews`, `products`, `sellers`, `geolocation`, and `product_category_name_translation`.

Relationships: `orders` ↔ `customers` (customer_id) · `orders` ↔ `order_items` / `payments` / `reviews` (order_id) · `order_items` ↔ `products` (product_id) · `order_items` ↔ `sellers` (seller_id) · `products` ↔ `translation` (category name).

## 🧮 SQL (`sql/olist_analysis.sql`)

MySQL script with 6 KPI queries and 5 chart queries (joins, `DATEDIFF`, `CASE`, `SUM() OVER ()`, subqueries).

**Setup note:** queries assume a schema `olist` with tables renamed as follows:

| CSV | Table name used in SQL |
|---|---|
| olist_orders_dataset | `orders` |
| olist_order_items_dataset | `items` |
| olist_order_payments_dataset | `payments` |
| olist_order_reviews_dataset | `reviews` |
| olist_customers_dataset | `customers` |
| olist_sellers_dataset | `sellers` |
| olist_products_dataset | `products` |
| product_category_name_translation | `product_category_name` |

> Heads-up: the chart queries use `#` comments, which work in MySQL; use `--` for other databases.

## 📊 Dashboards

| Tool | File | Preview |
|---|---|---|
| Excel | [Download Excel Dashboard File](https://github.com/surajrc4/Data-Analytics-Portfolio/raw/refs/heads/main/Projects/Olist%20E-Commerce%20Sales%20Analysis/Excel/Olist%20E-Commerce%20Sales%20Analysis.xlsx?download=) | [Preview Excel Dashboard](https://github.com/surajrc4/Data-Analytics-Portfolio/blob/main/Projects/Olist%20E-Commerce%20Sales%20Analysis/Images/Olist%20E-commerce_Excel_Dashboard.png) |
| Power BI | [Download Power BI Dashboard File](https://github.com/surajrc4/Data-Analytics-Portfolio/raw/refs/heads/main/Projects/Olist%20E-Commerce%20Sales%20Analysis/PowerBI/Olist%20E-Commerce%20Sales%20Analysis.pbix?download=) | [Preview Power BI Dashboard](https://github.com/surajrc4/Data-Analytics-Portfolio/blob/main/Projects/Olist%20E-Commerce%20Sales%20Analysis/Images/Olist%20E-commerce_PowerBI_Dashboard.png) |
| Tableau | [Download Tableau Dashboard File](https://github.com/surajrc4/Data-Analytics-Portfolio/raw/refs/heads/main/Projects/Olist%20E-Commerce%20Sales%20Analysis/Tableau/Olist%20E-Commerce%20Sales%20Analysis.twbx?download=) | [Preview Tableau Dashboard](https://github.com/surajrc4/Data-Analytics-Portfolio/blob/main/Projects/Olist%20E-Commerce%20Sales%20Analysis/Images/Olist%20E-commerce_Tableau_Dashboard.png) |

Filters: Year, Month, Quarter, Customer State.

<details><summary>Excel dashboard</summary>

![Excel](https://github.com/surajrc4/Data-Analytics-Portfolio/blob/main/Projects/Olist%20E-Commerce%20Sales%20Analysis/Images/Olist%20E-commerce_Excel_Dashboard.png)
</details>

<details><summary>Tableau dashboard</summary>

![Tableau](https://github.com/surajrc4/Data-Analytics-Portfolio/blob/main/Projects/Olist%20E-Commerce%20Sales%20Analysis/Images/Olist%20E-commerce_Tableau_Dashboard.png)
</details>

## 🙏 Credit
Dataset: [Olist Brazilian E-Commerce Public Dataset](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce) on Kaggle (CC BY-NC-SA 4.0).

## 🛠️ Tools
MySQL · Excel · Power BI · Tableau
