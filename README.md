1.Approach:
We want highest paid employees in each employ that’s why we have taken department, employees, salary then I used subquery in that I have joined  employees and departments to get the rank of the employees by using DENSE_RANK() OVER (PARTITION BY and ORDER BY to get the salary data in desc order and then I filtered with rnk<=3.

2.Approach:
I have taken first_name and salary from the EMPLOYEES table and used RANK() OVER (ORDER BY salary DESC) to rank everyone from highest to lowest salary .

3.Approach:
I have taken first_name and salary from the EMPLOYEES table and used Dense_rank() OVER (ORDER BY salary DESC) to rank everyone from highest to lowest salary .

4.Approach:
I have taken first_name and salary from the EMPLOYEES table and used Row_number() OVER (ORDER BY salary DESC) to rank everyone from highest to lowest salary .

5.Approach:
First, I joined EMPLOYEES and DEPARTMENTS on department_id to get the department names. Then I used DENSE_RANK() with PARTITION BY department_id and ORDER BY salary DESC so the highest salary in each department gets rank 1 and the second-highest distinct salary always gets rank 2, even if there are ties. Since SQL doesn't let me filter a rank directly in the same query, I wrapped it in a subquery and filtered WHERE rnk = 2 outside, using DISTINCT to avoid duplicate salary rows.

6.Approach:
To get the total salary of each department I have taken department_name,first_name, salary, then I use    SUM(e.salary) OVER (PARTITION BY e.department_id ORDER BY e.employee_id) AS cumulative_salary from the employees then I joined employees and departments.

7.Approach:
 I have taken first_name,salary using lag() we can get backward data from employees.

8.Approach:
To get the next salary from employees we have first_name and salary using lead().

9.Approach:
I have grouped the employees by department in order to there hire_date then I I used lag() to get the previous person salary then I filter with highest salary.

10.Approach:
I used AVG(salary) and SUM(salary) window functions with OVER (PARTITION BY department_id) on the employees table to display each department's average and total salary alongside every employee.

11.Approach: 
I used with clause to calculate company avg salary as temporary value and then I filtered employ table to show only those earning are from above avg .

12.Approach:
I divided the work into two quick CTEs one to count employees per department and another to sum up their salaries and then joined them together on department_id so both numbers appear side-by-side.

13.Approach: 
I used start with to get top level manager if the manager was null and CONNECT BY PRIOR to link each manager's

14.Approach:
First, I used START WITH employee_id = 1 to pick the manager we want to check. Then, CONNECT BY PRIOR goes down the chain and grabs everyone reporting directly to them, plus the people reporting under those team leads. Finally, I added WHERE level > 1 just to hide the manager's own name from the list so only their team members show up.

15.Approach:
grouped the orders table by customer_id, counted each customer's orders with COUNT(*), and used HAVING COUNT(*) > 2 to filter for customers with more than two orders.

16.Approach:
First, I used a CTE called cust_totals to filter sales_orders for 'COMPLETED' orders and sum up each customer's total spending. Then, in the main query, I compared each customer's total against AVG(total_spent) so only customers spending above the average show up.

17.Approach:
Used a LEFT JOIN from products to order_items to keep all items, and filtered with WHERE  IS NULL to catch only the products with no matching orders.

18.Approach:
Used a LEFT JOIN from employees to employee_projects on employee_id and filtered for ep.employee_id IS NULL to find employees with no project assignments.

19.Approach:
Used a LEFT JOIN from projects to employee_projects on project_id and filtered for project_id is NULL to find projects with no assigned employees.

20.Approch: 
I used max() to get the highest value.

21.Approach:
filtered sales_orders for the year 2026, grouped the rows by the month extracted from order_date, and used SUM(total_amount) to calculate each month's total sales.

22.Approach:
I have grouped sales_orders by month, summed the sales, sorted them from highest to lowest in a subquery, and used WHERE ROWNUM = 1 on the outer query to get the top-selling month.

23.Approach:
First, I grouped sales_orders by the month from order_date and used SUM(total_amount) to get each month's total sales.

Next, I used LAG(total_sales) OVER (ORDER BY month) to fetch the previous month's sales right alongside the current month's sales

Finally, I subtracted previous_sales from total_sales to get the month-over-month difference (growth) and divided by previous_sales (times 100) to show the percentage change (growth_pct).

24.Approach:
used MONTHS_BETWEEN(SYSDATE, hire_date) >= 24 on the employees table to filter for employees who have completed at least 2years.

25.Approach: 
First, I used TO_CHAR(order_date, ...) with 'YYYY', 'Q', and 'MM' to extract the year, quarter, and month from each order date
Next, I grouped the sales_orders rows by year, quarter, and month, and used SUM(total_amount) to get the total sales for each period and get the result order by 1, 2, 3.

26.Approch:
Correlated Subquery: For every employee in the outer query (e1), the inner query checks e2.department_id = e1.department_id to find that department's average salary and keeps the employee if their salary is higher.

Rewrite with JOIN: Pre-calculate each department's average salary once using GROUP BY department_id, then JOIN that summary table to employees on department_id and filter with WHERE e.salary > dept_avg.avg_sal.

27.Approach:
Evaluates the inner subquery first to collect all matching IDs, then filters the outer table (WHERE customer_id IN (...)). It works best for small lists, though NOT IN requires filtering out NULLs.

 Uses a correlated subquery (WHERE so.customer_id = c.customer_id) that stops as soon as a single matching row is found, making it faster on large tables and safe with NULL values.

29.Approach:
First, I added EXPLAIN PLAN FOR before the SELECT query so Oracle saves the execution steps without actually running the query.

Next, I ran SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY); to display the execution plan table.

30.Approach:
When Indexes Help: Highlight selective lookups (WHERE on primary/unique keys), foreign key joins, ORDER BY/GROUP BY sort elimination, and covering indexes on large tables.

When Indexes Do Not Help: Contrast those cases with low-selectivity queries, small tables, functions or leading wildcards on indexed columns, and write-heavy tables where index maintenance adds overhead.



 













