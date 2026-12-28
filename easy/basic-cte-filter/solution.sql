-- Basic CTE Filter (Easy) · SQL
-- https://leetdata.ai/problems/basic-cte-filter
-- Accepted on leetdata.ai · 2026-12-27

-- The 'subscriptions' table is pre-loaded.
-- A CTE names an intermediate result: WITH name AS (SELECT ...) SELECT ... FROM name

WITH active_subs AS (
  SELECT subscription_id, plan
  FROM subscriptions
  WHERE status = 'active'
)
SELECT
  plan,
  count(*) AS active_count
FROM active_subs
GROUP BY plan
ORDER BY plan;
