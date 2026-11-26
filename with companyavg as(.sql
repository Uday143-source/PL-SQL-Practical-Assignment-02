with companyavg as(
    select avg(salary) as avg_salary
    from employees
)
select
first_name,
department_id,
salary
from employees
where salary > (select avg_salary from companyavg);