-- Assume you're given a table containing job postings from various companies on the LinkedIn platform. 
-- Write a query to retrieve the count of companies that have posted duplicate job listings.

-- Definition:

-- Duplicate job listings are defined as two job listings within the same company that share identical titles and descriptions.


-- posts Table:
-- Column Name	Type
-- user_id	integer
-- post_id	integer
-- post_content	text
-- post_date	timestamp

WITH duplicate_companies AS (
  SELECT company_id, title, description, COUNT(*)
  from job_listings
  GROUP BY company_id, title, description
  HAVING COUNT(*) > 1
)

select COUNT(*) from duplicate_companies