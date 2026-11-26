select 
    level,
    employee_id,
    first_name,
    manager_id
from employees
start with manager_id is null
connect by prior employee_id = manager_id;
