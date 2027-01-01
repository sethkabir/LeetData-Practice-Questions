-- Department Salary Analysis (Easy) · SQL
-- https://leetdata.ai/problems/department-salary-analysis
-- Accepted on leetdata.ai · 2027-01-01

-- The 'employees' table is pre-loaded.

SELECT
  department,
  count(emp_id) AS headcount,
  Round(avg(salary), 2) AS avg_salary,
  max(salary) AS max_salary
FROM employees
GROUP BY department
ORDER BY department;
