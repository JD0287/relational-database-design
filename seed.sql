USE shop;
START TRANSACTION;
DELETE FROM order_items; DELETE FROM orders; DELETE FROM products; DELETE FROM customers;
INSERT INTO customers VALUES (1,'Alex','alex@example.com'),(2,'Sam','sam@example.com'),(3,'Taylor','taylor@example.com');
INSERT INTO products VALUES (1,'Keyboard',40),(2,'Mouse',20),(3,'Monitor',150);
INSERT INTO orders VALUES (1,1,'2025-01-01'),(2,2,'2025-01-02'),(3,1,'2025-01-03');
INSERT INTO order_items VALUES (1,1,2,40),(1,2,1,20),(2,3,1,150),(3,2,2,20);
COMMIT;
