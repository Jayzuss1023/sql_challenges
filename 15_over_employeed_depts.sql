-- Departments with more than a specified number of employees

-- WITHOUT CTE
SELECT
    d.dept_id,
    d.name,
    COUNT(e.emp_id)
FROM department d
JOIN employee e ON d.dept_id = e.dept_id
GROUP BY d.dept_id, d.name
HAVING COUNT(e.emp_id) > 5



-- WITH CTE - PRE-AGGREAGATES ON A SINGLE NARROW TABLE
WITH over_employed AS (
    SELECT
    dept_id,
    COUNT(emp_id) AS emp_count
    FROM employee
    GROUP BY dept_id
    HAVING COUNT(emp_id) > 5
)
SELECT 
    d.dept_id,
    d.name,
    oe.emp_count
FROM department d
JOIN department d
    ON d.dept_id = oe.dept_id