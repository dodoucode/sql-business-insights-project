select * from products;
select * from orders;

-- total sold for selected products
SELECT 
    p.product_id, p.product_name, SUM(o.quantity) AS total_sold
FROM
    products p
        JOIN
    orders o ON p.product_id = o.product_id_fk
    WHERE p.product_id in ( 2,4,8,10,11,13,14,16,18,20,21,25,28,32,33,35,36,38,40,59,69,15)
GROUP BY p.product_id , p.product_name
ORDER BY total_sold DESC;


-- combining rating + sales
select p.product_id, p.product_name, o.total_sold, r.average_rating
from products p
join ( 
        select o.product_id_fk, sum(o.quantity) as total_sold
        from orders o 
        where o.product_id_fk in (
                                    select product_id 
                                    from products
                                    where product_id in ( 2,4,8,10,11,13,14,16,18,20,21,25,28,32,33,35,36,38,40,59,69,15)
                                    )
                                    group by o.product_id_fk )  as o on p.product_id = o.product_id_fk
        join (
    select product_id_fk, avg(rating) as average_rating
    from product_reviews
    group by product_id_fk)
    as r on product_id = r.product_id_fk
    order by o.total_sold desc;


-- discounted products performance
select p.product_id, p.product_name,
sum(o.quantity) as total_sold
from products p
join orders o 
on p.product_id = o.product_id_fk
where p.is_on_discount = TRUE
group by p.product_id, p.product_name
order by total_sold desc;


-- discounted revenue
SELECT 
    p.product_id,
    p.product_name,
    p.discounted_price,
    SUM(o.quantity) AS total_sold,
    SUM(o.quantity * p.discounted_price) total_revenue
FROM
    products p
        JOIN
    orders o ON p.product_id = o.product_id_fk
WHERE
    p.is_on_discount = TRUE
GROUP BY p.product_id , p.product_name , p.discounted_price
ORDER BY total_sold DESC , total_revenue DESC;


-- non-discounted products
SELECT 
    p.product_id,
    p.product_name,
    p.product_price,
    SUM(o.quantity) AS total_sold,
    SUM(o.quantity * p.product_price) AS total_revenue
FROM
    products p 
        JOIN
    orders o ON p.product_id = o.product_id_fk
WHERE
    p.is_on_discount = FALSE
GROUP BY p.product_id , p.product_name , p.product_price
ORDER BY total_sold DESC , total_revenue DESC;


-- top selling clothing products
select * from products;
select * from product_categories;

SELECT 
    p.product_id,
    p.product_name,
    p.description,
    p.product_price,
    p.discounted_price,
    SUM(o.quantity) AS sales
FROM
    products p
        JOIN
    product_categories c ON p.category_id_fk = c.category_id
        JOIN
    orders o ON p.product_id = o.product_id_fk
WHERE
    c.category_name = 'Clothing'
GROUP BY p.product_id , p.product_name , p.description , p.product_price , p.discounted_price
ORDER BY sales DESC;


-- Top 10 products
SELECT 
    p.product_name,
    p.product_id,
    c.category_id,
    c.category_name,
    SUM(o.total_cost) AS total_revenue,
    SUM(o.quantity) AS total_sales
FROM
    products p
        JOIN
    product_categories c
    ON p.category_id_fk = c.category_id
        JOIN
    orders o
    ON p.product_id = o.product_id_fk
GROUP BY p.product_name, p.product_id
ORDER BY total_revenue DESC , total_sales DESC
LIMIT 10;


-- monthly sales last year
SELECT 
    YEAR(order_date) year,
    MONTH(order_date) month,
    SUM(total_cost) monthly_sales
FROM
    orders
WHERE
    order_date >= DATE_SUB(CURRENT_DATE, INTERVAL 1 YEAR)
GROUP BY year , month
ORDER BY year DESC , month DESC;


-- revenue projection
SELECT 
    (SELECT 
            SUM(total_cost)
        FROM
            orders
        WHERE
            order_date BETWEEN DATE_SUB(CURRENT_DATE, INTERVAL 6 MONTH) AND CURRENT_DATE) * 6 AS projected_revenue;