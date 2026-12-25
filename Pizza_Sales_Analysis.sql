/*
Project: Pizza Sales Financial Analyst (Excel, SQL)
By Sidy Mbengue
Database: SQLite
Date: Dec 24 2026
DataSet Year: 2015
Objective: Analyze sale performance/revenue distribution/purchase patterns/product performance/using SQL to support decision making financially
*/

--Total Revenue 
SELECT ROUND(SUM(revenue), 2) AS Total_Revenue
FROM pizza_sales;
--Total Pizza sold (adds quantity of every pizza sold)
SELECT ROUND(SUM(revenue) / COUNT(DISTINCT order_id), 2)
AS Average_Order_Value
FROM pizza_sales;
--Total Orders (counts every unique customer order)
SELECT SUM(quantity) AS Total_Pizzas_Sold
FROM pizza_sales;
--Total Orders (counts every unique customer order)
SELECT COUNT(DISTINCT order_id) AS Total_Orders
FROM pizza_sales;
--Average Pizza Per Order
SELECT ROUND(1.0 * SUM(quantity) /
COUNT(DISTINCT order_id), 2)
AS Average_Pizzas_Per_Order
FROM pizza_sales;
--Daily Trend for Total Orders
SELECT
    CASE weekday_no
        WHEN 1 THEN 'Monday'
        WHEN 2 THEN 'Tuesday'
        WHEN 3 THEN 'Wednesday'
        WHEN 4 THEN 'Thursday'
        WHEN 5 THEN 'Friday'
        WHEN 6 THEN 'Saturday'
        WHEN 7 THEN 'Sunday'
    END AS Order_Day,
    COUNT(DISTINCT order_id) AS Total_Orders
FROM pizza_sales
GROUP BY weekday_no
ORDER BY weekday_no;
--Hourly Trend for the Total Orders
SELECT hour_no AS Order_Hour,
       COUNT(DISTINCT order_id) AS Total_Orders
FROM pizza_sales
GROUP BY hour_no
ORDER BY hour_no;
--Percentage of Sales by Pizza Category
SELECT category,
       ROUND(SUM(revenue), 2) AS Total_Revenue,
       ROUND(SUM(revenue) * 100.0 /
       (SELECT SUM(revenue) FROM pizza_sales), 2)
       AS Percentage
FROM pizza_sales
GROUP BY category
ORDER BY Total_Revenue DESC;
--Percentage of Sales by Pizza Size
SELECT size,
       ROUND(SUM(revenue), 2) AS Total_Revenue,
       ROUND(SUM(revenue) * 100.0 /
       (SELECT SUM(revenue) FROM pizza_sales), 2)
       AS Percentage
FROM pizza_sales
GROUP BY size
ORDER BY Total_Revenue DESC;
--Total Pizzas Sold by Category
SELECT category,
       SUM(quantity) AS Total_Quantity_Sold
FROM pizza_sales
GROUP BY category
ORDER BY Total_Quantity_Sold DESC;
--TOP 5 Best Selling Pizzas
SELECT product, SUM(quantity) AS total_pizzas_sold
FROM pizza_sales
GROUP BY product
ORDER BY total_pizzas_sold DESC
LIMIT 5;
--BOTTOm 5 Selling Pizzas
SELECT product, SUM(quantity) AS total_pizzas_sold
FROM pizza_sales
GROUP BY product
ORDER BY total_pizzas_sold ASC
LIMIT 5;
--The full data set for excel export
SELECT *
FROM pizza_sales;
