-- =========================================
-- PRODUCT ANALYSIS
-- =========================================
-- This file contains queries related to:
-- - Product categories (e.g., Clothing)
-- - Product reviews and ratings
-- - Customer feedback aggregation
-- - Percentage of products with reviews
--
-- Purpose:
-- To understand product performance, customer satisfaction,
-- and how well products are being reviewed.
-- =========================================

SELECT * FROM product_categories;

SELECT 
    p.product_id,
    p.product_name,
    p.description,
    p.product_price,
    p.discounted_price
FROM
    products AS p
        JOIN
    product_categories AS c ON p.category_id_fk = c.category_id
WHERE
    c.category_name = 'Clothing';


-- customer feedback / reviews
select * from product_reviews;

SELECT 
    pr.product_id_fk,
    p.product_name,
    AVG(rating) AS Average_rating,
    GROUP_CONCAT(review SEPARATOR '|| ') AS reviews
FROM
    product_reviews pr
        JOIN
    products p ON pr.product_id_fk = p.product_id
GROUP BY product_id_fk
HAVING AVG(rating) > 4
ORDER BY Average_Rating DESC;


-- percentage of products with reviews
SELECT 
    ROUND((SELECT 
                    COUNT(DISTINCT product_id_fk)
                FROM
                    product_reviews) / COUNT(*) * 100,
            2) AS percentage_prods_with_reviews
FROM
    products;