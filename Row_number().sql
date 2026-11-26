select
first_name,salary,
row_number() over (order by salary desc) as rank
from employees;