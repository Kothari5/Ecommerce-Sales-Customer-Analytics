-- 1. Overall KPIs
SELECT COUNT(*) AS delivered_orders, ROUND(SUM(sales_amount),2) AS net_sales,
       ROUND(AVG(sales_amount),2) AS average_order_value
FROM orders WHERE order_status='Delivered';

-- 2. Monthly sales
SELECT DATE_TRUNC('month',order_date)::date AS sales_month,
       ROUND(SUM(sales_amount),2) AS net_sales
FROM orders WHERE order_status='Delivered'
GROUP BY 1 ORDER BY 1;

-- 3. Category performance
SELECT p.category, ROUND(SUM(o.sales_amount),2) AS net_sales
FROM orders o JOIN products p USING(product_id)
WHERE o.order_status='Delivered'
GROUP BY p.category ORDER BY net_sales DESC;

-- 4. Top products
SELECT p.product_name, SUM(o.quantity) AS units_sold,
       ROUND(SUM(o.sales_amount),2) AS net_sales
FROM orders o JOIN products p USING(product_id)
WHERE o.order_status='Delivered'
GROUP BY p.product_id,p.product_name ORDER BY net_sales DESC LIMIT 10;

-- 5. Sales by city
SELECT c.city,c.state,ROUND(SUM(o.sales_amount),2) AS net_sales
FROM orders o JOIN customers c USING(customer_id)
WHERE o.order_status='Delivered'
GROUP BY c.city,c.state ORDER BY net_sales DESC;

-- 6. Repeat customer percentage
WITH frequency AS (
 SELECT customer_id,COUNT(*) AS order_count FROM orders
 WHERE order_status='Delivered' GROUP BY customer_id
)
SELECT COUNT(*) AS active_customers,
 COUNT(*) FILTER(WHERE order_count>1) AS repeat_customers,
 ROUND(100.0*COUNT(*) FILTER(WHERE order_count>1)/COUNT(*),2) AS repeat_customer_pct
FROM frequency;

-- 7. Estimated profit by category (excludes overhead, shipping and taxes)
SELECT p.category,ROUND(SUM(o.sales_amount-p.unit_cost*o.quantity),2) AS estimated_profit
FROM orders o JOIN products p USING(product_id)
WHERE o.order_status='Delivered' GROUP BY p.category ORDER BY estimated_profit DESC;

-- 8. Delivery performance
SELECT ROUND(AVG(delivery_date-order_date),2) AS avg_delivery_days,
 ROUND(100.0*COUNT(*) FILTER(WHERE delivery_date-order_date<=5)/COUNT(*),2) AS within_5_days_pct
FROM orders WHERE order_status='Delivered';

-- 9. Payment method mix
SELECT payment_method,COUNT(*) AS order_count,ROUND(SUM(sales_amount),2) AS sales
FROM orders WHERE order_status='Delivered' GROUP BY payment_method ORDER BY sales DESC;

-- 10. Order status mix
SELECT order_status,COUNT(*) AS order_count,
 ROUND(100.0*COUNT(*)/(SELECT COUNT(*) FROM orders),2) AS pct_of_all_orders
FROM orders GROUP BY order_status ORDER BY order_count DESC;
