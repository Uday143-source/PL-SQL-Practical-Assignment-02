select first_name,department_id,salary
from(
    select
    first_name,
    department_id,
    salary,
    lag(salary) over(partition by department_id order by hire_date) as previous_salary
    from employees
)t
where salary > previous_salary;
