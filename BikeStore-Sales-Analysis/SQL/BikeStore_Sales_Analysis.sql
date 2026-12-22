-- =========================================
-- BIKE STORE SALES ANALYSIS
-- =========================================

-- 1. Annual Sales Analysis
SELECT
    YEAR(o.order_date) AS Sales_Year,
    COUNT(DISTINCT o.order_id) AS Total_Orders,
    SUM(oi.quantity) AS Total_Units_Sold,
    ROUND(
        SUM(oi.quantity * oi.list_price * (1 - oi.discount)), 2
    ) AS Total_Sales
FROM orders AS o
INNER JOIN order_items AS oi
    ON o.order_id = oi.order_id
GROUP BY YEAR(o.order_date)
ORDER BY Sales_Year;


-- 2. Product Category Analysis
SELECT
    c.category_name AS Product_Category,
    SUM(oi.quantity) AS Units_Sold,
    ROUND(
        SUM(oi.quantity * oi.list_price * (1 - oi.discount)), 2
    ) AS Total_Sales
FROM order_items AS oi
INNER JOIN products AS p
    ON oi.product_id = p.product_id
INNER JOIN categories AS c
    ON p.category_id = c.category_id
GROUP BY c.category_name
ORDER BY Total_Sales DESC;


-- 3. Store Performance Analysis
SELECT
    s.store_name AS Store_Name,
    COUNT(DISTINCT o.order_id) AS Total_Orders,
    SUM(oi.quantity) AS Units_Sold,
    ROUND(
        SUM(oi.quantity * oi.list_price * (1 - oi.discount)), 2
    ) AS Total_Sales
FROM orders AS o
INNER JOIN order_items AS oi
    ON o.order_id = oi.order_id
INNER JOIN stores AS s
    ON o.store_id = s.store_id
GROUP BY s.store_name
ORDER BY Total_Sales DESC;

-- 4. Brand Performance Analysis
SELECT
    b.brand_name AS Brand,
    SUM(oi.quantity) AS Units_Sold,
    COUNT(DISTINCT o.order_id) AS Total_Orders,
    ROUND(
        SUM(oi.quantity * oi.list_price * (1 - oi.discount)), 2
    ) AS Total_Sales
FROM order_items AS oi
INNER JOIN products AS p
    ON oi.product_id = p.product_id
INNER JOIN brands AS b
    ON p.brand_id = b.brand_id
INNER JOIN orders AS o
    ON oi.order_id = o.order_id
GROUP BY b.brand_name
ORDER BY Total_Sales DESC;


-- 5. Top 10 Products Analysis
SELECT TOP 10
    p.product_name,
    b.brand_name,
    SUM(oi.quantity) AS Units_Sold,
    ROUND(
        SUM(oi.quantity * oi.list_price * (1 - oi.discount)), 2
    ) AS Total_Sales
FROM order_items AS oi
INNER JOIN products AS p
    ON oi.product_id = p.product_id
INNER JOIN brands AS b
    ON p.brand_id = b.brand_id
GROUP BY p.product_name, b.brand_name
ORDER BY Total_Sales DESC;


-- 6. Top 10 Customers Analysis
SELECT TOP 10
    c.first_name + ' ' + c.last_name AS Customer_Name,
    COUNT(DISTINCT o.order_id) AS Total_Orders,
    SUM(oi.quantity) AS Units_Purchased,
    ROUND(
        SUM(oi.quantity * oi.list_price * (1 - oi.discount)), 2
    ) AS Total_Sales
FROM customers AS c
INNER JOIN orders AS o
    ON c.customer_id = o.customer_id
INNER JOIN order_items AS oi
    ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY Total_Sales DESC;


-- 7. Staff Performance Analysis
SELECT
    s.first_name + ' ' + s.last_name AS Staff_Name,
    COUNT(DISTINCT o.order_id) AS Total_Orders,
    SUM(oi.quantity) AS Units_Sold,
    ROUND(
        SUM(oi.quantity * oi.list_price * (1 - oi.discount)), 2
    ) AS Total_Sales
FROM staffs AS s
INNER JOIN orders AS o
    ON s.staff_id = o.staff_id
INNER JOIN order_items AS oi
    ON o.order_id = oi.order_id
GROUP BY s.staff_id, s.first_name, s.last_name
ORDER BY Total_Sales DESC;

-- 8. Order Status Analysis
SELECT
    order_status,
    COUNT(*) AS Total_Orders
FROM orders
GROUP BY order_status
ORDER BY order_status;


-- 9. Monthly Sales Analysis
SELECT
    YEAR(o.order_date) AS Sales_Year,
    MONTH(o.order_date) AS Sales_Month,
    DATENAME(MONTH, o.order_date) AS Month_Name,
    COUNT(DISTINCT o.order_id) AS Total_Orders,
    ROUND(
        SUM(oi.quantity * oi.list_price * (1 - oi.discount)), 2
    ) AS Total_Sales
FROM orders AS o
INNER JOIN order_items AS oi
    ON o.order_id = oi.order_id
GROUP BY
    YEAR(o.order_date),
    MONTH(o.order_date),
    DATENAME(MONTH, o.order_date)
ORDER BY
    Sales_Year,
    Sales_Month;