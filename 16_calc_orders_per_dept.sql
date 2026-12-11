-- Customer purchase totals and highest-spending customers

-- WITHOUT CTE. JOINING TABLES
SELECT 
c.cust_id,
c.cust_name,
SUM(o.cost) AS total_spent
FROM customer c
JOIN orders o
    ON c.cust_id = o.cust_id
GROUP BY c.cust_id, c.cust_name
ORDER BY total_spent DESC
LIMIT 3


-- USING CTE
WITH densed_ranked AS (
    SELECT
    cust_id,
    SUM(cost) AS total_spent,
    DENSE_RANK OVER(ORDER BY SUM(cost) DESC) AS rnk
    FROM orders
    GROUP BY cust_id
)
SELECT
    c.cust_id,
    c.name,
    dr.total_spent
FROM customer c
JOIN densed_ranked dr
    ON c.cust_id = dr.cust_id
WHERE rnk <= 3
ORDER BY dr.rnk ASC, c.name ASC;