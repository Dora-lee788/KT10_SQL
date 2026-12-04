USE DatabaseKT;
GO

SELECT
    p.product_id,
    p.name,
    p.price,
    c.name AS category
FROM products p
JOIN categories c ON p.category_id = c.category_id
WHERE p.price > (
    SELECT AVG(p2.price)
    FROM products p2
    WHERE p2.category_id = p.category_id
)
ORDER BY p.price ASC;