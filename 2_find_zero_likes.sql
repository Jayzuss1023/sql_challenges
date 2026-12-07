-- Assume you're given two tables containing data about Facebook Pages and their respective likes (as in "Like a Facebook Page").
-- Write a query to return the IDs of the Facebook pages that have zero likes. 
-- The output should be sorted in ascending order based on the page IDs.

-- pages Table:
-- Column Name	Type
-- page_id	integer
-- page_name	varchar


-- page_likes Table:
-- Column Name	Type
-- user_id	integer
-- page_id	integer
-- liked_date	datetime


SELECT pg.page_id from pages pg
LEFT JOIN page_likes pgl ON pg.page_id = pgl.page_id
WHERE pgl.user_id IS NULL
ORDER BY pg.page_id ASC;