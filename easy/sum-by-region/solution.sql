-- Sum by Region (Easy) · SQL
-- https://leetdata.ai/problems/sum-by-region
-- Accepted on leetdata.ai · 2027-01-02

-- Calculate total sales for each region

SELECT
  region,
  sum(amount) AS total_sales
FROM sales
GROUP BY region
ORDER BY region;
