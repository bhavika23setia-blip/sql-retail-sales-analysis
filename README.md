# Retail Sales Analysis Using SQL

## Project Overview
This project explores the Sample Superstore retail dataset using SQL in DB Browser for SQLite. It analyses sales, profit, product performance, customer segments, shipping modes, and discount patterns.

## Tools Used
- SQLite
- DB Browser for SQLite
- SQL

## Dataset
- Dataset: Sample Superstore
- SQLite table: `sales`
- Records: 9,994

The original CSV was imported into SQLite as the `sales` table.

## Business Questions
1. What are the overall sales and profit?
2. Which categories and regions generate the most sales?
3. Which products have the highest sales revenue and quantities?
4. How do sales vary by month and year?
5. Which customer segment contributes the most sales and profit?
6. Which shipping mode is used most frequently?
7. Which categories and sub-categories are most and least profitable?
8. How are discount levels associated with sales and profit?

## SQL Skills Practised
- `SELECT`, `LIMIT`, `DISTINCT`
- Aggregate functions: `COUNT()`, `SUM()`, `ROUND()`
- `GROUP BY`, `ORDER BY`
- `WHERE`, `HAVING`
- Subqueries
- Date text extraction and formatting with `substr()`, `instr()`, and `printf()`
- Data type checks with `typeof()`
- Data validation

## Key Findings

### Overall Performance
- Total records: **9,994**
- Total sales: **2,297,200.86**
- Total profit: **286,397.02**

### Category and Region
- Technology had the highest category sales: **836,154.03**.
- Sales by region ranked: **West, East, Central, South**.
- Technology had the highest category profit: **145,454.95**.
- Office Supplies profit was **122,490.80**; Furniture profit was **18,541.27**.

### Product Performance
Top three products by sales revenue:
1. Canon imageCLASS 2200 Advanced
2. Fellowes PB500 Electric Punch
3. Cisco TelePresence System EX90

Top three products by quantity:
1. Staples — 215
2. Staple Envelope — 170
3. Easy-staple Paper — 150

### Time Analysis
- November 2017 was the highest-sales month: **118,447.82**.
- December 2017: **96,999.04**.
- September 2017: **87,866.65**.
- 2017 was the highest-sales year: **733,215.26**.
- 2016: **609,205.60**; 2015: **484,247.50**; 2014: **470,532.51**.

### Customer Segments
- Consumer: sales **1,161,401.34**, profit **134,119.21**.
- Corporate: sales **706,146.37**, profit **91,979.13**.
- Home Office: sales **429,653.15**, profit **60,298.68**.

Consumer was the largest segment by sales and profit.

### Shipping Modes
Standard Class had the highest record count (**5,968**) and sales (**1,358,215.74**). The query counts rows, not distinct order IDs.

### Profitability
- Copiers was the highest-profit sub-category in the top-10 results: **55,617.82**.
- Tables (**-17,725.48**), Bookcases (**-3,472.56**), and Supplies (**-1,189.10**) had negative total profit.

### Discount Analysis
The 12 distinct discount values were 0%, 10%, 15%, 20%, 30%, 32%, 40%, 45%, 50%, 60%, 70%, and 80%.

Discount levels from 30% through 80% had negative total profit in the grouped results. The 70% discount group had the largest total loss (**-40,075.36**). This is an observed association and does not prove that discounts caused the losses.

## Data Validation
The final validation query returned:
- Record count: **9,994**
- Total sales: **2,297,200.86**
- Total profit: **286,397.02**

The record counts across all 12 discount values also totalled 9,994.

## Project Files
- `retail_sales_analysis.sql` — SQL queries used for the analysis.
- `retail_sales.db` — SQLite database containing the imported `sales` table.
- Original Sample Superstore CSV — source dataset.
- `README.md` — project overview and findings.

## Conclusion
This project provided hands-on practice in querying retail data with SQL. It explored revenue and profitability across products, categories, regions, customer segments, shipping modes, time periods, and discount levels.
