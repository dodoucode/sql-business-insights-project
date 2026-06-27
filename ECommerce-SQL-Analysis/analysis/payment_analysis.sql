-- ECommerceHub wants to figure out the top payment methods currently offered that customers most commonly use. 
-- Knowing the top 5 payment methods will help reduce the inefficiencies in payment methods by removing extra 
-- payment methods and enhancing the speed of the transactions on the remaining ones


SELECT 
    o.payment_method_id_fk,
    p.payment_method_name,
    COUNT(*) AS count
FROM
    orders o
        JOIN
    payment_methods p ON o.payment_method_id_fk = p.payment_method_id
GROUP BY payment_method_id_fk
ORDER BY count DESC
LIMIT 5;