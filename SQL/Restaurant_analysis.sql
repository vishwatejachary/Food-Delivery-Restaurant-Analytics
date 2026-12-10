/* What is the overall business performance? */
SELECT COUNT(*) AS total_orders,
COUNT(DISTINCT customer_id) AS unique_customers,
COUNT(DISTINCT restaurant_id) AS active_restaurants,
SUM(CASE WHEN order_status = 'Delivered' THEN 1 ELSE 0 END) AS delivered_orders,
SUM(CASE WHEN order_status = 'Cancelled' THEN 1 ELSE 0 END) AS cancelled_orders,
SUM(CASE WHEN order_status = 'Rejected' THEN 1 ELSE 0 END) AS rejected_orders,
ROUND(SUM(total_amount_inr), 2) AS total_order_value,
ROUND(AVG(total_amount_inr), 2) AS average_order_value
FROM orders_cleaned_csv;

/* What percentage of orders are delivered, cancelled, delayed, or rejected? */
SELECT order_status, COUNT(*) AS total_orders,
ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM orders_cleaned_csv),2) AS percentage
FROM orders_cleaned_csv
GROUP BY order_status
ORDER BY total_orders DESC;

/* Which restaurants contribute the highest order value? */
SELECT 
	r.restaurant_id,
    r.restaurant_name,
    r.cuisine,
    COUNT(o.order_id) AS total_orders,
    ROUND(SUM(o.total_amount_inr), 2) AS total_order_value,
    ROUND(AVG(o.total_amount_inr), 2) AS average_order_value
FROM restaurants_cleaned_csv r
JOIN orders_cleaned_csv o
    ON r.restaurant_id = o.restaurant_id
GROUP BY
    r.restaurant_id,
    r.restaurant_name,
    r.cuisine
ORDER BY total_order_value DESC
LIMIT 10;  

/* Which restaurants have strong order completion and delivery performance? */
SELECT
    r.restaurant_name,
    COUNT(o.order_id) AS total_orders,
    SUM(CASE WHEN o.order_status = 'Delivered' THEN 1 ELSE 0 END) AS delivered_orders,
    SUM(CASE WHEN o.order_status = 'Cancelled' THEN 1 ELSE 0 END) AS cancelled_orders,
    ROUND(100.0 * SUM(CASE WHEN o.order_status = 'Delivered' THEN 1 ELSE 0 END)/ NULLIF(COUNT(o.order_id), 0),2) AS delivery_success_rate,
    ROUND(AVG(o.actual_delivery_min), 2) AS avg_actual_delivery_min
FROM restaurants_cleaned_csv r
JOIN orders_cleaned_csv o
    ON r.restaurant_id = o.restaurant_id
GROUP BY r.restaurant_id, r.restaurant_name
ORDER BY delivery_success_rate DESC; 

/* Which cuisines attract the most demand and generate the highest order value? */
SELECT
    r.cuisine,
    COUNT(o.order_id) AS total_orders,
    COUNT(DISTINCT r.restaurant_id) AS restaurant_count,
    ROUND(SUM(o.total_amount_inr), 2) AS total_order_value,
    ROUND(AVG(o.total_amount_inr), 2) AS average_order_value
FROM restaurants_cleaned_csv r
JOIN orders_cleaned_csv o
    ON r.restaurant_id = o.restaurant_id
GROUP BY r.cuisine
ORDER BY total_order_value DESC; 

/* Who are the highest-value customers based on delivered orders? */
SELECT
    c.customer_id,
    c.customer_name,
    c.customer_segment,
    COUNT(o.order_id) AS total_orders,
    ROUND(SUM(o.total_amount_inr), 2) AS total_spent,
    ROUND(AVG(o.total_amount_inr), 2) AS average_order_value
FROM customers_cleaned_csv c
JOIN orders_cleaned_csv o
    ON c.customer_id = o.customer_id
WHERE o.order_status = 'Delivered'
GROUP BY
    c.customer_id,
    c.customer_name,
    c.customer_segment
ORDER BY total_spent DESC
LIMIT 10;  

/* Which customer segments contribute the most to the business? */
SELECT
    c.customer_segment,
    COUNT(DISTINCT c.customer_id) AS total_customers,
    COUNT(o.order_id) AS total_orders,
    ROUND(SUM(o.total_amount_inr), 2) AS total_order_value,
    ROUND(AVG(o.total_amount_inr), 2) AS average_order_value
FROM customers_cleaned_csv c
LEFT JOIN orders_cleaned_csv o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_segment
ORDER BY total_order_value DESC;  

/* How many customers return to place additional orders? */
WITH customer_orders AS (
    SELECT
        customer_id,
        COUNT(*) AS order_count
    FROM orders_cleaned_csv
    WHERE order_status = 'Delivered'
    GROUP BY customer_id
)
SELECT
    CASE
        WHEN order_count = 1 THEN 'One-time Customer'
        WHEN order_count BETWEEN 2 AND 5 THEN 'Repeat Customer'
        ELSE 'Loyal Customer'
    END AS customer_type,
    COUNT(*) AS total_customers
FROM customer_orders
GROUP BY customer_type
ORDER BY total_customers DESC;  

/* How many transactions are successful, refunded, failed, or pending? */
SELECT
    payment_status,
    COUNT(*) AS total_transactions,
    ROUND(SUM(payment_amount_inr), 2) AS total_payment_amount,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM payments_cleaned_csv),2) AS transaction_percentage
FROM payments_cleaned_csv
GROUP BY payment_status
ORDER BY total_transactions DESC; 

/* Which payment methods do customers use most for successful transactions? */
SELECT
    payment_method,
    COUNT(*) AS total_transactions,
    ROUND(SUM(payment_amount_inr), 2) AS total_payment_amount,
    ROUND(AVG(payment_amount_inr), 2) AS average_payment_amount
FROM payments_cleaned_csv
WHERE payment_status = 'Successful'
GROUP BY payment_method
ORDER BY total_transactions DESC; 

/* How much payment value is associated with each transaction status? */
SELECT
    ROUND(SUM(CASE WHEN payment_status = 'Successful' THEN payment_amount_inr ELSE 0 END), 2) AS successful_payment_amount,
    ROUND(SUM(CASE WHEN payment_status = 'Refunded' THEN payment_amount_inr ELSE 0 END), 2) AS refunded_payment_amount,
    ROUND(SUM(CASE WHEN payment_status = 'Failed' THEN payment_amount_inr ELSE 0 END), 2) AS failed_payment_amount,
    ROUND(SUM(CASE WHEN payment_status = 'Pending' THEN payment_amount_inr ELSE 0 END), 2) AS pending_payment_amount
FROM payments_cleaned_csv;  

/* Are deliveries meeting their estimated delivery times?  */
SELECT
    COUNT(*) AS total_delivered_orders,
    SUM(CASE WHEN actual_delivery_min < estimated_delivery_min THEN 1 ELSE 0 END) AS early_deliveries,
    SUM(CASE WHEN actual_delivery_min = estimated_delivery_min THEN 1 ELSE 0 END) AS on_time_deliveries,
    SUM(CASE WHEN actual_delivery_min > estimated_delivery_min THEN 1 ELSE 0 END) AS late_deliveries,
    ROUND(AVG(actual_delivery_min), 2) AS avg_actual_delivery_min,
    ROUND(AVG(estimated_delivery_min), 2) AS avg_estimated_delivery_min
FROM orders_cleaned_csv
WHERE order_status = 'Delivered'; 

/* Which delivery partners handle the most orders, and how efficiently do they deliver?  */
SELECT
    dp.delivery_partner_id,
    dp.partner_name,
    dp.vehicle_type,
    dp.partner_rating,
    COUNT(o.order_id) AS total_orders,
    ROUND(AVG(o.actual_delivery_min), 2) AS avg_delivery_time,
    ROUND(AVG(o.distance_km), 2) AS avg_distance_km
FROM delivary_partners_cleaned_csv dp
JOIN orders_cleaned_csv o
    ON dp.delivery_partner_id = o.delivery_partner_id
WHERE o.order_status = 'Delivered'
GROUP BY
    dp.delivery_partner_id,
    dp.partner_name,
    dp.vehicle_type,
    dp.partner_rating
ORDER BY total_orders DESC
limit 10;  

/* Which Hyderabad areas generate the most demand?  */
SELECT
    customer_area,
    COUNT(*) AS total_orders,
    SUM(CASE WHEN order_status = 'Delivered' THEN 1 ELSE 0 END) AS delivered_orders,
    SUM(CASE WHEN order_status = 'Cancelled' THEN 1 ELSE 0 END) AS cancelled_orders,
    ROUND(SUM(total_amount_inr), 2) AS total_order_value
FROM orders_cleaned_csv
GROUP BY customer_area
ORDER BY total_orders DESC
LIMIT 15;  

/* Which menu items are most popular? */
SELECT
    mi.menu_item_id,
    mi.item_name,
    mi.category,
    COUNT(DISTINCT oi.order_id) AS orders_containing_item,
    SUM(oi.quantity) AS total_quantity_sold,
    ROUND(SUM(oi.item_total_inr), 2) AS total_sales_value
FROM menu_items_csv mi
JOIN order_items_cleaned_csv oi
    ON mi.menu_item_id = oi.menu_item_id
GROUP BY
    mi.menu_item_id,
    mi.item_name,
    mi.category
ORDER BY total_quantity_sold DESC
LIMIT 10;  

/* Which food categories contribute the most sales value? */
SELECT
    mi.category,
    COUNT(DISTINCT oi.order_id) AS total_orders,
    SUM(oi.quantity) AS total_quantity_sold,
    ROUND(SUM(oi.item_total_inr), 2) AS category_sales
FROM menu_items_csv mi
JOIN order_items_cleaned_csv oi
    ON mi.menu_item_id = oi.menu_item_id
GROUP BY mi.category
ORDER BY category_sales DESC;  

/* Which menu items generate the most sales at individual restaurants?  */
SELECT
    r.restaurant_name, mi.item_name,
    SUM(oi.quantity) AS total_quantity_sold,
    ROUND(SUM(oi.quantity *CAST(REPLACE(REPLACE(TRIM(oi.unit_price_inr), '?', ''), ',', '')AS DECIMAL(10,2))), 2) AS item_sales
FROM restaurants_cleaned_csv r
JOIN menu_items_csv mi
    ON r.restaurant_id = mi.restaurant_id
JOIN order_items_cleaned_csv oi
    ON mi.menu_item_id = oi.menu_item_id
GROUP BY
    r.restaurant_id,
    r.restaurant_name,
    mi.menu_item_id,
    mi.item_name
ORDER BY item_sales DESC
LIMIT 10; 

/* How satisfied are customers overall? */ 
SELECT
    ROUND(AVG(rating), 2) AS average_rating,
    COUNT(*) AS total_reviews,
    SUM(CASE WHEN sentiment = 'Positive' THEN 1 ELSE 0 END) AS positive_reviews,
    SUM(CASE WHEN sentiment = 'Neutral' THEN 1 ELSE 0 END) AS neutral_reviews,
    SUM(CASE WHEN sentiment = 'Negative' THEN 1 ELSE 0 END) AS negative_reviews
FROM reviews_cleaned_csv;  

/* Which restaurants receive the best and worst customer feedback?  */
SELECT
    r.restaurant_id,
    r.restaurant_name,
    COUNT(rv.review_id) AS total_reviews,
    ROUND(AVG(rv.rating), 2) AS average_rating,
    SUM(CASE WHEN sentiment = 'Positive' THEN 1 ELSE 0 END) AS positive_reviews,
    SUM(CASE WHEN sentiment = 'Negative' THEN 1 ELSE 0 END) AS negative_reviews
FROM reviews_cleaned_csv rv
JOIN orders_cleaned_csv o
    ON rv.order_id = o.order_id
JOIN restaurants_cleaned_csv r
    ON o.restaurant_id = r.restaurant_id
GROUP BY r.restaurant_id, r.restaurant_name
HAVING COUNT(rv.review_id) >= 5
ORDER BY average_rating DESC; 

/* What proportion of customers give low, average, and high ratings?  */
SELECT
    rating,
    COUNT(*) AS review_count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM reviews_cleaned_csv),2) AS review_percentage
FROM reviews_cleaned_csv
GROUP BY rating
ORDER BY rating DESC; 

/* Who are the top customers ranked by delivered-order spending?  */
WITH customer_spending AS (
    SELECT
        c.customer_id,
        c.customer_name,
        COUNT(o.order_id) AS total_orders,
        SUM(o.total_amount_inr) AS total_spending
    FROM customers_cleaned_csv c
    JOIN orders_cleaned_csv o
        ON c.customer_id = o.customer_id
    WHERE o.order_status = 'Delivered'
    GROUP BY c.customer_id, c.customer_name
)
SELECT
    customer_id,
    customer_name,
    total_orders,
    ROUND(total_spending, 2) AS total_spending,
    DENSE_RANK() OVER (
        ORDER BY total_spending DESC
    ) AS spending_rank
FROM customer_spending
ORDER BY spending_rank
LIMIT 10;  

/* Is the number of orders increasing or decreasing each month? */
WITH monthly_orders AS (
    SELECT
        DATE_FORMAT(STR_TO_DATE(order_datetime, '%d-%m-%Y %H:%i'),'%Y-%m') AS order_month,
        COUNT(*) AS total_orders
    FROM orders_cleaned_csv
    WHERE STR_TO_DATE(order_datetime, '%d-%m-%Y %H:%i') IS NOT NULL
    GROUP BY order_month
),
growth AS (
    SELECT
        order_month,
        total_orders,
        LAG(total_orders) OVER (ORDER BY order_month) AS previous_month_orders
    FROM monthly_orders
)
SELECT
    order_month,
    total_orders,
    previous_month_orders,
    ROUND((total_orders - previous_month_orders) * 100.0/ NULLIF(previous_month_orders, 0),2) AS month_over_month_growth_percentage
FROM growth
ORDER BY order_month; 


/* At what times does the platform receive the most orders? */
SELECT
    HOUR(
        STR_TO_DATE(order_datetime, '%d-%m-%Y %H:%i')
    ) AS order_hour,
    COUNT(*) AS total_orders,
    ROUND(AVG(total_amount_inr), 2) AS average_order_value
FROM orders_cleaned_csv
WHERE STR_TO_DATE(order_datetime, '%d-%m-%Y %H:%i') IS NOT NULL
GROUP BY order_hour
ORDER BY total_orders DESC;
