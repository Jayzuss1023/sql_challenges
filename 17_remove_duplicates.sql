-- Removing duplicate records

-- CTE WITH OVER(): SUPPOSE ID IS UPDATED BY THERE ARE DUPLICATE EMAILS
WITH duplicates AS (
    emp_id,
    email
    ROW_NUMBER OVER(PARTITION BY email ORDER BY emp_id ASC) AS rnk
    FROM employee
)
DELETE FROM employee
WHERE emp_id 
IN (
    SELECT emp_id FROM duplicates WHERE rank > 1 
)

-- CTE WITH OVER() SUPPOSE ID AND EMAIL ARE THE SAME, BUT DUPLICATED
WITH duplicates AS (
    SELECT
    email
    ROW_NUMBER OVER(PARTITION BY email) AS rnk
    FROM employee
)
DELETE FROM employee
WHERE ctid 
    IN (
        SELECT ctid FROM duplicates WHERE rnk > 1
    )

-- WITHOUT CTE OVER(): IF ID AND EMAILS ARE THE SAME, BUT THERE ARE DUPLICATE RECORDS
DELETE e1
FROM employee e1
JOIN employee e2
    ON e1.email = e2.email
    AND e1.created < e2.created_at
    OR (e1.created = e2.created AND c1.ctid < e2.ctid)