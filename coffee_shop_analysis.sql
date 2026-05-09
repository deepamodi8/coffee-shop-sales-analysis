-- Coffee Shop Sales Analysis
-- Tool: SQLite | Dataset: Maven Analytics
-- Author: Deepa Kumari
-- ================================================

-- Q1: Total Revenue Generated Across All Stores
SELECT SUM(unit_price * transaction_qty) AS Total_revenue
FROM coffee_shop_sales;

-- Q2: Transactions and Items Sold Per Store Location
SELECT store_location, 
       COUNT(*) AS transaction_count,
       SUM(transaction_qty) AS total_items_sold
FROM coffee_shop_sales
GROUP BY store_location;

-- Q3: Top 5 Product Categories by Total Revenue with Percentage
SELECT 
    product_category,
    SUM(unit_price * transaction_qty) AS total_revenue,
    ROUND(SUM(unit_price * transaction_qty) * 100.0 / 
    (SELECT SUM(unit_price * transaction_qty) FROM coffee_shop_sales), 2) AS revenue_percentage
FROM coffee_shop_sales
GROUP BY product_category
ORDER BY total_revenue DESC
LIMIT 5;

-- Q4: Product Type with Highest Average Transaction Value
SELECT product_type, 
       ROUND(AVG(unit_price * transaction_qty), 2) AS Avg_transaction_val
FROM coffee_shop_sales
GROUP BY product_type
ORDER BY Avg_transaction_val DESC
LIMIT 5;

-- Q5: Monthly Revenue Trend Across All Stores
SELECT 
    strftime('%m', substr(transaction_date, 7, 4) || '-' || 
    substr(transaction_date, 4, 2) || '-' || 
    substr(transaction_date, 1, 2)) AS month,
    SUM(unit_price * transaction_qty) AS monthly_revenue
FROM coffee_shop_sales
GROUP BY month
ORDER BY month;

-- Q6: Best Performing Store by Total Revenue
SELECT store_location, 
       SUM(unit_price * transaction_qty) AS Total_Revenue
FROM coffee_shop_sales
GROUP BY store_location
ORDER BY Total_Revenue DESC;

-- Q7: Top 10 Best Selling Products by Quantity Sold
SELECT product_detail, 
       SUM(transaction_qty) AS Qty_sold
FROM coffee_shop_sales
GROUP BY product_detail
ORDER BY Qty_sold DESC
LIMIT 10;

-- Q8: Peak Hours by Number of Transactions
SELECT 
    strftime('%H', transaction_time) AS peak_hour,
    COUNT(*) AS num_of_transactions
FROM coffee_shop_sales
GROUP BY peak_hour
ORDER BY num_of_transactions DESC;

-- Q9: Product Category Revenue Rank Per Store
WITH category_revenue AS (
    SELECT 
        store_location,
        product_category,
        SUM(unit_price * transaction_qty) AS total_revenue
    FROM coffee_shop_sales
    GROUP BY store_location, product_category
)
SELECT 
    store_location,
    product_category,
    total_revenue,
    RANK() OVER (PARTITION BY store_location ORDER BY total_revenue DESC) AS rnk
FROM category_revenue;

-- Q10: Month on Month Revenue Growth Rate Per Store
WITH monthly_revenue AS (
    SELECT 
        store_location,
        strftime('%m', substr(transaction_date, 7, 4) || '-' || 
        substr(transaction_date, 4, 2) || '-' || 
        substr(transaction_date, 1, 2)) AS month,
        SUM(unit_price * transaction_qty) AS revenue
    FROM coffee_shop_sales
    GROUP BY store_location, month
),
growth AS (
    SELECT 
        store_location,
        month,
        revenue,
        LAG(revenue) OVER (PARTITION BY store_location ORDER BY month) AS prev_month_revenue
    FROM monthly_revenue
)
SELECT 
    store_location,
    month,
    revenue,
    prev_month_revenue,
    ROUND((revenue - prev_month_revenue) * 100.0 / prev_month_revenue, 2) AS growth_rate_pct
FROM growth
WHERE prev_month_revenue IS NOT NULL;

-- Q11: Transactions Where Quantity Sold is Above Average
SELECT *
FROM coffee_shop_sales
WHERE transaction_qty > (SELECT AVG(transaction_qty) 
                         FROM coffee_shop_sales);

-- Q12: Cumulative Revenue by Month Across All Stores
WITH monthly_rev AS (
    SELECT 
        strftime('%m', substr(transaction_date, 7, 4) || '-' || 
        substr(transaction_date, 4, 2) || '-' || 
        substr(transaction_date, 1, 2)) AS month,
        SUM(unit_price * transaction_qty) AS monthly_revenue
    FROM coffee_shop_sales
    GROUP BY month
)
SELECT 
    month,
    monthly_revenue,
    SUM(monthly_revenue) OVER (ORDER BY month) AS cumulative_revenue
FROM monthly_rev;



