# 📗 Olist – Excel Dashboard

**File:** `olist_dashboard.xlsx` (~184 MB, tracked with Git LFS)

![Excel dashboard](../images/excel_dashboard.png)

> ⚠️ At ~184 MB this exceeds GitHub's 100 MB normal limit. Use Git LFS, or host the file externally and link it here (see [`docs/GITHUB_SETUP.md`](../../../docs/GITHUB_SETUP.md)).

## What's inside

| Sheet | Contents |
|---|---|
| 9 raw data sheets | Olist tables (geolocation, translation, sellers, products, orders, reviews, payments, items, customers) |
| `Merged_Tables` | One flattened table built in Power Query, plus custom columns |
| `Measures & Pivots` | KPI card values and the PivotTables behind each chart |
| `Dashboard` | Final dashboard |

## How it was built

1. Imported all 9 CSVs with **Power Query** (each one is a query in the workbook).
2. Merged orders, customers, payments, reviews, items, products (with English category names) and sellers into `Merged_Tables`.
3. Added custom columns: `Date`, `Day Name`, `Month Name`, `Quarter`, `Year`, `Day_Type_Custom` (Weekday/Weekend) and `Delivery_Days_Custom` (delivered date − purchase date).
4. Loaded the tables to the **Data Model** and created KPI measures.
5. Built PivotTables, then charts, then the dashboard with slicers.

## Dashboard contents

- **KPI cards:** Total Customers 96.10K · Total Sales $13.88M · Sellers 2.97K · Orders 96.48K
- **Charts:**
  - Weekday vs weekend payment (78% / 22%)
  - Orders by review score, paid by credit card (48.81K for 5-star)
  - Pet shop avg delivery days (compared with books_imported and food)
  - Avg price vs avg value, São Paulo
  - Review score vs shipping days
- **Slicers:** Year, Quarter, Month Name, Day Name

## Pivot results (from `Measures & Pivots`)

| Review score | 1 | 2 | 3 | 4 | 5 |
|---|---|---|---|---|---|
| Avg delivery days | 19.5 | 15.8 | 14.0 | 12.2 | 10.6 |
| Credit-card orders | 9,715 | 2,867 | 7,046 | 16,295 | 48,808 |

## Known quirk

The weekday + weekend figures in the pivot add up to ~$19.88M, more than the $13.88M total sales card. This usually happens when a flattened table joins several one-to-many tables, so some rows repeat. Worth checking before quoting that split.

## Tips

- Use desktop Excel (Windows); the file relies on Power Query and the Data Model.
- Opening can be slow because of the file size. Allow time for the first load.

Back to the [project README](../README.md).
