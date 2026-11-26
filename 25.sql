select 
    to_char(order_date, 'YYYY') as year,
    to_char(order_date, 'Q') as quarter,
    to_char(order_date, 'MM') as month,
    sum(total_amount) as total_sales
from sales_orders
group by 
    to_char(order_date, 'YYYY'),
    to_char(order_date, 'Q'),
    to_char(order_date, 'MM')
order by 1, 2, 3;
