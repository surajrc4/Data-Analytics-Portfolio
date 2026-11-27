# 📊 Data Analytics Portfolio

End-to-end analytics projects that take raw data through **SQL → Excel → Power BI → Tableau**, with the same business questions answered in each tool.

| Project | Domain | Dataset | Headline KPIs |
|---|---|---|---|
| [Adventure Works Sales Analysis](projects/adventure-works-sales-analysis) | Retail / Internet sales | AdventureWorks DW (star schema) | $29.36M sales · $12.08M profit · 41.15% margin · 28K orders |
| [Olist E-Commerce Analysis](projects/olist-ecommerce-analysis) | Brazilian marketplace | Olist public dataset (9 tables) | $13.6M sales · 96K customers · 3,095 sellers · 4.1 avg rating |

## 🧰 Tools & skills

- **SQL (MySQL):** joins, `UNION ALL`, aggregations, `CASE`, window functions (`SUM() OVER`), date functions (`DATEDIFF`, `DAYOFWEEK`), subqueries
- **Excel:** data modelling, pivot tables, KPI cards, dashboard design
- **Power BI:** data model, relationships, slicers, interactive dashboards
- **Tableau:** calculated fields, dashboards, packaged workbooks (`.twbx`)

## 🖼️ Dashboard previews

### Adventure Works – Power BI
![Adventure Works Power BI](projects/adventure-works-sales-analysis/images/powerbi_dashboard.png)

### Olist – Power BI
![Olist Power BI](projects/olist-ecommerce-analysis/images/powerbi_dashboard.png)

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
