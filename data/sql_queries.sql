USE sales_analysis;

SHOW TABLES;

SELECT COUNT(*) FROM fact_sales_master;

SELECT * FROM fact_sales_master LIMIT 10;

select sum(revenue) as total_sales from fact_sales_master;

select sales_type, sum(revenue) as domestic_Sales from fact_sales_master group by sales_type;

SELECT 
    COUNT(DISTINCT order_id) AS total_orders
FROM fact_sales_master
WHERE sales_type = 'Domestic';

SELECT 
    SUM(revenue) / COUNT(DISTINCT order_id) AS avg_order_value
FROM fact_sales_master
WHERE sales_type = 'Domestic';

SELECT 
    YEAR(order_date) AS year,
    MONTH(order_date) AS month,
    SUM(revenue) AS monthly_sales
FROM fact_sales_master
GROUP BY year, month
ORDER BY year, month;

select sku, sum(revenue) as total_revenue
from fact_sales_master
group by sku order by total_revenue desc
limit 5;

select category, sum(revenue) as total_sales
from fact_sales_master
group by category
order by total_sales desc;

select ship_state, sum(revenue) as total_sales
from fact_sales_master
where ship_country = 'In'
group by ship_state
order by total_sales desc;

SELECT
    sku,
    SUM(revenue) AS total_revenue,
    RANK() OVER (ORDER BY SUM(revenue) DESC) AS revenue_rank
FROM fact_sales_master
GROUP BY sku;

SELECT
    order_date,
    SUM(revenue) AS daily_sales,
    SUM(SUM(revenue)) OVER (ORDER BY order_date) AS running_total
FROM fact_sales_master
GROUP BY order_date
ORDER BY order_date;

WITH category_sales AS (
    SELECT
        category,
        SUM(revenue) AS total_sales
    FROM fact_sales_master
    GROUP BY category
)
SELECT *
FROM category_sales
ORDER BY total_sales DESC;

