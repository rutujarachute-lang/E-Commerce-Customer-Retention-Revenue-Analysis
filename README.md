# E-Commerce Customer Retention & Revenue Analysis

End-to-end analytics portfolio project built on **`ecommerce_retention_db`** using **MySQL (8.0+)** and **Power BI Desktop** to analyze customer segment retention, delivered net sales, order fulfillment outcomes, return risk, payment/channel mix, regional profitability, and top customers[cite: 1, 2].

---

## Project Highlights
- **Relational Reporting Layer:** Combines `customers` and `orders` tables using `INNER JOIN` and `LEFT JOIN` logic, conditional aggregations (`CASE WHEN`, `IF`, `COALESCE`), and MySQL window functions (`OVER ()`)[cite: 2].
- **Executive & Operational Coverage:** Spans 10 structured SQL analyses from top-level KPIs down to city sales, region-category profit rankings, and top-5 customer revenue[cite: 2].
- **Interactive BI Reporting:** Paired with `ECommerce_Revenue_Retention_Dashboard.pbix` and three exported dashboard views for visual inspection[cite: 1, 7, 8, 9].

---

## Dashboard Preview

### 1. Executive Overview
![Executive Overview](executive_overview.png)

### 2. Profit by Category & Region
![Profit by Category and Region](profit_by_category_region.png)

### 3. Return Rate & Margin Trends
![Return Rate and Margin Trends](return_rate_and_margin_trends.png)

---

## SQL Queries Included (`ecommerce_retention_queries.sql`)

| # | Analysis Module | Tables / Joins Used | Key Outputs |
| :- | :--- | :--- | :--- |
| 1 | Overall KPI Summary | `customers`, `orders` | Distinct customers, total & delivered orders, delivered net sales, AOV, return rate %[cite: 2] |
| 2 | Customer Segment Retention | `customers` LEFT JOIN `orders` | Segment counts, customer share %, order volume, delivered net sales[cite: 2] |
| 3 | Monthly Trend | `orders` | Delivered order count and net sales by order month[cite: 2] |
| 4 | Order Status Breakdown | `orders` | Share % across `delivered`, `returned`, `cancelled`, and `shipped`[cite: 2] |
| 5 | Category Performance | `orders` | Total orders, delivered net sales, returned orders, return rate %[cite: 2] |
| 6 | Payment Method Performance | `orders` | Delivered orders, net sales, AOV, order share % via `OVER ()`[cite: 2] |
| 7 | Acquisition Channel Performance | `orders` INNER JOIN `customers` | Delivered orders and net sales by acquisition channel[cite: 2] |
| 8 | Region & Category Profitability | `orders` INNER JOIN `customers` | Delivered orders, net sales, and `profit_amount` rankings[cite: 2] |
| 9 | City-Wise Sales Performance | `customers` INNER JOIN `orders` | Delivered orders and total delivered net sales by city[cite: 2] |
| 10 | Top Customers | `orders` INNER JOIN `customers` | Top 5 customers ranked by delivered net sales[cite: 2] |

---

## Repository Contents
- `README.md` — Project documentation and dashboard previews[cite: 1, 2, 7, 8, 9]
- `ecommerce_retention_queries.sql` — Finalized MySQL analytical query script[cite: 2]
- `ECommerce_Revenue_Retention_Dashboard.pbix` — Interactive Power BI report[cite: 1]
- `executive_overview.png` — Headline KPIs, sales trend, category sales, and share visuals[cite: 7]
- `profit_by_category_region.png` — Delivered profit & margin by category and region/segment[cite: 8]
- `return_rate_and_margin_trends.png` — Category return rates, segment margins, and trend visuals[cite: 9]

---

## How to Run
1. Create and populate `ecommerce_retention_db` (`customers` and `orders` tables) in **MySQL 8.0+**[cite: 2].
2. Run `ecommerce_retention_queries.sql` to reproduce the summary tables and rankings[cite: 2].
3. Open `ECommerce_Revenue_Retention_Dashboard.pbix` in **Power BI Desktop** to explore slicers and cross-filtering[cite: 1].

---

## Author
**Rutuja** (`ecommerce_retention_queries.sql`)[cite: 2]
