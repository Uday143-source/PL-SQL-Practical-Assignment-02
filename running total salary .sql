SELECT 
    d.department_name,
    e.first_name,
    e.salary,
    SUM(e.salary) OVER (PARTITION BY e.department_id ORDER BY e.employee_id) AS cumulative_salary
FROM employees e
JOIN departments d ON e.department_id = d.department_id;
