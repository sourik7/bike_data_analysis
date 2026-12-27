use datadb;

select * from rebike;

SELECT
    model,
    SUM(revenue_inr) AS total_revenue
FROM rebike
GROUP BY model
ORDER BY total_revenue DESC;

select 
	sale_id,
    sale_date,
    customer_id,
    product_id,
    dealer_id,
    customer_name,
    model,
    discount_pct,
    unit_price_inr,
    selling_price_inr
FROM rebike
ORDER BY discount_pct DESC;

SELECT
    model,
    MAX(discount_pct) AS highest_discount
FROM rebike
GROUP BY model
ORDER BY highest_discount DESC;

SELECT
    occupation,
    model,
    COUNT(sale_id) AS total_sales
FROM rebike
GROUP BY occupation, model
ORDER BY occupation, total_sales DESC;

SELECT
    occupation,
    COUNT(DISTINCT customer_id) AS total_customers
FROM rebike
GROUP BY occupation
ORDER BY occupation DESC;

SELECT
    occupation,
    COUNT(DISTINCT customer_id) AS total_customers,
    COUNT(sale_id) AS total_orders,
    SUM(selling_price_inr) AS total_revenue
FROM rebike
GROUP BY occupation
ORDER BY total_customers DESC;

SELECT
    distinct model,
    MAX(unit_price_inr) AS highest_price,
    MAX(selling_price_inr) AS highest_sales_price
FROM rebike
GROUP BY model
ORDER BY highest_price DESC;

SELECT
    dealer_name,
    city_y,
    state_y,
    SUM(quantity) AS total_bikes_sold
FROM rebike
GROUP BY
    dealer_name,
    city_y,
    state_y
ORDER BY total_bikes_sold DESC;

SELECT
    state_y,
    model,
    SUM(quantity) AS total_bikes_sold
FROM rebike
GROUP BY
    state_y,
    model
ORDER BY
    state_y ASC,
    total_bikes_sold DESC;
    
select
	 payment_mode,
     count(sale_id) as payment_type_count
from rebike
group by payment_mode
order by payment_type_count desc;

SELECT DISTINCT
    model,
    engine_category,
    segment
FROM rebike
ORDER BY engine_category DESC;

select
	sales_channel,
    count(sale_id) as total_count
from rebike
group by sales_channel
order by sales_channel desc;

select 
	gender,
    count(sale_id) as total_count
from rebike
group by gender;

select
	year,
    count(sale_id) as total_customer_by_year
from rebike
group by year
order by total_customer_by_year desc;

select 
	gender,
    model,
    segment,
    count(sale_id) as total_count
from rebike
group by
	gender,
    model,
    segment
order by total_count;

SELECT 
    distinct model,
    base_ex_showroom_price_inr
FROM rebike
ORDER BY base_ex_showroom_price_inr DESC;