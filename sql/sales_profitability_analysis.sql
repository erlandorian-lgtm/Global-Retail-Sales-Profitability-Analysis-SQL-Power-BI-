# TOP 10 PRODUCTS by PROFIT
select product_name, profit  
from public.dataset  
where profit is not null
order by profit desc 
limit 10;

# TOP 10 CUSTOMER by SALES 
with cust_sales as (
	select customer_name, 
		SUM(REPLACE(sales, ',', '')::NUMERIC) as total_sales
	from public.dataset 
	group by customer_name
)

select customer_name, total_sales 
from cust_sales 
order by total_sales desc 
limit 10;

# REGION by SALES
with region_sales as (
	select region, 
		SUM(REPLACE(sales, ',', '')::NUMERIC) as total_sales
	from public.dataset 
	group by region
)

select region, total_sales 
from region_sales 
order by total_sales desc;

# CATEGORY by AVERAGE PROFIT
SELECT
    category,
    ROUND(AVG(profit::NUMERIC), 2) AS average_profit
FROM public.dataset
GROUP BY category
ORDER BY average_profit DESC;

# HIGHEST CATEGORY DISCOUNT
SELECT
    category,
    sum(discount::numeric) as discount
FROM public.dataset
GROUP BY category
ORDER BY discount desc
limit 1;

# Orders with Negative Profit
select *
from public.dataset 
where profit is not null and profit < 0
order by profit asc;

# Monthly Sales Trend
select 
	date_trunc('month',order_date) as order_month,
	SUM(REPLACE(sales, ',', '')::NUMERIC) as total_sales
from public.dataset d
group by (select 
	date_trunc('month',order_date) as order_month,
	from public.dataset);

# Market-wise revenue analysis  
SELECT
    d.region,
    SUM(
        REPLACE(d.sales, ',', '')::NUMERIC *
        (1 - d.discount::NUMERIC / 100.0)
    ) AS revenue
FROM public.dataset d
GROUP BY d.region
order by revenue DESC;

# Top-performing sub-categories 
select 
	d.sub_category,
	SUM(
        REPLACE(d.sales, ',', '')::NUMERIC *
        (1 - d.discount::NUMERIC / 100.0)
    ) AS revenue,
    SUM(d.profit::numeric) as total_profit
from public.dataset d 
group by d.sub_category
order by revenue desc;

# Ship mode usage analysis
select 
	d.ship_mode, 
	count(d.ship_mode) as sum_of_ship_mode
from public.dataset d 
group by d.ship_mode
order by sum_of_ship_mode desc;

# 














































