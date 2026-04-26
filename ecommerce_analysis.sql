-- ============================================
-- E-COMMERCE SALES & CUSTOMER ANALYTICS PROJECT
-- ============================================

-- Database: ecommerce_project

-- ============================================
-- 1. UNDERSTAND YOUR DATA
-- ============================================

SELECT COUNT(*) AS total_orders 
FROM olist_orders_dataset;

SELECT COUNT(DISTINCT customer_id) AS total_customers 
FROM olist_customers_dataset;


-- ============================================
-- 2. JOIN DATA (CORE ANALYSIS)
-- ============================================

SELECT 
    o.order_id,
    c.customer_city,
    oi.price
FROM olist_orders_dataset o
JOIN olist_customers_dataset c 
    ON o.customer_id = c.customer_id
JOIN olist_order_items_dataset oi 
    ON o.order_id = oi.order_id
LIMIT 10;


-- ============================================
-- 3. TOTAL REVENUE
-- ============================================

SELECT 
    ROUND(SUM(price), 2) AS total_revenue
FROM olist_order_items_dataset;


-- ============================================
-- 4. MONTHLY REVENUE TREND
-- ============================================

SELECT 
    DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m') AS month,
    ROUND(SUM(oi.price), 2) AS revenue
FROM olist_orders_dataset o
JOIN olist_order_items_dataset oi 
    ON o.order_id = oi.order_id
GROUP BY month
ORDER BY month;


-- ============================================
-- 5. TOP 5 CUSTOMERS
-- ============================================

SELECT 
    o.customer_id,
    ROUND(SUM(oi.price), 2) AS total_spent
FROM olist_orders_dataset o
JOIN olist_order_items_dataset oi 
    ON o.order_id = oi.order_id
GROUP BY o.customer_id
ORDER BY total_spent DESC
LIMIT 5;


-- ============================================
-- 6. REPEAT CUSTOMERS (CORRECT LOGIC)
-- ============================================

SELECT COUNT(*) AS repeat_customers
FROM (
    SELECT c.customer_unique_id
    FROM olist_orders_dataset o
    JOIN olist_customers_dataset c 
        ON o.customer_id = c.customer_id
    GROUP BY c.customer_unique_id
    HAVING COUNT(o.order_id) > 1
) t;


-- ============================================
-- 7. TOP PRODUCT CATEGORIES
-- ============================================

SELECT 
    p.product_category_name,
    ROUND(SUM(oi.price), 2) AS revenue
FROM olist_order_items_dataset oi
JOIN olist_products_dataset p 
    ON oi.product_id = p.product_id
GROUP BY p.product_category_name
ORDER BY revenue DESC
LIMIT 5;


-- ============================================
-- 8. ORDERS BY STATUS
-- ============================================

SELECT 
    order_status,
    COUNT(*) AS total_orders
FROM olist_orders_dataset
GROUP BY order_status;


-- ============================================
-- 9. AVERAGE ORDER VALUE
-- ============================================

SELECT 
    ROUND(AVG(price), 2) AS avg_order_value
FROM olist_order_items_dataset;