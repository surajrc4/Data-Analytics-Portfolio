-- =====================================================================
-- Olist E-Commerce Store Analysis
-- =====================================================================

USE olist;

-- =====================================================================
-- KPI CARDS
-- =====================================================================

-- KPI 1: Total Sales (13.6M)
SELECT ROUND(SUM(price), 2) AS total_sales
FROM items;

-- KPI 2: Total Customers (96K)
SELECT COUNT(DISTINCT customer_unique_id) AS total_customers
FROM customers;

-- KPI 3: Total Sellers (3095)
SELECT COUNT(DISTINCT seller_id) AS total_sellers
FROM sellers;

-- KPI 4: Avg Rating (4.1)
SELECT ROUND(AVG(review_score), 1) AS avg_rating
FROM reviews;

-- KPI 5 : Total Orders (99K)
SELECT COUNT(DISTINCT order_id) AS total_orders
FROM orders;
 
-- KPI 6 : Avg Order Value (Total Sales / Total Orders)
SELECT ROUND(SUM(price) / COUNT(DISTINCT order_id), 2) AS avg_order_value
FROM items;

-- =====================================================================
-- CHARTS
-- =====================================================================

#Chart 1: Product Category wise Avg. Delivery Days
SELECT
    t.product_category_name_english AS category,
    ROUND(AVG(DATEDIFF(o.order_delivered_customer_date,
                       o.order_purchase_timestamp)), 0) AS avg_delivery_days
FROM orders o
JOIN items i                 ON i.order_id = o.order_id
JOIN products p              ON p.product_id = i.product_id
JOIN product_category_name t ON t.product_category_name = p.product_category_name
WHERE o.order_delivered_customer_date IS NOT NULL
  AND t.product_category_name_english IN ('audio', 'electronics', 'pet_shop')
GROUP BY t.product_category_name_english
ORDER BY avg_delivery_days DESC;


#Chart 2: Review Score vs Shipping Days
SELECT
    r.review_score,
    ROUND(AVG(DATEDIFF(o.order_delivered_customer_date,
                       o.order_purchase_timestamp)), 0) AS avg_shipping_days
FROM orders o
JOIN reviews r ON r.order_id = o.order_id
WHERE o.order_delivered_customer_date IS NOT NULL
GROUP BY r.review_score
ORDER BY r.review_score;


#Chart 3: Weekend vs Weekday Payment - Weekday 10.50M (77%), Weekend 3.09M (23%)
SELECT
    CASE WHEN DAYOFWEEK(o.order_purchase_timestamp) IN (1, 7)
         THEN 'Weekend' ELSE 'Weekday' END AS day_type,
    ROUND(SUM(i.price), 2) AS total_amount,
    ROUND(100 * SUM(i.price) / SUM(SUM(i.price)) OVER (), 0) AS pct
FROM orders o
JOIN items i ON i.order_id = o.order_id
GROUP BY day_type;

#Chart 4: Payment Value with Review Score 5 (order count by payment type)
SELECT
    p.payment_type,
    COUNT(DISTINCT p.order_id) AS orders_count
FROM payments p
JOIN reviews r ON r.order_id = p.order_id
WHERE r.review_score = 5
  AND p.payment_type IN ('credit_card', 'boleto', 'voucher')
GROUP BY p.payment_type
ORDER BY orders_count DESC;


#Chart 5: Avg Price & Payment of Sao Paulo City
SELECT
    'sao paulo' AS city,
    (SELECT ROUND(AVG(i.price), 0)
       FROM items i
       JOIN orders o    ON o.order_id = i.order_id
       JOIN customers c ON c.customer_id = o.customer_id
      WHERE c.customer_city = 'sao paulo') AS avg_price,
    (SELECT ROUND(AVG(p.payment_value), 0)
       FROM payments p
       JOIN orders o    ON o.order_id = p.order_id
       JOIN customers c ON c.customer_id = o.customer_id
      WHERE c.customer_city = 'sao paulo') AS avg_payment;
