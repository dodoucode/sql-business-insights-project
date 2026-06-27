-- =========================================
-- CUSTOMER ANALYSIS
-- =========================================
-- This file contains queries related to:
-- - Total number of customers
-- - Top spending customers
-- - Customer purchase behavior
-- - Identifying inactive customers (churn analysis)
--
-- Purpose:
-- To analyze customer engagement, spending patterns,
-- and detect customers who may need re-engagement.
-- =========================================

-- total customers
SELECT 
    COUNT(*) AS Num_Unique_Customers
FROM
    customers;


-- identifying top customers
 select * from orders;
select * from customers;

SELECT 
    customer_id_fk,
    CONCAT(c.first_name, ' ', c.last_name) AS CustomerName,
    SUM(total_cost) AS total_spent
FROM
    orders o
        JOIN
    customers c ON o.customer_id_fk = c.customer_id
GROUP BY customer_id_fk
HAVING total_spent >= 5000
ORDER BY total_spent DESC;


-- customers inactive for 1 year
SELECT 
    customer_id, concat(first_name,' ', last_name) as CustomerName
FROM
    customers
WHERE
    customer_id NOT IN (SELECT DISTINCT
            customer_id_fk
        FROM
            orders
        WHERE
            order_date > DATE_SUB(CURRENT_DATE, INTERVAL 1 YEAR));