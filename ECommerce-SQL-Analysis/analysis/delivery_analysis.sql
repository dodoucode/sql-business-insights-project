-- delivery performance
SELECT 
    AVG(DATEDIFF(actual_delivery, expected_delivery)) AS Late_delivery_Days
FROM
    shipping_information;