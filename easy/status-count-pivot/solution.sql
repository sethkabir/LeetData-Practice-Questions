-- Status Count Pivot (Easy) · SQL
-- https://leetdata.ai/problems/status-count-pivot
-- Accepted on leetdata.ai · 2027-01-02

-- The 'orders' table is pre-loaded.
-- Turn one status column into three count columns (conditional aggregation).
-- A missing status must show 0, not NULL.

SELECT
  region,
  SUM(CASE WHEN status = 'pending' THEN 1 ELSE 0 END) AS pending_count,
  SUM(CASE WHEN status = 'completed' then 1 else 0 end) AS completed_count,
  sum(case when status = 'cancelled' then 1 else 0 end) AS cancelled_count
FROM orders
GROUP BY region
ORDER BY region;
