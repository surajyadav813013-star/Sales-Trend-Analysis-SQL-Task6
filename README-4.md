# 📊 Sales Trend Analysis Using SQL Aggregations — Task 6

> **DataX Labs Data Analyst Internship | Task 6**

---

## 🎯 Objective

Analyze monthly revenue and order volume from an online sales dataset using SQL aggregation functions.

---

## 🛠️ Tools Used

- **SQLite** (via DB Browser for SQLite)
- SQL — GROUP BY, SUM(), COUNT(DISTINCT), strftime(), BETWEEN, LIMIT

---

## 📁 Dataset

Simulated `online_sales` dataset with the following columns:

| Column      | Description                  |
|-------------|------------------------------|
| order_id    | Unique order identifier       |
| order_date  | Date of order (YYYY-MM-DD)   |
| amount      | Order value (revenue)        |
| product_id  | Product purchased             |

---

## 📝 What I Did

- Created and populated the `orders` table with sample sales data
- Used `strftime('%Y', order_date)` and `strftime('%m', order_date)` to extract year and month (SQLite alternative to `EXTRACT()`)
- Calculated **monthly revenue** using `SUM(amount)`
- Counted **unique orders** using `COUNT(DISTINCT order_id)`
- Filtered data for **Q1 2023** using `WHERE order_date BETWEEN ... AND ...`
- Retrieved **Top 3 months** by revenue using `ORDER BY total_revenue DESC LIMIT 3`

---

## 📊 Key Results

- **Highest revenue month:** April 2023 — ₹5,750
- **Most orders in a month:** March 2023 — 3 orders
- **Q1 Total Revenue:** ₹13,000.50

---

## 💡 Key Learnings

- How `GROUP BY` works with time-extracted columns
- Difference between `COUNT(*)` and `COUNT(DISTINCT col)`
- NULL values are automatically ignored in aggregate functions like `SUM()` and `COUNT()`
- `strftime()` is the SQLite way to extract date parts (instead of `EXTRACT()`)
- `ORDER BY` controls output order; `GROUP BY` controls aggregation groups

---

## 📂 Files

| File | Description |
|------|-------------|
| `sales_trend_analysis.sql` | Main SQL script with all queries |
| `results_table.md` | Output results for each query |
| `README.md` | Project documentation |

---

## 🙋 About

This project was completed as **Task 6** of the **DataX Labs Data Analyst Internship** program, focused on learning SQL aggregation and time-based trend analysis.
