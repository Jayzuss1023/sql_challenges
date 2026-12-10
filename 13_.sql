
-- 2. Highest / nth-highest salary by department
-- FOR 1 TABLE ALONE
-- DENSE_RANK()
WITH ranking AS (
    SELECT
    id,
    name,
    salary,
    DENSE_RANK OVER(PARTITION BY id ORDER BY salary DESC) AS rnk
    FROM department
)
SELECT
id,
name,
salary
FROM ranking
WHERE rnk = 2

-- SUPPOSE THERE WERE 2 TABLES (DEPARTMENT, EMPLOYEE)
-- WITH DENSE_RANKE
WITH ranking AS (
    SELECT
    dept_id,
    name AS employee_name,
    salary,
    DENSE_RANK() OVER(PARTITION BY dept_id ORDER BY salary DESC) AS rnk
    FROM employee
)
SELECT
d.id,
d.name,
r.employee_name,
r.salary,
r.rnk,
FROM department d
    JOIN ranking r
ON d.id = r.dept_id
WHERE r.rnk = 2