-- Events per Active User (Easy) · SQL
-- https://leetdata.ai/problems/events-per-active-user
-- Accepted on leetdata.ai · 2027-01-02

-- The 'events' table is pre-loaded.
-- One GROUP BY, two different counts, one division.

SELECT
  DATE_TRUNC('day', event_time) AS day,
  count(Distinct user_id) AS active_users,
  count(*) AS total_events,
  round(count(*) / count(Distinct user_id), 2) AS events_per_user
FROM events
GROUP BY DATE_TRUNC('day', event_time)
ORDER BY day;
