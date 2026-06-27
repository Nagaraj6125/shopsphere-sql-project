

SELECT * FROM customers;


SELECT * FROM products;


SELECT * FROM orders;


SELECT * FROM order_items;



SELECT
    o.order_id,
    c.name,
    o.order_date
FROM orders o
JOIN customers c
ON o.customer_id = c.customer_id;



SELECT SUM(amount)
FROM payments;



SELECT
    c.name,
    SUM(p.amount) total_spent
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
JOIN payments p
ON o.order_id = p.order_id
GROUP BY c.name
ORDER BY total_spent DESC;


CREATE VIEW customer_summary AS
SELECT
    c.customer_id,
    c.name,
    COUNT(o.order_id) total_orders
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id;

SELECT * FROM customer_summary;

DELIMITER //

CREATE PROCEDURE GetAllCustomers()
BEGIN
    SELECT * FROM customers;
END //

DELIMITER ;

CALL GetAllCustomers();


