select 
    level,
    employee_id,
    first_name,
    manager_id
from employees
where level > 1
start with employee_id = 1
connect by prior employee_id = manager_id;
