create database Sales;
use Sales;
Select * From customers;
Select * from orders;
Select * from Products;
# 1. Display all orders
SELECT * FROM orders;
#2. Display selected columns
SELECT order_id, customer_id, total_revenue
FROM orders;
#3. Find delivered orders
SELECT *
FROM orders
WHERE order_status = 'Delivered';
#4. Find returned orders
SELECT *
FROM orders
WHERE order_status = 'Returned';
#5. Find orders with revenue greater than 100
SELECT *
FROM orders
WHERE `total_revenue_gbp` > 100;
# 6. Find orders between 50 and 200 revenue
SELECT *
FROM orders
WHERE `total_revenue_gdp` BETWEEN 50 AND 200;
# 7. Find orders with quantity greater than 2
SELECT *
FROM orders
WHERE quantity > 2;
# 8. Find orders with discount greater than 10
SELECT *
FROM orders
WHERE discount_pct > 10;
# 9. Sort revenue highest to lowest
SELECT *
FROM orders
ORDER BY total_revenue_gbp DESC;
# 10. Display top 10 orders
SELECT *
FROM orders
ORDER BY total_revenue_gbp DESC
LIMIT 10;
#11. Find orders paid by a particular payment method
SELECT *
FROM orders
WHERE `payment_method` = 'Credit/Debit';
# 12. Find customers from London
SELECT *
FROM customers
WHERE region = 'London';
# 13. Find electronics products
SELECT *
FROM products
WHERE category = 'Electronics';
#14. Find products with rating above 4.5
SELECT *
FROM products
WHERE avg_rating > 4.5;
# 15. Find products whose names start with A
SELECT *
FROM products
WHERE product_name LIKE 'A%';
# 16. Total revenue
SELECT SUM(total_revenue_gbp) AS total_revenue
FROM orders;
# 17. Total profit
SELECT SUM(net_profit_gbp) AS total_profit
FROM orders;
#18. Total cost
SELECT SUM(total_cost_gbp) AS total_cost
FROM orders;
# 19. Total order items
SELECT COUNT(*) AS total_items
FROM orders;
# 20. Unique orders
SELECT COUNT(DISTINCT order_id) AS total_orders
FROM orders;
#21. Unique customers who purchased
SELECT COUNT(DISTINCT customer_id) AS total_customers
FROM orders;
#22  Average order-item revenue
SELECT AVG(total_revenue_gbp) AS average_revenue
FROM orders;
#23. Maximum revenue
SELECT MAX(total_revenue_gbp) AS highest_revenue
FROM orders;
#24. Minimum revenue
SELECT MIN(total_revenue_gbp) AS lowest_revenue
FROM orders;
#25. Total quantity sold
SELECT SUM(quantity) AS total_quantity
FROM orders;
# 26. Average product rating
SELECT AVG(avg_rating) AS average_rating
FROM products;
# 27. Total number of products
SELECT COUNT(*) AS total_products
FROM products;
# 28. Revenue by order status
SELECT order_status,
       SUM(total_revenue_gbp) AS revenue
FROM orders
GROUP BY order_status;
# 29. Revenue by payment method
SELECT payment_method,
       SUM(total_revenue_gbp) AS revenue
FROM orders
GROUP BY payment_method;
# 30. Revenue by shipping mode
SELECT shipping_mode,
       SUM(total_revenue_gbp) AS revenue
FROM orders
GROUP BY shipping_mode;
# 31. Revenue by region
SELECT c.region,
       SUM(o.total_revenue_gbp) AS revenue
FROM orders o
JOIN customers c
ON o.customer_id = c.customer_id
GROUP BY c.region
ORDER BY revenue DESC;
# 32. Revenue by category
SELECT p.category,
       SUM(o.total_revenue_gbp) AS revenue
FROM orders o
JOIN products p
ON o.product_id = p.product_id
GROUP BY p.category
ORDER BY revenue DESC;
# 33. Profit by brand
SELECT p.brand,
       SUM(o.net_profit_gbp) AS profit
FROM orders o
JOIN products p
ON o.product_id = p.product_id
GROUP BY p.brand
ORDER BY profit DESC;
#34. Count orders by customer
SELECT customer_id,
       COUNT(DISTINCT order_id) AS total_orders
FROM orders
GROUP BY customer_id;
#35. Customers with more than 5 orders
SELECT customer_id,
       COUNT(DISTINCT order_id) AS total_orders
FROM orders
GROUP BY customer_id
HAVING COUNT(DISTINCT order_id) > 5;
# 36. Categories with revenue above 10000
SELECT p.category,
       SUM(o.total_revenue_gbp) AS revenue
FROM orders o
JOIN products p
ON o.product_id = p.product_id
GROUP BY p.category
HAVING SUM(o.total_revenue_gbp) > 10000;
# 37. Products sold more than 100 times
SELECT product_id,
       SUM(quantity) AS total_quantity
FROM orders
GROUP BY product_id
HAVING SUM(quantity) > 100;
# 38. Regions with average revenue above 100
SELECT c.region,
       AVG(o.total_revenue_gbp) AS avg_revenue
FROM orders o
JOIN customers c
ON o.customer_id = c.customer_id
GROUP BY c.region
HAVING AVG(o.total_revenue_gbp) > 100;
# 39. INNER JOIN orders and products
SELECT o.order_id,
       p.product_name,
       o.total_revenue_gbp
FROM orders o
INNER JOIN products p
ON o.product_id = p.product_id;
# 40. INNER JOIN orders and customers
SELECT o.order_id,
       c.customer_name,
       c.region,
       o.total_revenue_gbp
FROM orders o
INNER JOIN customers c
ON o.customer_id = c.customer_id;
# 41. Join all three tables
SELECT o.order_id,
       c.customer_name,
       c.region,
       p.product_name,
       p.category,
       o.total_revenue_gbp,
       o.net_profit_gbp
FROM orders o
JOIN customers c
ON o.customer_id = c.customer_id
JOIN products p
ON o.product_id = p.product_id;
# 42. Find customers who never ordered
SELECT c.customer_id,
       c.customer_name
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id
WHERE o.customer_id IS NULL;
#43. Find products never sold
SELECT p.product_id,
       p.product_name
FROM products p
LEFT JOIN orders o
ON p.product_id = o.product_id
WHERE o.product_id IS NULL;
# 44. Find customers who purchased electronics
SELECT DISTINCT
       c.customer_id,
       c.customer_name
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
JOIN products p
ON o.product_id = p.product_id
WHERE p.category = 'Electronics';
#45. Customer-wise product purchases
SELECT c.customer_name,
       p.product_name,
       SUM(o.quantity) AS quantity
FROM orders o
JOIN customers c
ON o.customer_id = c.customer_id
JOIN products p
ON o.product_id = p.product_id
GROUP BY c.customer_id, c.customer_name,
         p.product_id, p.product_name;
# 46. Find product and customer revenue
SELECT c.customer_name,
       p.product_name,
       SUM(o.total_revenue_gbp) AS revenue
FROM orders o
JOIN customers c
ON o.customer_id = c.customer_id
JOIN products p
ON o.product_id = p.product_id
GROUP BY c.customer_id, c.customer_name,
         p.product_id, p.product_name;
# 47. Categorize orders by revenue
SELECT order_id,
       total_revenue_gbp,
       CASE
         WHEN total_revenue_gbp >= 100 THEN 'High'
         WHEN total_revenue_gbp >= 50 THEN 'Medium'
         ELSE 'Low'
       END AS revenue_category
FROM orders;
#48. Categorize profit
SELECT order_id,
       net_profit_gbp,
       CASE
         WHEN net_profit_gbp > 50 THEN 'High Profit'
         WHEN net_profit_gbp > 0 THEN 'Low Profit'
         ELSE 'Loss'
       END AS profit_category
FROM orders;
#49. Prime vs non-Prime customers
SELECT customer_id,
       CASE
         WHEN is_prime_member = 'Yes'
         THEN 'Prime'
         ELSE 'Non-Prime'
       END AS customer_type
FROM customers;
#50. Categorize customer ratings
SELECT order_id,
       customer_rating,
       CASE
         WHEN customer_rating >= 4 THEN 'Good'
         WHEN customer_rating = 3 THEN 'Average'
         WHEN customer_rating < 3 THEN 'Poor'
         ELSE 'Not Rated'
       END AS rating_category
FROM orders;
# 51. Classify discounts
SELECT order_id,
       discount_pct,
       CASE
         WHEN discount_pct >= 20 THEN 'High Discount'
         WHEN discount_pct >= 10 THEN 'Medium Discount'
         ELSE 'Low Discount'
       END AS discount_category
FROM orders;
#52. Find orders placed in January 2026
SELECT *
FROM orders
WHERE order_date >= '2026-01-01'
AND order_date < '2026-02-01';
# 53. Extract year
SELECT YEAR(order_date) AS year,
       COUNT(*) AS items
FROM orders
GROUP BY YEAR(order_date);
# 54. Extract month
SELECT MONTH(order_date) AS month_number,
       MONTHNAME(order_date) AS month_name
FROM orders;
# 55. Monthly revenue
SELECT
    DATE_FORMAT(order_date, '%Y-%m') AS month,
    SUM(total_revenue_gbp) AS revenue
FROM orders
GROUP BY DATE_FORMAT(order_date, '%Y-%m')
ORDER BY month;
# 56. Daily revenue
SELECT order_date,
       SUM(total_revenue_gbp) AS daily_revenue
FROM orders
GROUP BY order_date
ORDER BY order_date;
#57. Revenue by weekday
SELECT DAYNAME(order_date) AS weekday,
       SUM(total_revenue_gbp) AS revenue
FROM orders
GROUP BY DAYNAME(order_date);
# 58. Find the first order date
SELECT MIN(order_date) AS first_order_date
FROM orders;
#59. Find the latest order date
SELECT MAX(order_date) AS latest_order_date
FROM orders;
# 60. Customer account age in days
SELECT customer_id,
       customer_name,
       DATEDIFF(
           CURRENT_DATE(),
           account_created_date
       ) AS account_age_days
FROM customers;
#61. Orders above average revenue
SELECT *
FROM orders
WHERE `total_revenue_gbp` >
      (SELECT AVG(`total_revenue_gbp`) FROM orders);
# 62. Products priced above average
SELECT *
FROM products
WHERE `list_price_gbp` >
      (SELECT AVG(`list_price_gbp`) FROM products);
#63. Customers whose revenue is above average customer revenue
SELECT customer_id, revenue
FROM (
    SELECT customer_id,
           SUM(total_revenue_gbp) AS revenue
    FROM orders
    GROUP BY customer_id
) AS customer_sales
WHERE revenue > (
    SELECT AVG(revenue)
    FROM (
        SELECT SUM(total_revenue_gbp) AS revenue
        FROM orders
        GROUP BY customer_id
    ) AS avg_sales
);
# 64. Products with revenue above average product revenue
SELECT product_id, revenue
FROM (
    SELECT product_id,
           SUM(total_revenue_gbp) AS revenue
    FROM orders
    GROUP BY product_id
) AS product_sales
WHERE revenue > (
    SELECT AVG(revenue)
    FROM (
        SELECT SUM(total_revenue_gbp) AS revenue
        FROM orders
        GROUP BY product_id
    ) AS avg_product_sales
);
# 65. Customers who purchased products in Electronics
SELECT *
FROM customers
WHERE customer_id IN (
    SELECT o.customer_id
    FROM orders o
    JOIN products p
    ON o.product_id = p.product_id
    WHERE p.category = 'Electronics'
);
#66. Find products that have never been ordered
SELECT *
FROM products p
WHERE NOT EXISTS (
    SELECT 1
    FROM orders o
    WHERE o.product_id = p.product_id
);
# 67. Total revenue using CTE
WITH sales AS (
    SELECT SUM(total_revenue_gbp) AS revenue
    FROM orders
)
SELECT * FROM sales;

# 68. Top 10 customers
WITH customer_sales AS (
    SELECT customer_id,
           SUM(total_revenue_gbp) AS revenue
    FROM orders
    GROUP BY customer_id
)
SELECT *
FROM customer_sales
ORDER BY revenue DESC
LIMIT 10;
# 69. Monthly profit
WITH monthly_profit AS (
    SELECT
        DATE_FORMAT(order_date, '%Y-%m') AS month,
        SUM(net_profit_gbp) AS profit
    FROM orders
    GROUP BY DATE_FORMAT(order_date, '%Y-%m')
)
SELECT *
FROM monthly_profit
ORDER BY month;
# 70. Find loss-making products
WITH product_profit AS (
    SELECT product_id,
           SUM(net_profit_gbp) AS profit
    FROM orders
    GROUP BY product_id
)
SELECT *
FROM product_profit
WHERE profit < 0;
# 71. Revenue by region
WITH regional_sales AS (
    SELECT c.region,
           SUM(o.total_revenue_gbp) AS revenue
    FROM orders o
    JOIN customers c
    ON o.customer_id = c.customer_id
    GROUP BY c.region
)
SELECT *
FROM regional_sales
ORDER BY revenue DESC;
#72. Rank products by revenue
SELECT product_id,
       revenue,
       RANK() OVER (
           ORDER BY revenue DESC
       ) AS product_rank
FROM (
    SELECT product_id,
           SUM(total_revenue_gbp) AS revenue
    FROM orders
    GROUP BY product_id
) AS t;
#73. Dense rank products by revenue
SELECT product_id,
       revenue,
       DENSE_RANK() OVER (
           ORDER BY revenue DESC
       ) AS product_rank
FROM (
    SELECT product_id,
           SUM(total_revenue_gbp) AS revenue
    FROM orders
    GROUP BY product_id
) AS t;
#74. Row number for each order
SELECT order_id,
       order_date,
       total_revenue_gbp,
       ROW_NUMBER() OVER (
           ORDER BY order_date
       ) AS row_num
FROM orders;
#75. Top 3 products in each category
WITH product_sales AS (
    SELECT p.category,
           p.product_name,
           SUM(o.total_revenue_gbp) AS revenue
    FROM orders o
    JOIN products p
    ON o.product_id = p.product_id
    GROUP BY p.category,
             p.product_id,
             p.product_name
),
ranked AS (
    SELECT *,
           DENSE_RANK() OVER (
               PARTITION BY category
               ORDER BY revenue DESC
           ) AS rnk
    FROM product_sales
)
SELECT *
FROM ranked
WHERE rnk <= 3;
#76. Top 3 customers in each region
WITH customer_sales AS (
    SELECT c.region,
           c.customer_name,
           c.customer_id,
           SUM(o.total_revenue_gbp) AS revenue
    FROM customers c
    JOIN orders o
    ON c.customer_id = o.customer_id
    GROUP BY c.region,
             c.customer_id,
             c.customer_name
),
ranked AS (
    SELECT *,
           DENSE_RANK() OVER (
               PARTITION BY region
               ORDER BY revenue DESC
           ) AS rnk
    FROM customer_sales
)
SELECT *
FROM ranked
WHERE rnk <= 3;
# 77. Previous month's revenue
WITH monthly_sales AS (
    SELECT
        DATE_FORMAT(order_date, '%Y-%m') AS month,
        SUM(total_revenue_gbp) AS revenue
    FROM orders
    GROUP BY DATE_FORMAT(order_date, '%Y-%m')
)
SELECT *,
       LAG(revenue) OVER (
           ORDER BY month
       ) AS previous_month_revenue
FROM monthly_sales;
#78. Next month's revenue
WITH monthly_sales AS (
    SELECT
        DATE_FORMAT(order_date, '%Y-%m') AS month,
        SUM(`total_revenue_gbp`) AS revenue
    FROM orders
    GROUP BY DATE_FORMAT(order_date, '%Y-%m')
)
SELECT *,
       LEAD(revenue) OVER (
           ORDER BY month
       ) AS next_month_revenue
FROM monthly_sales;
# 79. Month-over-month growth %
WITH monthly_sales AS (
    SELECT
        DATE_FORMAT(order_date, '%Y-%m') AS month,
        SUM(total_revenue_gbp) AS revenue
    FROM orders
    GROUP BY DATE_FORMAT(order_date, '%Y-%m')
),
comparison AS (
    SELECT *,
           LAG(revenue) OVER (
               ORDER BY month
           ) AS previous_revenue
    FROM monthly_sales
)
SELECT *,
       ROUND(
           (revenue - previous_revenue) * 100.0 /
           NULLIF(previous_revenue, 0), 2
       ) AS growth_percentage
FROM comparison;
# 80. Find each customer's previous purchase date
SELECT customer_id,
       order_id,
       order_date,
       LAG(order_date) OVER (
           PARTITION BY customer_id
           ORDER BY order_date, order_id
       ) AS previous_purchase_date
FROM (
    SELECT DISTINCT customer_id, order_id, order_date
    FROM orders
) AS customer_orders;