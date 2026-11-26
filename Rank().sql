SELECT 
    first_name, 
    salary, 
    RANK() OVER (ORDER BY salary DESC) AS rnk
FROM EMPLOYEES;
