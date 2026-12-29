-- 1 - Retrieve the total number of orders placed.
SELECT 
    COUNT(order_id) AS total_orders
FROM
    orders;

-- 2 - Calculate the total revenue generated from pizza sales.
SELECT 
    ROUND(SUM(order_details.quantity * pizzas.price),
            2) AS total_sales
FROM
    order_details
        JOIN
    pizzas ON pizzas.pizza_id = order_details.pizza_id;
    
-- 3 - Identify the highest-priced pizza.
SELECT 
    pizza_types.name, pizzas.price
FROM
    pizza_types
        JOIN
    pizzas ON pizza_types.pizza_type_id = pizzas.pizza_type_id
ORDER BY price DESC
LIMIT 1;

-- 4 - Identify the most common pizza size ordered.
SELECT 
    pizzas.size,
    COUNT(order_details.order_details_id) AS orders_countBy_size
FROM
    order_details
        JOIN
    pizzas ON order_details.pizza_id = pizzas.pizza_id
GROUP BY pizzas.size
ORDER BY orders_countBy_size DESC
LIMIT 1;

-- 5 - List the top 5 most ordered pizza types along with their quantities.
SELECT 
    pizza_types.pizza_type_id,
    pizza_types.name,
    SUM(order_details.quantity) AS total_order
FROM
    order_details
        JOIN
    pizzas ON order_details.pizza_id = pizzas.pizza_id
        JOIN
    pizza_types ON pizzas.pizza_type_id = pizza_types.pizza_type_id
GROUP BY pizza_types.name , pizza_types.pizza_type_id
ORDER BY total_order DESC
LIMIT 5;

-- 6 - Join the necessary tables to find the total quantity of each pizza category ordered.
SELECT 
    pizza_types.category,
    SUM(order_details.quantity) AS quantity
FROM
    order_details
        JOIN
    pizzas ON order_details.pizza_id = pizzas.pizza_id
        JOIN
    pizza_types ON pizzas.pizza_type_id = pizza_types.pizza_type_id
GROUP BY pizza_types.category
ORDER BY quantity DESC;

-- 7 - Determine the distribution of orders by hour of the day.
SELECT 
    HOUR(time) AS hour, COUNT(order_id) AS order_count
FROM
    orders
GROUP BY HOUR(time);

-- 8 - Join relevant tables to find the category-wise distribution of pizzas.
SELECT 
    category, COUNT(name)
FROM
    pizza_types
GROUP BY category;

-- 9 - Group the orders by date and calculate the average number of pizzas ordered per day.
SELECT 
    ROUND(AVG(qantity), 0) AS avg_pizza_order_per_day
FROM
    (SELECT 
        orders.date, SUM(order_details.quantity) AS qantity
    FROM
        orders
    JOIN order_details ON orders.order_id = order_details.order_id
    GROUP BY orders.date) AS order_qantity;

-- 10 - Determine the top 3 most ordered pizza types based on revenue.
SELECT 
    pizza_types.name,
    pizzas.pizza_type_id,
    ROUND(SUM(order_details.quantity * pizzas.price),
            2) AS revenue
FROM
    order_details
        JOIN
    pizzas ON order_details.pizza_id = pizzas.pizza_id
        JOIN
    pizza_types ON pizzas.pizza_type_id = pizza_types.pizza_type_id
GROUP BY pizzas.pizza_type_id , pizza_types.name
ORDER BY revenue DESC;

-- 11 - Calculate the percentage contribution of each pizza type to total revenue.
SELECT 
    pizza_types.category,
    ROUND(SUM(order_details.quantity * pizzas.price) / (SELECT 
                    ROUND(SUM(order_details.quantity * pizzas.price),
                                2) AS total_sales
                FROM
                    order_details
                        JOIN
                    pizzas ON pizzas.pizza_id = order_details.pizza_id) * 100,
            2) AS revenue
FROM
    pizza_types
        JOIN
    pizzas ON pizza_types.pizza_type_id = pizzas.pizza_type_id
        JOIN
    order_details ON order_details.pizza_id = pizzas.pizza_id
GROUP BY pizza_types.category
ORDER BY revenue DESC;

-- 12 - Analyze the cumulative revenue generated over time.
SELECT 
    date, 
    SUM(revenue) OVER (ORDER BY date) AS cum_revenue
FROM (
    SELECT 
        orders.date,
        SUM(order_details.quantity * pizzas.price) AS revenue
    FROM order_details 
    JOIN pizzas 
        ON order_details.pizza_id = pizzas.pizza_id
    JOIN orders 
        ON orders.order_id = order_details.order_id
    GROUP BY orders.date
) AS sales;

-- 13 - Determine the top 3 most ordered pizza types based on revenue for each pizza category.
SELECT *
FROM (
    WITH revenue_by_type AS (
        SELECT 
            pizzas.pizza_type_id,
            ROUND(SUM(order_details.quantity * pizzas.price), 2) AS revenue_by_pizza_types
        FROM order_details 
        JOIN pizzas 
            ON order_details.pizza_id = pizzas.pizza_id
        GROUP BY pizzas.pizza_type_id
    )
    SELECT 
        pizza_types.category, 
        pizza_types.pizza_type_id, 
        SUM(revenue_by_type.revenue_by_pizza_types) AS revenue_by_cat_and_pizza_type,
        RANK() OVER (
            PARTITION BY pizza_types.category 
            ORDER BY SUM(revenue_by_type.revenue_by_pizza_types) DESC
        ) AS rn
    FROM pizza_types 
    JOIN revenue_by_type 
        ON pizza_types.pizza_type_id = revenue_by_type.pizza_type_id
    GROUP BY pizza_types.category, pizza_types.pizza_type_id
) AS ranking
WHERE rn <= 3
ORDER BY category;