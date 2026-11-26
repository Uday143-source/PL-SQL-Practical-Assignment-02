select *
from (
    select 
        extract(month from order_date) as month,
        sum(total_amount) as total_sales
    from sales_orders
    group by extract(month from order_date)
    order by total_sales desc
)
where rownum = 1;
