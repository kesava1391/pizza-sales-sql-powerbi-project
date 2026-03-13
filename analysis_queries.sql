-- What is the Total Revenue generated from pizza sales?
SELECT SUM(total_price) AS Total_Revenue
FROM pizza_sales;


-- What is the Average Order Value?
SELECT SUM(total_price) / COUNT(DISTINCT order_id) AS Avg_Order_Value
FROM pizza_sales;


-- What is the Total Number of Pizzas Sold?
SELECT SUM(quantity) AS Total_Pizzas_Sold
FROM pizza_sales;


-- What is the Total Number of Orders placed?
SELECT COUNT(DISTINCT order_id) AS Total_Orders
FROM pizza_sales;


-- What is the Average Number of Pizzas per Order?
SELECT CAST(SUM(quantity) AS DECIMAL(10,2)) /
       CAST(COUNT(DISTINCT order_id) AS DECIMAL(10,2))
       AS Avg_Pizzas_Per_Order
FROM pizza_sales;


-- What is the Daily Trend of Total Orders?
SELECT TO_CHAR(order_date,'FMDAY') AS Order_Day,
       COUNT(DISTINCT order_id) AS Orders
FROM pizza_sales
GROUP BY TO_CHAR(order_date,'FMDAY'),
         TO_CHAR(order_date,'D')
ORDER BY TO_CHAR(order_date,'D');


-- What is the Monthly Trend of Total Orders?
SELECT TO_CHAR(order_date,'FMMONTH') AS Month_Name,
       COUNT(DISTINCT order_id) AS Orders
FROM pizza_sales
GROUP BY TO_CHAR(order_date,'FMMONTH'),
         TO_CHAR(order_date,'MM')
ORDER BY TO_CHAR(order_date,'MM');


-- What Percentage of Total Revenue Comes from Each Pizza Category?
SELECT pizza_category,
       SUM(total_price) * 100 /
       (SELECT SUM(total_price) FROM pizza_sales) AS Percentage
FROM pizza_sales
GROUP BY pizza_category;


-- What Percentage of Revenue Comes from Each Pizza Category in January?
SELECT pizza_category,
       SUM(total_price) * 100 /
       (SELECT SUM(total_price)
        FROM pizza_sales
        WHERE TO_CHAR(order_date,'MM') = '01') AS Percentage
FROM pizza_sales
WHERE TO_CHAR(order_date,'MM') = '01'
GROUP BY pizza_category;


-- What is the Revenue Contribution by Pizza Size?
SELECT pizza_size,
       ROUND(SUM(total_price),2) AS Total_Sales,
       ROUND(SUM(total_price) * 100 /
       (SELECT SUM(total_price) FROM pizza_sales),2) AS Percentage
FROM pizza_sales
GROUP BY pizza_size
ORDER BY Percentage;


-- What is the Revenue Contribution by Pizza Size in the First Quarter?
SELECT pizza_size,
       ROUND(SUM(total_price),2) AS Total_Sales,
       ROUND(SUM(total_price) * 100 /
       (SELECT SUM(total_price)
        FROM pizza_sales
        WHERE TO_CHAR(order_date,'Q')='1'),2) AS Percentage
FROM pizza_sales
WHERE TO_CHAR(order_date,'Q')='1'
GROUP BY pizza_size
ORDER BY Percentage;


-- What are the Top 5 Best-Selling Pizzas by Revenue?
SELECT pizza_name,
       SUM(total_price) AS Total_Revenue
FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Revenue DESC
FETCH FIRST 5 ROWS ONLY;


-- What are the Bottom 5 Least-Selling Pizzas by Revenue?
SELECT pizza_name,
       SUM(total_price) AS Total_Revenue
FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Revenue
FETCH FIRST 5 ROWS ONLY;