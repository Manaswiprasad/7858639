WITH SessionCounts AS (
SELECT event_id, 
COUNT(*) AS total_sessions,
RANK() OVER (ORDER BY COUNT(*) DESC) AS ranking FROM Sessions
GROUP BY event_id
)
SELECT  e.event_id, e.title AS event_title, sc.total_sessions
FROM SessionCounts sc
JOIN Events e ON sc.event_id = e.event_id
WHERE sc.ranking = 1;