-- Dashboard-ready SQL Queries

-- Top 5 City by Revenue
SELECT      l.city,
            l.state_province,
            SUM(f.sales) AS total_sales,
            SUM(f.profit) AS total_profit,
            COUNT(DISTINCT f.order_id) AS total_orders
FROM        fact_sales f
JOIN        dim_location l
            ON f.location_id = l.location_id
GROUP BY    l.city, l.state_province
ORDER BY    SUM(f.sales) DESC
LIMIT 5;


-- Top 5 Category per month
SELECT      f.order_year_month,
            p.category,
            SUM(f.sales) AS total_sales,
            SUM(f.profit) AS total_profit,
            COUNT(DISTINCT f.order_id) AS total_orders
FROM        fact_sales f
JOIN        dim_product p
            ON f.product_id = p.product_id
GROUP BY    f.order_year_month, p.category
ORDER BY    SUM(f.sales) DESC
LIMIT 5;

-- Top 5 Products per month
SELECT      f.order_year_month,
            f.product_id,
            p.product_name,
            SUM(f.sales) AS total_sales,
            SUM(f.profit) AS total_profit,
            SUM(f.quantity) AS total_quantity,
            COUNT(DISTINCT f.order_id) AS total_orders
FROM        fact_sales f
JOIN        dim_product p
            ON f.product_id = p.product_id
GROUP BY    f.order_year_month, f.product_id, p.product_name
ORDER BY    SUM(f.sales) DESC
LIMIT 5;