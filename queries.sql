USE shop;
SELECT c.customer_id,c.name,COALESCE(SUM(i.quantity*i.unit_price),0) AS revenue FROM customers c LEFT JOIN orders o USING(customer_id) LEFT JOIN order_items i USING(order_id) GROUP BY c.customer_id,c.name ORDER BY revenue DESC;
SELECT COUNT(*) AS line_items,SUM(quantity*unit_price) AS revenue FROM order_items;
EXPLAIN SELECT order_id FROM orders WHERE customer_id=1 AND order_date >= '2025-01-01';
