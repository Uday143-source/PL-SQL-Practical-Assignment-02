SELECT DISTINCT department_name, salary
FROM (
    SELECT
        d.department_name,
        e.salary,
        DENSE_RANK() OVER (PARTITION BY e.department_id ORDER BY e.salary DESC) AS salary_rank
    FROM employees e
    JOIN departments d ON e.department_id = d.department_id
) t
WHERE salary_rank = 2;