with monthly_sales as(
    select
    extract(month from order_date) as month,
    sum(total_amount) as total_sales
    from sales_orders
    group by extract(month from order_date)
),
previous_data as(
    select
    month,
    total_sales,
    lag(total_sales) over (order by month) as previous_sales
    from monthly_sales
)
select 
    month,
    total_sales,
    previous_sales,
    total_sales - previous_sales as growth,
    round(((total_sales - previous_sales) / previous_sales) * 100, 2) as growth_pct
from previous_data
order by month;
