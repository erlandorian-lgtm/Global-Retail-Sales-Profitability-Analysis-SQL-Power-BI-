# Global Retail Sales & Profitability Analysis (PostgreSQL + Power BI)

An end-to-end data analysis and business intelligence portfolio project examining **51,000+ retail orders (2011–2014)** to evaluate regional revenue drivers, margin leaks, shipping performance, and customer segments.

> **Dataset:** Public dataset — Global Superstore schema (51,000+ records, 2011–2014), analyzed as a personal portfolio project (not proprietary company data). *(Source: add link to Kaggle or dataset provider if applicable)*

---

## Executive Summary & KPIs

| Metric | Value | Key Takeaway |
| :--- | :--- | :--- |
| **Total Sales** | **$12.64M** | Consistent annual growth with strong Q4 seasonal peaks |
| **Total Profit** | **$1.47M** | **11.63%** overall profit margin across all markets |
| **Total Orders** | **51K** | Led by the Consumer segment (51.94% of revenue) |
| **Average Discount** | **14.29%** | Elevated discounting in select sub-categories weighs on margins |

---

## Key Business Insights (PostgreSQL & Power BI)

* **Market & Regional Performance:** **APAC** generates the highest revenue among global markets, followed by the **US**, **EU**, and **LATAM**. At the sub-region level, **Central** leads overall sales volume.
* **Category & Margin Leaks:** **Technology** delivers the strongest revenue and profit contribution. By contrast, **Furniture**—specifically **Tables**—is the least profitable sub-category (`$1467497.8` total profit, `11.61%` margin), coinciding with an average discount of `14.29%` and average shipping cost of `$26.37` per order.
* **Customer Segments:** **Consumer** drives **51.94%** of total sales (`$6.56M`), followed by **Corporate** at **30.61%** (`$3.87M`) and **Home Office** at **17.44%** (`$2.20M`).
* **Shipping & Fulfillment:** **Standard Class** is the most common shipping mode at `60%` of orders (`$26.37` avg. shipping cost), serving as the primary option for balancing delivery speed and fulfillment expense.

---

## What I'd Recommend

* **Cap Discounting on Low-Margin Sub-Categories:** Introduce discount approval thresholds on **Tables** (and other Furniture lines below target margin) and evaluate bundle pricing instead of flat markdowns.
* **Audit High-Cost Freight Routes:** Compare shipping costs against order profit across Furniture orders and shift non-urgent shipments toward **Standard Class** or regional fulfillment centers where margins are thinnest.
* **Prioritize Growth in Proven Markets & Segments:** Maintain inventory and promotional focus on **Technology**, the **Consumer** segment, and **APAC/US/EU**, where demand and profitability hold up best.
* **Plan Q4 Capacity Earlier:** Because sales consistently peak in **September–December**, stage high-velocity inventory and carrier capacity before Q4 to avoid expedited shipping premiums.

---

## Dashboard Architecture (Power BI)

1. **Executive Overview (`Sales Performance`):** High-level KPI cards with DAX Year-over-Year (`vs LY`) variance labels and color indicators, trend sparklines, monthly sales vs. profit tracking, and market/category breakdowns.
2. **Sales Analysis:** Monthly revenue and profit trends, regional rankings, and category profitability comparisons.
3. **Product & Customer Insights:** Top 10 products and customers by revenue, sub-category performance rankings, and segment revenue contribution.

## Dashboard Previews

### 1. Executive Overview
![Executive Overview](dashboard/Screenshot%202026-12-17%20121709.png)

### 2. Sales Analysis
![Sales Analysis](dashboard/Screenshot%202026-12-17%20121718.png)

### 3. Product & Customer Insights
![Product & Customer Insights](dashboard/Screenshot%202026-12-17%20121725.png)

---

## Tools & Technical Highlights

* **Database & SQL — PostgreSQL (DBeaver):** Loaded and queried `public.dataset` in PostgreSQL via DBeaver to validate KPIs, profitability margins, shipping shares, and rankings. *(Keep only the techniques used in your `.sql` file, e.g., `GROUP BY` aggregations, `NULLIF`/safe division, `CASE` conditional logic, CTEs, window functions such as `SUM() OVER ()` / `RANK()`.)*
* **BI & Visualization — Power BI Desktop & DAX:** Built a 3-page interactive report featuring dynamic YoY variance and conditional-color measures (`CALCULATE`, `REMOVEFILTERS`, `DIVIDE`, `SWITCH`, `FORMAT`), synced cross-page dropdown slicers, page navigation buttons, and a one-click reset button.

---

## Repository Structure

```text
├── sql/
│   └── sales_profitability_analysis.sql      # PostgreSQL queries (run in DBeaver)
├── dashboard/
│   ├── Sales_Performance_Dashboard.pbix      # Interactive Power BI report
│   ├── Screenshot 2026-12-17 121709.png      # Executive Overview preview
│   ├── Screenshot 2026-12-17 121718.png      # Sales Analysis preview
│   └── Screenshot 2026-12-17 121725.png      # Product & Customer Insights preview
├── reports/
│   └── Final_Business_Insights_Report.pdf    # Executive summary deliverable
└── README.md
```
