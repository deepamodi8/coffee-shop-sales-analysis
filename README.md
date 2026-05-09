# ☕ Coffee Shop Sales Analysis

## Project Overview
SQL-based analysis of coffee shop transaction data to uncover revenue trends, 
product performance, store comparisons, and customer purchasing patterns.

## Dataset
- **Source**: Maven Analytics
- **Records**: 149,116 transactions
- **Period**: January 2023 – June 2023
- **Stores:** 3 locations — Astoria, Hell's Kitchen, Lower Manhattan
- **Tool Used:** SQLite (DB Browser)

## Business Questions Answered
1. What is the total revenue generated across all stores?
2. How many transactions and items were sold per store location?
3. What are the top 5 product categories by total revenue?
4. Which product type has the highest average transaction value?
5. What is the monthly revenue trend across all stores?
6. Which store location performs best by total revenue?
7. What are the top 10 best selling products by quantity?
8. What are the peak hours by number of transactions?
9. Which product category ranks highest per store?
10. What is the month on month revenue growth rate per store?
11. Which transactions exceed average quantity sold?
12. What is the cumulative revenue trend by month?

## Key Findings
- Total revenue across all stores was **$698,812** over 6 months
- **Coffee and Tea** account for 67% of total revenue
- **Hell's Kitchen** leads in total revenue at $236,511
- **Lower Manhattan** has fewest transactions but highest spend per visit — indicating premium customer behavior
- **Peak hours** are 7 AM to 11 AM with 10 AM being the busiest
- **Earl Grey Rg** is the top selling individual product by quantity
- **Premium Beans** has the highest average transaction value at $43.40
- All stores experienced a **February dip** followed by strong recovery in March
- **May recorded the strongest growth** across all locations
- Cumulative revenue crossed **$500K by May 2023**

## SQL Concepts Used
- Aggregations — SUM, COUNT, AVG, ROUND
- GROUP BY, ORDER BY, HAVING
- LIMIT, DISTINCT
- Date and Time functions — strftime, substr
- Subqueries
- CTEs — Common Table Expressions
- Window Functions — RANK(), LAG(), SUM() OVER()
- PARTITION BY

## File Structure
```
coffee-shop-sales-analysis/
│
├── README.md
├── Coffee Shop Sales.csv
└── coffee_shop_analysis.sql
```
