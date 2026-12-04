USE DatabaseKT;
GO

SELECT
    c.customer_id,
    c.name,
    SUM(oi.quantity * p.price) AS total_amount
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
WHERE MONTH(o.order_date) = MONTH(GETDATE())
  AND YEAR(o.order_date) = YEAR(GETDATE())
GROUP BY c.customer_id, c.name
ORDER BY total_amount DESC;