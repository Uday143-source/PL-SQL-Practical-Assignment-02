select 
    employee_id,
    first_name,
    hire_date
from employees
where months_between(sysdate, hire_date) >= 24;
