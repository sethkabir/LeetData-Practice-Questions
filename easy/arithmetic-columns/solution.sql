-- Arithmetic Columns (Easy) · SQL
-- https://leetdata.ai/problems/arithmetic-columns
-- Accepted on leetdata.ai · 2026-12-27

-- The 'sales' table is pre-loaded.

SELECT
  product_name,
  revenue,
  cost,
  revenue-cost AS profit,
  round((revenue-cost)*100/(revenue),2) AS margin_pct
FROM sales;
