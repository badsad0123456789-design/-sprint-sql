SELECT
    rating
    ROUND(AVG(price),2) AS avg_price,
    SUM(quantity) AS total_quantity
FROM products
ORDER BY rating DESC;
