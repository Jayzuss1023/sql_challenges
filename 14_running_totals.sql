-- Running totals

-- USING OVER()
SELECT 
    id,
    hire_date,
    salary,
    SUM(salary) OVER(ORDER BY hire_date ASC, id ASC) AS running_total
FROM employee

-- SELF JOIN
SELECT
    e1.id,
    e1.hire_date,
    e1.salary,
    SUM(e2.salary) AS running_total
FROM employee e1
JOIN employee e2
    ON e2.hire_date < e1.hire_date
    OR (e2.hire_date = e1.hire_date AND e2.id <= e1.id)
GROUP BY e1.id, e1.hire_date, e1.salary
ORDER BY e1.id, e1.hire_date