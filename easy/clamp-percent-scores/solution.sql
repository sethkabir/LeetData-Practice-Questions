-- Clamp Percent Scores (Easy) · SQL
-- https://leetdata.ai/problems/clamp-percent-scores
-- Accepted on leetdata.ai · 2027-01-02

-- The 'scores' table is pre-loaded.
-- GREATEST lifts the floor, LEAST caps the ceiling.

SELECT
  student_id,
  raw_pct,
  Least(GREATEST(0, raw_pct), 100) AS clamped_pct,
  CASE WHEN raw_pct <> clamped_pct THEN 1 ELSE 0 END AS was_clamped
FROM scores
ORDER BY student_id;
