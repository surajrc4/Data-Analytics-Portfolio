# 📊 Data Analytics Portfolio

End-to-end analytics projects that take raw data through **SQL → Excel → Power BI → Tableau**, with the same business questions answered in each tool.

| # | Project | Domain | Dataset | Headline KPIs |
|---|---------|---------|---------|---------------|
| 1 | [Adventure Works Sales Analysis](https://github.com/surajrc4/Data-Analytics-Portfolio/tree/main/Projects/Adventure%20Works%20Sales%20Analysis) | Retail / Internet Sales | AdventureWorks DW (Star Schema) | $29.36M Sales · $12.08M Profit · 41.15% Margin · 28K Orders |
| 2 | [Olist E-Commerce Analysis](https://github.com/surajrc4/Data-Analytics-Portfolio/tree/main/Projects/Olist%20E-Commerce%20Sales%20Analysis) | Brazilian Marketplace | Olist Public Dataset (9 Tables) | $13.6M Sales · 96K Customers · 3,095 Sellers · 4.1 Avg Rating |

## 🧰 Tools & skills

- **SQL (MySQL):** joins, `UNION ALL`, aggregations, `CASE`, window functions (`SUM() OVER`), date functions (`DATEDIFF`, `DAYOFWEEK`), subqueries
- **Excel:** data modelling, pivot tables, KPI cards, dashboard design
- **Power BI:** data model, relationships, slicers, interactive dashboards
- **Tableau:** calculated fields, dashboards, packaged workbooks (`.twbx`)

## 🖼️ Dashboard previews

### Adventure Works – Power BI
![Adventure Works Power BI](https://github.com/surajrc4/Data-Analytics-Portfolio/blob/main/Projects/Adventure%20Works%20Sales%20Analysis/Images/Adventure%20Works_PowerBI_Dashboard.png)

### Olist – Power BI
![Olist Power BI](https://github.com/surajrc4/Data-Analytics-Portfolio/blob/main/Projects/Olist%20E-Commerce%20Sales%20Analysis/Images/Olist%20E-commerce_PowerBI_Dashboard.png)

## 📁 Repository structure

```
data-analytics-portfolio/
├── README.md
├── LICENSE
├── .gitattributes            # Git LFS rules for large files
├── .gitignore
├── docs/
│   └── GITHUB_SETUP.md       # how to publish this repo
└── projects/
    ├── adventure-works-sales-analysis/
    │   ├── README.md
    │   ├── data/             # 8 source tables (.xlsx)
    │   ├── sql/              # analysis queries
    │   ├── excel/            # Excel dashboard
    │   ├── powerbi/          # .pbix
    │   ├── tableau/          # .twbx
    │   └── images/           # dashboard screenshots
    └── olist-ecommerce-analysis/
        └── (same layout, 9 CSV tables)
```

## ▶️ How to use

1. Clone the repo (**install [Git LFS](https://git-lfs.com) first** – several files exceed 50 MB):
   ```bash
   git lfs install
   git clone https://github.com/<your-username>/data-analytics-portfolio.git
   ```
2. Open a project folder and follow its README.
3. Open `.pbix` in Power BI Desktop, `.twbx` in Tableau Desktop/Public, `.xlsx` in Excel.

## 📄 Data sources & credits

- **Adventure Works** – Microsoft sample data warehouse (AdventureWorksDW).
- **Olist** – [Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce) (Kaggle, CC BY-NC-SA 4.0).

Data belongs to its respective owners; it is included here for educational/portfolio purposes only.

## 👤 Author

**Suraj Raghunath Chavan** · [LinkedIn](https://linkedin.com/in/surajrc4) · [Email](surajrc4@gmail.com)
