
-- 1. Salary totals and averages by department

-- WITH 1 TABLE
-- Solution 1: Group by
SELECT dept_id,
SUM(salary) as total_sum,
ROUND(AVG(salary), 2) as avg_salary
FROM department
GROUP BY dept_id;

-- Window function. Allows you to keep the employee row
SELECT
dept_id,
salary,
SUM(salary) OVER (PARTITION BY dept_id) AS avg_salary,
ROUND(AVG(SALARY) OVER(PARTITION BY dept_id), 2) total_sum
FROM department

-- SUPPOSE YOU HAVE 2 TABLES (EMPLOYEE & DEPARTMENT)
-- Solution 1: Group by
SELECT
e.dept_id,
COALESCE(SUM(e.salary), 0) AS total_sum,
COALESCE(ROUND(AVG(e.salary)), 0) AS avg_salary
d.id,
d.name
FROM employee e
    LEFT JOIN department d
ON e.dept_id = d.id
GROUP BY d.id, d.name;



-- USING CTE
WITH salaries AS(
    SELECT
    dept_id,
    SUM(salary) AS total_sum,
    ROUND(AVG(salary)) AS avg_salary
    FROM employee
    GROUP BY dept_id
)
SELECT
d.id,
d.name,
COALESCE(s.total_sum, 0) AS total_sum,
COALESCE(s.avg_salary) AS avg_salary
FROM department d
    LEFT JOIN salaries s
ON d.id = s.dept_id;
