select 
    extract(month from order_date) as month,
    sum(total_amount) as monthly_sales
from sales_orders
where extract(year from order_date) = 2026
group by extract(month from order_date)
order by month;
