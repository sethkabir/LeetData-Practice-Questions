-- Coalesce Fallback Chain (Easy) · SQL
-- https://leetdata.ai/problems/coalesce-fallback-chain
-- Accepted on leetdata.ai · 2027-01-02

-- The 'customers' table is pre-loaded.
-- Priority: mobile_phone > home_phone > work_phone > 'unknown'.
-- One function call handles the whole fallback chain.

SELECT
  customer_id, 
  Case when mobile_phone is not null then mobile_phone
  when home_phone is not null then home_phone
  when work_phone is not null then work_phone
  else 'unknown'
  end AS contact_number
FROM customers
ORDER BY customer_id;
