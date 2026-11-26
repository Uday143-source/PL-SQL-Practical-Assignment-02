with cust_totals as (
    select 
        customer_id,
        sum(total_amount) as total_spent
    from sales_orders
    where status = 'COMPLETED'
    group by customer_id
)
select 
    customer_id,
    total_spent
from cust_totals
where total_spent > (select avg(total_spent) from cust_totals);
