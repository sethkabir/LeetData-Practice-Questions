-- Null-Safe Aggregation (Easy) · SQL
-- https://leetdata.ai/problems/null-safe-aggregation
-- Accepted on leetdata.ai · 2027-01-02

-- The 'reviews' table is pre-loaded. rating contains NULLs.
-- Careful: COUNT(*) and COUNT(rating) are NOT the same thing here.

SELECT
  product_id,
  round(avg(rating),2) AS avg_rating,
  count(rating) AS rated_count,
  count(*) - count(rating) AS missing_count
FROM reviews
GROUP BY product_id
ORDER BY product_id;
