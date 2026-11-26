WITH dept_count AS (
    SELECT department_id, COUNT(*) AS emp_count
    FROM employees
    GROUP BY department_id
),
dept_sal AS (
    SELECT department_id, SUM(salary) AS total_salary
    FROM employees
    GROUP BY department_id
)
SELECT 
    dc.department_id,
    dc.emp_count,
    ds.total_salary
FROM dept_count dc
JOIN dept_sal ds ON dc.department_id = ds.department_id
ORDER BY dc.department_id;
