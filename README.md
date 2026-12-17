# Global Retail Sales & Profitability Analysis (SQL + Power BI)

An end-to-end data analysis and business intelligence project examining **51,000+ global retail orders (2011–2014)** to uncover revenue drivers, margin leaks, shipping patterns, and customer segment performance.

---

## Executive Summary & KPIs

| Metric | Value | Key Takeaway |
| :--- | :--- | :--- |
| **Total Sales** | **$12.64M** | Consistent year-over-year growth with strong Q4 seasonal peaks |
| **Total Profit** | **$1.47M** | **11.63%** overall profit margin across all markets |
| **Total Orders** | **51K** | Driven primarily by the Consumer segment (~52% of revenue) |
| **Average Discount** | **14.29%** | Heavy discounting in select sub-categories significantly erodes margin |

---

## Key Business Insights (SQL & BI Findings)

* **Market & Regional Performance:** **APAC** generates the highest total revenue among global markets, followed by the **US**, **EU**, and **LATAM**. At the sub-region level, **Central** leads overall sales volume.
* **Category & Margin Analysis:** **Technology** is the top revenue and profit generator. Conversely, **Furniture**—particularly **Tables**—records the lowest profitability due to high shipping costs combined with aggressive discounting.
* **Customer Segments:** **Consumer** accounts for **51.94%** of total sales ($6.56M), followed by **Corporate** at **30.61%** ($3.87M) and **Home Office** at **17.44%** ($2.20M).
* **Shipping & Logistics:** **Standard Class** is the most frequently selected shipping mode (~60% of orders), serving as the primary fulfillment option for balancing delivery speed and cost efficiency.

---

## Dashboard Architecture (Power BI)

1. **Executive Overview (`Sales Performance`):** High-level KPI cards with DAX Year-over-Year (`vs LY`) variance indicators, sparkline trends, monthly sales vs. profit tracking, and market/category breakdowns.
   ![Executive Overview](dashboard/Screenshot%202026-12-17%20121709.png)
2. **Sales Analysis:** Chronological revenue and profit trends, regional performance rankings, and category profitability comparisons.
   ![Sales Analysis](dashboard/Screenshot%202026-12-17%20121718.png)
3. **Product & Customer Insights:** Top 10 products and top 10 customers by revenue, sub-category rankings, and segment revenue contribution.
   ![Product & Customer Insights](dashboard/Screenshot%202026-12-17%20121725.png)
---

## Tools & Technical Highlights

* **SQL:** Data exploration, multi-dimensional aggregations, profitability margin calculations, and shipping mode distribution queries.
* **Power BI & DAX:** Interactive 3-page report featuring custom DAX YoY variance measures, conditional formatting, synced cross-page dropdown slicers, and a one-click filter reset action.

---

## Repository Structure

```text
├── sql/
│   └── sales_profitability_analysis.sql   # Exploratory & KPI validation queries
├── dashboard/
│   ├── Sales_Performance_Dashboard.pbix   # Interactive Power BI report
│   └── screenshots/                       # Report page previews
├── reports/
│   └── Final_Business_Insights_Report.pdf # Executive summary deliverable
└── README.md
