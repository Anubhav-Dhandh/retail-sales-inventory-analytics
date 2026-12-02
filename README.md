# 📊 Retail Sales & Inventory Analytics

**Turning retail data into business decisions using Excel, SQL and Power BI.**

![Power BI](https://img.shields.io/badge/Power%20BI-Dashboard-yellow)
![SQL](https://img.shields.io/badge/SQL-SQLite-blue)
![Excel](https://img.shields.io/badge/Excel-Data%20Analysis-green)
![Status](https://img.shields.io/badge/Project-Completed-brightgreen)

---

## 📌 Project Overview

What if a retail shop owner could understand which products generate the most revenue, which categories are more profitable, and when inventory might run out — all from one dashboard?

That was the idea behind this project.

I built a **Retail Sales & Inventory Analytics Dashboard** to explore how data analytics can help a retail business monitor sales performance, understand profitability and make better inventory decisions.

The project follows a complete analytics workflow, starting with data preparation and ending with an interactive Power BI dashboard.

**Note:** This project uses a simulated retail dataset created for learning and portfolio purposes. It does not contain actual customer or Puja Ghar business transaction records.

## 🎯 Business Problems

The project focuses on answering five important business questions:

1. Which products generate the highest revenue?
2. Which products sell the most units?
3. Which categories contribute the most to gross profit?
4. How is revenue changing over time?
5. How much inventory is available, and how long could it last at the observed sales rate?

## 🛠️ Tools & Technologies

| Tool | Purpose |
|---|---|
| Microsoft Excel | Data cleaning, validation and initial analysis |
| SQL (SQLite) | Querying, joining and analysing sales data |
| Power BI | Interactive dashboard and visualisation |
| DAX | Business calculations, KPIs and inventory measures |

## 🔄 Project Workflow

### 1. Data Preparation & Excel Analysis

Created two datasets:

- `products.csv` – Product information, pricing and inventory.
- `sales.csv` – Sales transactions, dates, quantities and selling prices.

Performed data quality checks:
- Checked missing values.
- Checked duplicate product and transaction IDs.
- Validated prices and quantities.
- Verified product ID consistency between datasets.

Created Excel calculations for:
- Profit per unit.
- Profit margin.
- Stock status.
- Revenue.
- Total cost.
- Gross profit.

### 2. SQL Analysis – SQLite

Imported the datasets into SQLite and performed business analysis using SQL.

Key SQL operations included:
- SELECT and WHERE.
- INNER JOIN.
- GROUP BY.
- SUM and aggregate functions.
- ORDER BY.
- CASE statements.

Queries were used to identify:
- Overall business performance.
- Revenue by product.
- Units sold by product.
- Daily revenue trends.
- Highest revenue day.
- Products requiring reorder attention.

The SQL queries are available in the `sql/` folder.

### 3. Power BI & Data Modelling

Imported the Products and Sales tables into Power BI.

Created a relationship using `product_id`:

**Products (One) → Sales (Many)**

Built DAX measures to calculate business KPIs.

Some of the key measures include:

**Total Revenue**
```dax
Total Revenue =
SUMX(
    sales,
    sales[quantity_sold] * sales[unit_selling_price]
)
```

**Total Cost**
```dax
Total Cost =
SUMX(
    sales,
    sales[quantity_sold] *
    RELATED(products[purchase_price])
)
```

**Gross Profit**
```dax
Gross Profit =
[Total Revenue] - [Total Cost]
```

**Gross Profit Margin**
```dax
Gross Profit Margin =
DIVIDE(
    [Gross Profit],
    [Total Revenue],
    0
)
```

**Stock Coverage (Days)**
```dax
Stock Coverage (Days) =
DIVIDE(
    SUM(products[stock_qty]),
    [Average Daily Units Sold],
    0
)
```

Additional measures were created for inventory value, potential sales value, product ranking and reorder monitoring.

## 📈 Dashboard Features

The Power BI dashboard is divided into three analytical sections.

**1. Sales Performance**
- Total Revenue
- Total Cost
- Gross Profit
- Total Units Sold
- Daily Revenue Trend
- Revenue by Category

**2. Product Performance**
- Top Products by Revenue
- Gross Profit by Category
- Product Revenue Ranking
- Product Performance Details

**3. Inventory Management**
- Total Inventory Value
- Potential Sales Value
- Inventory Profit Margin
- Products to Reorder
- Current Stock Monitoring
- Average Daily Units Sold
- Stock Coverage (Days)

Interactive category and date slicers allow users to explore the dashboard from different perspectives.

## 🔍 Key Findings

Based on the simulated dataset:

| Metric | Result |
|---|---:|
| Total Products | 15 |
| Sales Transactions | 20 |
| Total Units Sold | 107 |
| Total Revenue | ₹5,688 |
| Total Cost | ₹3,797 |
| Gross Profit | ₹1,891 |
| Gross Profit Margin | 33.26% |
| Highest Revenue Day | November 6, 2026 |
| Highest Daily Revenue | ₹1,020 |
| Highest Revenue Product | Small Idol |
| Small Idol Revenue | ₹900 |
| Highest Units Sold | Incense Sticks (18) |
| Total Inventory Value | ₹19,240 |
| Potential Sales Value | ₹28,895 |

### Inventory Insights

- No products were below or equal to their configured reorder levels in the initial inventory snapshot.
- Kalawa had the highest stock quantity at 100 units.
- Incense Sticks had 80 units in stock.
- Stock Coverage was calculated to estimate how many days current stock could last based on observed average daily sales.

## 🧠 What I Learned

This project helped me understand that data analytics is not just about creating charts or writing queries.

Some of my biggest learning experiences were:

- Understanding the difference between calculated columns and measures in DAX.
- Learning how filter context affects Power BI calculations.
- Identifying incorrect chart aggregations.
- Understanding how table relationships affect product-level analysis.
- Using standard deviation to understand demand variability.
- Exploring safety stock, supplier lead time and reorder point concepts.
- Understanding how analytical results can support business decisions.

I also learned that average demand alone is not always enough for inventory planning. Demand variability and supplier reliability matter too.

## ⚠️ Project Limitations

This project is a learning exercise using simulated data.

- The sales dataset covers only November 1–10, 2026.
- The limited observation period is insufficient for reliable long-term demand forecasting.
- Stock coverage assumes the observed average sales rate continues.
- Inventory reorder levels are predefined in the product dataset.
- No real supplier delivery history or reliability data is included.

These limitations would need to be addressed before applying the analysis to a real retail business.

## 📁 Project Structure

```text
retail-sales-inventory-analytics/
│
├── data/
│   ├── products.csv
│   └── sales.csv
│
├── database/
│   └── retail_analytics.db
│
├── excel-analysis/
│   ├── products_analysis.xlsx
│   └── sales_analysis.xlsx
│
├── sql/
│   └── task_7_sales_analysis.sql
│
├── powerbi/
│   └── retail_analytics_dashboard.pbix
│
├── screenshots/
│   └── dashboard.png
│
├── README.md
└── .gitignore
```

## 🚀 Future Improvements

Some areas I would like to explore next:

- Add more historical sales data.
- Build a proper date table in Power BI.
- Develop demand forecasting models.
- Improve reorder point calculations using demand and lead-time variability.
- Explore supplier performance analytics.
- Apply machine learning techniques for inventory demand prediction.

## 👨‍💻 About This Project

This is one of my hands-on projects as I continue learning Data Analytics and building towards Applied AI.

My approach has been to learn by building, making mistakes, investigating them and improving the solution step by step.

**The goal wasn't just to finish a dashboard. It was to understand how data can solve a business problem.**

---

⭐ If you find this project useful, feel free to explore the repository and share your feedback.