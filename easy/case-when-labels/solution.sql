-- Case When Labels (Easy) · SQL
-- https://leetdata.ai/problems/case-when-labels
-- Accepted on leetdata.ai · 2026-12-28

-- The 'students' table is pre-loaded.

SELECT
  name,
  score,
  CASE
    WHEN score >=90 THEN 'A'
    WHEN score >=80 THEN 'B'
    WHEN score >=70 then 'C'
    When score >=60 then 'D'
    else 'F'
  END AS grade
FROM students;
