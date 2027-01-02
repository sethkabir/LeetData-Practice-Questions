-- Events per Active User (Easy) · SQL
-- https://leetdata.ai/problems/events-per-active-user
-- Accepted on leetdata.ai · 2027-01-02

-- The 'events' table is pre-loaded.
-- One GROUP BY, two different counts, one division.

with table1 as(
  select 
    DATE_TRUNC('day', event_time) AS day,
    count(Distinct user_id) as active_users,
    count(*) as total_events
    from events 
    group by DATE_TRUNC('day', event_time) 
    order by day
)
SELECT
  table1.day AS day,
  table1.active_users AS active_users,
  table1.total_events AS total_events,
  round(table1.total_events / table1.active_users, 2) AS events_per_user
FROM table1
