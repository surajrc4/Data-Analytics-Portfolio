# 📊 Olist – Power BI Dashboard

**File:** `olist_dashboard.pbix` (~68 MB, tracked with Git LFS)

![Power BI Dashboard](https://github.com/surajrc4/Data-Analytics-Portfolio/blob/main/Projects/Olist-ECommerce-Sales-Analysis/PowerBI/Olist-Ecommerce-PowerBI-Dashboard.png)

## Requirements

- Power BI Desktop (free, Windows). Data is embedded in the `.pbix`.

## Report layout

One page, *E-Commerce Store Analysis Dashboard*, with a left **filter panel** (Year, Month, Quarter, Customer State) and bookmarks.

| Section | Visuals |
|---|---|
| KPI cards | Total Sales 13.6M · Total Customers 96K · Total Sellers 3,095 · Avg Rating 4.1 |
| Delivery | Product category-wise avg delivery days (audio 13, electronics 13, pet_shop 11) |
| Reviews | Review score vs shipping days (21 → 11 days from 1-star to 5-star) |
| Payments | Weekend vs weekday payment (23% / 77%) · Payment value for review score 5 (credit card 44K, boleto 11K, voucher 2K) |
| Geography | Avg price and payment of São Paulo (136 vs 108) |

## Data model

Built from the 9 Olist tables:

```
customers ─< orders >─ order_items >─ products >─ product_category_name_translation
              │              └─────< sellers
              ├─< order_payments
              └─< order_reviews
```

## Key insights

- Faster shipping goes with higher review scores.
- Weekdays generate ~77% of sales.
- Credit card is the dominant payment method among 5-star orders.

## Tips

- Use the filter panel to explore a single state or year; the cards and charts all react.
- The numbers here match the SQL queries. See the [SQL README](https://github.com/surajrc4/Data-Analytics-Portfolio/blob/main/Projects/Olist-ECommerce-Sales-Analysis/SQL/README.md#why-the-dashboard-totals-differ) for how they differ from the Excel and Tableau versions.

Back to the [project README](../README.md).
