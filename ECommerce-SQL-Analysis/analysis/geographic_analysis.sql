-- most popular products by country

WITH country_product_sales AS (
SELECT 
    s.country, p.product_name, SUM(o.quantity) AS total_quantity
FROM
    orders o
        JOIN
    shipping_information s ON 
    s.orders_id_fk = o.orders_id
        JOIN
    products p ON
    p.product_id = o.product_id_fk
GROUP BY s.country, p.product_name
) 
SELECT 
    cps.country, cps.product_name, cps.total_quantity
FROM
    country_product_sales cps
        RIGHT JOIN
    (SELECT 
        s.country, MAX(cps.total_quantity) AS max_quantity
    FROM
        country_product_sales cps
    JOIN shipping_information s
    ON s.country = cps.country
    GROUP BY s.country) AS max_qty 
    ON cps.country = max_qty.country
        AND cps.total_quantity = max_qty.max_quantity
ORDER BY cps.country;