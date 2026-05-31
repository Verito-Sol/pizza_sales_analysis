-- total revenue 
SELECT SUM(total_price) AS total_revenue FROM pizza_sales

-- average order value 
SELECT (SUM(total_price) / COUNT(DISTINCT order_id)) AS avg_order_value FROM pizza_sales

-- total pizzas sold
SELECT SUM(quantity) AS total_pizza_sold FROM pizza_sales

-- total orders
SELECT COUNT(DISTINCT order_id) AS total_orders FROM pizza_sales

-- average pizzas per order 
SELECT CAST(CAST(SUM(quantity) AS DECIMAL (10,2)) / CAST(COUNT(DISTINCT order_id) AS DECIMAL (10,2)) AS DECIMAL (10,2))
AS avg_pizza_per_order  
FROM pizza_sales

-- daily trend for total orders
SELECT DATENAME (DW, order_date) AS order_day, COUNT(DISTINCT order_id) AS total_orders 
FROM pizza_sales 
GROUP BY DATENAME(DW, order_date)

-- hourly trend for orders
SELECT DATEPART(HOUR, order_time) AS order_hours, COUNT(DISTINCT order_id) AS total_orders
FROM  pizza_sales
GROUP BY DATEPART(HOUR, order_time)
ORDER BY DATEPART(HOUR, order_time)

-- Percentage of sales by pizza category
SELECT pizza_category, CAST(SUM(total_price) AS DECIMAL(10,2)) AS total_revenue,
CAST(SUM(total_price) * 100 / (SELECT SUM(total_price) from pizza_sales) AS DECIMAL(10,2)) AS PCT
FROM pizza_sales
GROUP BY pizza_category

-- Porcentage of sales by pizza size 
SELECT pizza_size, CAST(SUM(total_price) AS DECIMAL(10,2)) AS total_revenue,
CAST(SUM(total_price) * 100 / (SELECT SUM(total_price) from pizza_sales) AS DECIMAL(10,2)) AS PCT
FROM pizza_sales
GROUP BY pizza_size
ORDER BY pizza_size

-- total pizzas sold by pizza category 
SELECT pizza_category, SUM(quantity) AS total_quantity_sold
FROM pizza_sales
WHERE MONTH(order_date) = 2 
GROUP BY pizza_category
ORDER BY total_quantity_sold DESC

-- top 5 best sellers by total pizzas sold 
SELECT TOP 5 pizza_name, SUM(quantity) AS total_pizza_sold
FROM pizza_sales
GROUP BY pizza_name
ORDER BY  total_pizza_sold DESC

-- bottom 5 best sellers by total pizzas sold 
SELECT TOP 5 pizza_name, SUM(quantity) AS total_pizza_sold
FROM pizza_sales
GROUP BY pizza_name
ORDER BY total_pizza_sold ASC



