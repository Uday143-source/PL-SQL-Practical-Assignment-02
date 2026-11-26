select 
    customer_id,
    max(total_amount) as highest_order
from sales_orders
group by customer_id;
