USE DatabaseKT;
GO

SELECT
    c.customer_id,
    c.name,
    c.email
FROM customers c
WHERE NOT EXISTS (
    SELECT 1
    FROM orders o
    WHERE o.customer_id = c.customer_id
      AND o.order_date >= DATEFROMPARTS(YEAR(GETDATE()) - 1, 1, 1)
      AND o.order_date < DATEFROMPARTS(YEAR(GETDATE()), 1, 1)
)
ORDER BY c.name ASC;