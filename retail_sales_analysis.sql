-- ============================================================
-- SQL RETAIL SALES ANALYSIS
-- Dataset: Sample Superstore
-- Database: retail_sales.db
-- Tool: DB Browser for SQLite
--
-- Purpose:
-- Explore retail sales, profitability, customer segments,
-- shipping modes, product performance, and discount patterns.
--
-- Note:
-- Run these queries after importing the CSV into a table named sales.
-- Column names are case-sensitive only where quoted for clarity.
-- ============================================================


-- ------------------------------------------------------------
-- 1. DATA EXPLORATION
-- ------------------------------------------------------------

-- Preview the first 10 records.
SELECT *
FROM sales
LIMIT 10;

-- Count all records in the dataset.
SELECT COUNT(*) AS total_records
FROM sales;


-- ------------------------------------------------------------
-- 2. OVERALL SALES AND PROFIT
-- ------------------------------------------------------------

-- Calculate total revenue.
SELECT ROUND(SUM(Sales), 2) AS total_revenue
FROM sales;

-- Calculate total profit.
SELECT ROUND(SUM(Profit), 2) AS total_profit
FROM sales;

-- View total records, sales, and profit together.
SELECT
    COUNT(*) AS total_records,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit
FROM sales;


-- ------------------------------------------------------------
-- 3. SALES BY CATEGORY
-- ------------------------------------------------------------

SELECT
    Category,
    ROUND(SUM(Sales), 2) AS total_sales
FROM sales
GROUP BY Category
ORDER BY total_sales DESC;


-- ------------------------------------------------------------
-- 4. SALES BY REGION
-- ------------------------------------------------------------

SELECT
    Region,
    ROUND(SUM(Sales), 2) AS total_sales
FROM sales
GROUP BY Region
ORDER BY total_sales DESC;


-- ------------------------------------------------------------
-- 5. TOP 10 PRODUCTS BY REVENUE
-- ------------------------------------------------------------

SELECT
    "Product Name",
    ROUND(SUM(Sales), 2) AS total_sales
FROM sales
GROUP BY "Product Name"
ORDER BY total_sales DESC
LIMIT 10;


-- ------------------------------------------------------------
-- 6. TOP 10 PRODUCTS BY QUANTITY SOLD
-- ------------------------------------------------------------

SELECT
    "Product Name",
    SUM(Quantity) AS total_quantity
FROM sales
GROUP BY "Product Name"
ORDER BY total_quantity DESC
LIMIT 10;


-- ------------------------------------------------------------
-- 7. MONTHLY SALES TREND
-- Order Date in this dataset is stored as M/D/YYYY text.
-- The expression below extracts the year and month safely
-- when month and day values have one or two digits.
-- ------------------------------------------------------------

SELECT
    substr("Order Date",
        instr("Order Date", '/') +
        instr(substr("Order Date", instr("Order Date", '/') + 1), '/') + 1
    ) || '-' ||
    printf(
        '%02d',
        CAST(substr("Order Date", 1, instr("Order Date", '/') - 1) AS INTEGER)
    ) AS sales_month,
    ROUND(SUM(Sales), 2) AS monthly_sales
FROM sales
GROUP BY sales_month
ORDER BY sales_month;


-- ------------------------------------------------------------
-- 8. TOP 5 MONTHS BY SALES
-- ------------------------------------------------------------

SELECT
    sales_month,
    monthly_sales
FROM (
    SELECT
        substr("Order Date",
            instr("Order Date", '/') +
            instr(substr("Order Date", instr("Order Date", '/') + 1), '/') + 1
        ) || '-' ||
        printf(
            '%02d',
            CAST(substr("Order Date", 1, instr("Order Date", '/') - 1) AS INTEGER)
        ) AS sales_month,
        ROUND(SUM(Sales), 2) AS monthly_sales
    FROM sales
    GROUP BY sales_month
)
ORDER BY monthly_sales DESC
LIMIT 5;


-- ------------------------------------------------------------
-- 9. YEARLY SALES PERFORMANCE
-- ------------------------------------------------------------

SELECT
    substr("Order Date",
        instr("Order Date", '/') +
        instr(substr("Order Date", instr("Order Date", '/') + 1), '/') + 1
    ) AS sales_year,
    ROUND(SUM(Sales), 2) AS yearly_sales
FROM sales
GROUP BY sales_year
ORDER BY yearly_sales DESC;


-- ------------------------------------------------------------
-- 10. CUSTOMER SEGMENT PERFORMANCE
-- ------------------------------------------------------------

SELECT
    Segment,
    ROUND(SUM(Sales), 2) AS total_sales,
    SUM(Quantity) AS total_quantity,
    ROUND(SUM(Profit), 2) AS total_profit
FROM sales
GROUP BY Segment
ORDER BY total_sales DESC;


-- ------------------------------------------------------------
-- 11. SHIPPING MODE PERFORMANCE
-- COUNT(*) counts records/rows, not necessarily unique orders.
-- ------------------------------------------------------------

SELECT
    "Ship Mode",
    COUNT(*) AS total_records,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit
FROM sales
GROUP BY "Ship Mode"
ORDER BY total_records DESC;


-- ------------------------------------------------------------
-- 12. CATEGORY-WISE PROFITABILITY
-- ------------------------------------------------------------

SELECT
    Category,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit
FROM sales
GROUP BY Category
ORDER BY total_profit DESC;


-- ------------------------------------------------------------
-- 13. TOP 10 SUB-CATEGORIES BY PROFIT
-- ------------------------------------------------------------

SELECT
    "Sub-Category",
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit
FROM sales
GROUP BY "Sub-Category"
ORDER BY total_profit DESC
LIMIT 10;


-- ------------------------------------------------------------
-- 14. LOSS-MAKING SUB-CATEGORIES
-- ------------------------------------------------------------

SELECT
    "Sub-Category",
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit
FROM sales
GROUP BY "Sub-Category"
HAVING SUM(Profit) < 0
ORDER BY total_profit ASC;


-- ------------------------------------------------------------
-- 15. DISCOUNT-LEVEL PERFORMANCE
-- Includes all discount values present in the dataset.
-- ------------------------------------------------------------

SELECT
    Discount,
    COUNT(*) AS total_records,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit
FROM sales
GROUP BY Discount
ORDER BY Discount;


-- ------------------------------------------------------------
-- 16. CHECK DISTINCT DISCOUNT VALUES
-- ------------------------------------------------------------

SELECT DISTINCT Discount
FROM sales
ORDER BY Discount;


-- ------------------------------------------------------------
-- 17. CHECK FOR MISSING DISCOUNT VALUES
-- ------------------------------------------------------------

SELECT
    COUNT(*) AS missing_discount_records
FROM sales
WHERE Discount IS NULL;


-- ------------------------------------------------------------
-- 18. CHECK DISCOUNT DATA TYPES AND RECORD COUNTS
-- ------------------------------------------------------------

SELECT
    typeof(Discount) AS discount_data_type,
    Discount,
    COUNT(*) AS total_records
FROM sales
GROUP BY typeof(Discount), Discount
ORDER BY discount_data_type, Discount;


-- ------------------------------------------------------------
-- 19. VALIDATE THE 32% DISCOUNT GROUP
-- ------------------------------------------------------------

SELECT
    COUNT(*) AS total_records,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit
FROM sales
WHERE Discount = 0.32;


-- ------------------------------------------------------------
-- 20. FINAL DATA VALIDATION
-- Compare these totals with the dataset's expected totals.
-- ------------------------------------------------------------

SELECT
    COUNT(*) AS total_records,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit
FROM sales;

-- End of SQL Retail Sales Analysis
