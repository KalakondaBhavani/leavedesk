Dataset
name	department	salary
Ravi	IT	       60000
Bhavani	IT	       70000
Arun	IT         80000
Priya	HR	       45000
Kiran	HR	       55000
Sita	HR	       55000
Ramesh	Finance    40000
Anil	Finance	   50000

--1.Find employees whose salary is greater than the average salary of their own department.Expected columns:name,department,salary
select name,salary,department from employees e where salary>(select avg(salary)as avg_salary from employees where e.department=department);

--2.Find the department with the highest average salary.Expected columns:department,average_salary
WITH avg_salary AS (
    SELECT department, AVG(salary) AS average_salary
    FROM employees
    GROUP BY department
    ORDER BY average_salary DESC
    LIMIT 1
)
SELECT department, average_salary
FROM avg_salary;

--3.Categorize employees based on salary: Salary greater than or equal to 60000 → High,Salary greater than or equal to 45000 → Medium, Otherwise → Low
--Expected columns: name,salary, salary_category

SELECT
    name,
    salary,
    CASE
        WHEN salary >= 60000 THEN 'High'
        WHEN salary >= 45000 THEN 'Medium'
        ELSE 'Low'
    END AS salary_category
FROM employees
ORDER BY salary DESC;



--4.Display all employees with their ranking within each department based on salary (highest first).
--Expected columns:name,department,salary,department_rank
--Employees with equal salaries must receive the same rank, without skipping the next rank.
select name,department,salary ,dense_rank() over(partition by department order by salary desc) as department_rank from employees ;



--5.Display each employee's salary, department average salary, and the difference between their salary and the department average.
--Expected columns:name, department,salary,avg_salary,Salary_difference
SELECT
    name,
    department,
    salary,
    AVG(salary) OVER (PARTITION BY department) AS department_avg,
    salary - AVG(salary) OVER (PARTITION BY department) AS salary_difference
FROM employees;