# Retail Sales Analysis Using SQL

## Project Overview
This project analyses the Sample Superstore retail dataset using SQL and SQLite. The objective is to explore sales performance, profitability, product trends, customer segments, shipping modes, and discount patterns.

## Tools Used
- SQL
- SQLite
- DB Browser for SQLite

## Dataset
- Dataset: Sample Superstore
- Table: `sales`
- Total records: 9,994

The original dataset was imported into SQLite for querying and analysis.

## Business Questions
1. What are the overall sales and profit?
2. Which categories and regions generate the highest sales?
3. Which products have the highest sales revenue and quantities?
4. How do sales vary by month and year?
5. Which customer segment contributes the most sales and profit?
6. Which shipping mode is used most frequently?
7. Which categories and sub-categories are most and least profitable?
8. How are discount levels associated with sales and profit?

## SQL Skills Practised
- Data exploration using `SELECT` and `LIMIT`
- Aggregate functions: `COUNT()`, `SUM()`, `ROUND()`
- `GROUP BY` and `ORDER BY`
- Filtering using `WHERE` and `HAVING`
- `DISTINCT` and subqueries
- Date extraction using `substr()`, `instr()`, and `printf()`
- Data type validation using `typeof()`
- Data validation and quality checks

## Key Findings

### 1. Overall Performance
- Total records: **9,994**
- Total sales: **$2,297,200.86**
- Total profit: **$286,397.02**

### 2. Category and Region Analysis
- Technology generated the highest category sales: **$836,154.03**.
- Technology also generated the highest category profit: **$145,454.96**.
- Office Supplies generated **$122,490.80** in profit.
- Furniture generated comparatively low profit: **$18,451.27**.
- Regional sales ranking: **West, East, Central, South**.

### 3. Product Performance
The analysis includes queries to identify the top 10 products by sales revenue and quantity sold.

Top three products by sales revenue:
1. Canon imageCLASS 2200 Advanced
2. Fellowes PB500 Electric Punch
3. Cisco TelePresence System EX90

Top three products by quantity sold:
1. Staples — 215 units
2. Staple Envelope — 170 units
3. Easy-staple Paper — 150 units

### 4. Time Analysis
- November 2017 recorded the highest monthly sales: **$118,447.83**.
- 2017 was the highest-sales year: **$733,215.26**.
- 2016 sales: **$609,205.60**.
- 2015 sales: **$470,532.51**.
- 2014 sales: **$484,247.50**.

Sales increased significantly from 2016 to 2017.

### 5. Customer Segment Analysis
- Consumer: sales **$1,161,401.35**, profit **$134,119.21**.
- Corporate: sales **$706,146.37**, profit **$91,979.13**.
- Home Office: sales **$429,653.15**, profit **$60,298.68**.

Consumer was the largest segment by both sales and profit.

### 6. Shipping Mode Analysis
Standard Class had the highest record count (**5,968**) and sales (**$1,358,215.74**).

Note: The query uses `COUNT(*)`, which counts records rather than distinct orders.

### 7. Profitability Analysis
- Copiers was the highest-profit sub-category: **$55,617.82**.
- Phones generated **$44,515.73** in profit.
- Accessories generated **$41,936.64** in profit.
- Tables recorded the largest sub-category loss: **-$17,725.48**.
- Bookcases and Supplies also recorded negative total profit.

### 8. Discount Analysis
The dataset contains 12 distinct discount values:

**0%, 10%, 15%, 20%, 30%, 32%, 40%, 45%, 50%, 60%, 70%, and 80%.**

Key observations:
- The 0% discount group generated the highest total profit: **$320,987.60**.
- Discount groups from 30% to 80% recorded negative total profit.
- The 70% discount group recorded the largest total loss: **-$40,075.36**.
- The 20% discount group generated positive profit of **$90,337.31**.

These results show an association between discount levels and profitability; they do not establish that discounts caused the losses.

## Data Validation
Final validation confirmed:
- Record count: **9,994**
- Total sales: **$2,297,200.86**
- Total profit: **$286,397.02**
- Distinct discount values: **12**
- Discount record counts sum to **9,994**.

## Project Files
- `retail_sales_analysis.sql` — SQL queries used for the analysis.
- SQLite database file — contains the imported Sample Superstore dataset.
- `README.md` — project documentation and key findings.

## Conclusion
This project provided practical experience in SQL-based retail data analysis. It explored sales, profitability, product performance, customer segments, regional trends, shipping modes, monthly and yearly sales, and discount patterns.

The analysis helped identify business trends and profitability differences across multiple dimensions using SQL queries.
