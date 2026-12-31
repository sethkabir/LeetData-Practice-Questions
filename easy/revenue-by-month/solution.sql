-- Revenue by Month (Easy) · SQL
-- https://leetdata.ai/problems/revenue-by-month
-- Accepted on leetdata.ai · 2026-12-31

-- The 'sales' table is pre-loaded.

SELECT
  Extract(month from sale_date) AS month,
  sum(amount) AS total_revenue,
  count(*) AS transaction_count
FROM sales
GROUP BY month
ORDER BY month;
