-- ==========================================================
-- Task 6: Sales Trend Analysis Using Aggregations
-- Internship: DataX Labs - Data Analyst
-- Tool: SQLite
-- Dataset: online_sales (orders table)
-- Goal: Analyze monthly revenue and order volume
-- ==========================================================


-- -----------------------------------------------
-- Step 1: Create the orders table
-- -----------------------------------------------

CREATE TABLE IF NOT EXISTS orders (
    order_id    TEXT,
    order_date  TEXT,      -- format: YYYY-MM-DD
    amount      REAL,
    product_id  TEXT
);


-- -----------------------------------------------
-- Step 2: Insert sample data (simulated dataset)
-- -----------------------------------------------

INSERT INTO orders VALUES ('ORD001', '2023-01-05', 1500.00, 'P01');
INSERT INTO orders VALUES ('ORD002', '2023-01-18', 2200.50, 'P02');
INSERT INTO orders VALUES ('ORD003', '2023-02-10', 1800.00, 'P01');
INSERT INTO orders VALUES ('ORD004', '2023-02-22', 3000.00, 'P03');
INSERT INTO orders VALUES ('ORD005', '2023-03-07',  900.00, 'P02');
INSERT INTO orders VALUES ('ORD006', '2023-03-15', 2500.00, 'P01');
INSERT INTO orders VALUES ('ORD007', '2023-03-28', 1100.00, 'P03');
INSERT INTO orders VALUES ('ORD008', '2023-04-11', 4000.00, 'P02');
INSERT INTO orders VALUES ('ORD009', '2023-04-25', 1750.00, 'P01');
INSERT INTO orders VALUES ('ORD010', '2023-05-03', 2100.00, 'P03');
INSERT INTO orders VALUES ('ORD011', '2023-05-19', 3300.00, 'P02');
INSERT INTO orders VALUES ('ORD012', '2023-06-08', 1600.00, 'P01');


-- -----------------------------------------------
-- Query 1: Monthly Revenue + Order Volume (Full Year)
-- Grouping by year and month to see overall trend
-- Using strftime() since SQLite doesn't support EXTRACT()
-- -----------------------------------------------

SELECT
    strftime('%Y', order_date)  AS year,
    strftime('%m', order_date)  AS month,
    SUM(amount)                 AS total_revenue,
    COUNT(DISTINCT order_id)    AS order_volume
FROM orders
GROUP BY year, month
ORDER BY year ASC, month ASC;


-- -----------------------------------------------
-- Query 2: Q1 Filter (Jan - Mar 2023)
-- Using WHERE + BETWEEN to limit to a specific period
-- -----------------------------------------------

SELECT
    strftime('%Y', order_date)  AS year,
    strftime('%m', order_date)  AS month,
    SUM(amount)                 AS total_revenue,
    COUNT(DISTINCT order_id)    AS order_volume
FROM orders
WHERE order_date BETWEEN '2023-01-01' AND '2023-03-31'
GROUP BY year, month
ORDER BY year ASC, month ASC;


-- -----------------------------------------------
-- Query 3: Top 3 Months by Revenue
-- ORDER BY revenue DESC + LIMIT 3
-- -----------------------------------------------

SELECT
    strftime('%Y', order_date)  AS year,
    strftime('%m', order_date)  AS month,
    SUM(amount)                 AS total_revenue,
    COUNT(DISTINCT order_id)    AS order_volume
FROM orders
GROUP BY year, month
ORDER BY total_revenue DESC
LIMIT 3;
