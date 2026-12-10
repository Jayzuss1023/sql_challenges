-- 3. Employees earning above their department average

-- SUPPOSE YOU HAVE TWO TABLES (EMPLOYEE, DEPARTMENT)
-- USE CTE WITH OVER
WITH avg_dept_salary AS (
    SELECT
        d.id AS dept_id,
        d.name AS dept_name,
        e.salary AS salary,
        e.name AS employee_name
        AVG(salary) OVER (PARTITION BY dept_id) AS avg_salary
        FROM department
        JOIN employee e
            ON d.id = e.dept_id;
)
SELECT 
    dept_name,
    employee_name,
    ROUND(salary, 2) AS avg_salary
FROM avg_dept_salary
WHERE salary > avg_dept_salary;


-- USE CTE WITHOUT OVER
WITH avg_dept_salary AS (
    d.id AS dept_id,
    d.name AS dept_name,
    AVG(e.salary) AS avg_salary
    FROM employee e
    JOIN department d
        ON e.dept_id = d.id
    GROUP BY d.id, dept_name;
)
SELECT
    e.dept_id
    e.salary,
    e.name,
    a.dept_name,
    ROUND(a.avg_salary, 0) AS avg_salary
    FROM employee e
    JOIN avg_dept_salary a
        ON e.dept_id = a.dept_id
    WHERE e.salary > avg_salary;
