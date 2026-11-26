select 
    p.product_id,
    p.product_name
from products p
left join order_items oi on p.product_name = oi.product_name
where oi.product_name is null;
