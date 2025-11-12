CREATE DATABASE PIZZA;
USE PIZZA;
SELECT * FROM PIZZAS;
SELECT * FROM PIZZA_TYPES;
SELECT * FROM ORDERS;
SELECT * FROM ORDER_DETAILS;



-- Basic:
-- 1. Retrieve the total number of orders placed.
SELECT COUNT(ORDER_ID) AS TOTAL_ORDERS FROM ORDERS;
-- OR
SELECT COUNT( DISTINCT ORDER_ID) AS TOTAL_ORDERS FROM ORDER_DETAILS;



-- 2. Calculate the total revenue generated from pizza sales.
SELECT 
    SUM(OD.QUANTITY * P.PRICE) AS TOTAL_REVENUE
FROM
    ORDER_DETAILS OD
        JOIN
    PIZZAS P ON OD.PIZZA_ID = P.PIZZA_ID;



-- 3. Identify the highest-priced pizza.
SELECT MAX(PRICE) FROM PIZZAS;



-- 4. Identify the most common pizza size ordered.
SELECT 
    P.SIZE, count(OD.QUANTITY) AS MOST_COMMON
FROM
    PIZZAS P
        JOIN
    ORDER_DETAILS OD ON P.PIZZA_ID = OD.PIZZA_ID
GROUP BY SIZE
ORDER BY SIZE
LIMIT 1;




-- 5. List the top 5 most ordered pizza types along with their quantities.
SELECT 
pt.pizza_type_id, SUM(od.QUANTITY) AS MOST_ORDERED
FROM
     pizza_types pt join pizzas p 
     on pt.pizza_type_id = p.pizza_type_id
     join 
     order_details od 
     on od.pizza_id = p.pizza_id
GROUP BY pt.pizza_type_id
ORDER BY MOST_ORDERED 
DESC
 limit 5;




-- Intermediate:
-- 6. Join the necessary tables to find the total quantity of each pizza category ordered.
SELECT 
    SUM(QUANTITY) AS TOTAL_QUANTITY, PT.CATEGORY
FROM
    ORDER_DETAILS OD
        RIGHT JOIN
    PIZZAS P ON OD.PIZZA_ID = P.PIZZA_ID
        RIGHT JOIN
    PIZZA_TYPES PT ON P.PIZZA_TYPE_ID = PT.PIZZA_TYPE_ID
GROUP BY CATEGORY
ORDER BY TOTAL_QUANTITY desc;




-- 7. Determine the distribution of orders by hour of the day.
SELECT 
    EXTRACT(HOUR FROM time) AS order_hour,
    COUNT(*) AS order_count
FROM
    orders
GROUP BY order_hour
ORDER BY order_hour;




-- 8. Join relevant tables to find the category-wise distribution of pizzas.
SELECT 
    CATEGORY, COUNT(name) AS DISTRIBUTION
FROM
    PIZZA_TYPES
GROUP BY category;



-- 9. Group the orders by date and calculate the average number of pizzas ordered per day.
SELECT 
    ROUND(AVG(quantity), 0)
FROM
    (SELECT 
        o.date, SUM(od.quantity) AS quantity
    FROM
        orders o
    JOIN order_details od ON o.order_id = od.order_id
    GROUP BY o.date) AS order_quantity;
    




-- 10. Determine the top 3 most ordered pizza types based on revenue.
SELECT 
    SUM(OD.QUANTITY * P.PRICE) AS TOTAL_REVENUE,
    PT.PIZZA_TYPE_ID
FROM
    ORDER_DETAILS OD
        JOIN
    PIZZAS P ON OD.PIZZA_ID = P.PIZZA_ID
        JOIN
    PIZZA_TYPES PT ON P.PIZZA_TYPE_ID = PT.PIZZA_TYPE_ID
GROUP BY PIZZA_TYPE_ID
ORDER BY TOTAL_REVENUE DESC
LIMIT 3;



-- Advanced:
-- 11. Calculate the percentage contribution of each pizza type to total revenue.

SELECT 
    pt.category,
    ROUND(SUM(od.quantity * p.price )/ (SELECT 
                    ROUND(SUM(od.quantity * p.price), 2) AS sales
                FROM
                    order_details od
                        JOIN
                    pizzas p ON p.pizza_id = od.pizza_id) * 100,
            2) AS revenue
FROM
    pizza_types pt
        JOIN
    pizzas p ON pt.pizza_type_id = p.pizza_type_id
        JOIN
    order_details od ON p.pizza_id = od.pizza_id
GROUP BY pt.category
ORDER BY revenue DESC;






-- 12. Analyze the cumulative revenue generated over time.
select date
,sum(revenue)over (order by date)as cum_revenue
 from (select o.date,sum(od.quantity*p.price) as 
revenue 
from order_details od
 join pizzas p on od.pizza_id=p.pizza_id 
join orders o on o.order_id=od.order_id
group by o.date)as sales;













