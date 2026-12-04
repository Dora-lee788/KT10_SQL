USE DatabaseKT;
GO

SELECT
    o.order_id,
    o.order_date,
    SUM(oi.quantity * p.price) AS total_amount
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
GROUP BY o.order_id, o.order_date
HAVING SUM(oi.quantity * p.price) > (
    SELECT AVG(order_total)
    FROM (
        SELECT SUM(oi2.quantity * p2.price) AS order_total
        FROM order_items oi2
        JOIN products p2 ON oi2.product_id = p2.product_id
        GROUP BY oi2.order_id
    ) AS order_totals
)
ORDER BY total_amount DESC;