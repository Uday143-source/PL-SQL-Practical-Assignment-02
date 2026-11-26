SELECT Department, Employee, Salary
FROM (
    SELECT 
        d.department_name AS Department,
        e.first_name AS Employee,
        e.salary AS Salary,
        DENSE_RANK() OVER (PARTITION BY e.department_id ORDER BY e.salary DESC) AS rnk
    FROM EMPLOYEES e
    JOIN DEPARTMENTS d ON e.department_id = d.department_id
) t
WHERE rnk <= 3;
