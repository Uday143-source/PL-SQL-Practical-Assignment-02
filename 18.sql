select 
    e.employee_id,
    e.first_name
from employees e
left join employee_projects ep on e.employee_id = ep.employee_id
where ep.employee_id is null;
