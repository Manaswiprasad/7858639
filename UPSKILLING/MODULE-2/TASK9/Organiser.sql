SELECT 
u.user_id AS organizer_id, 
u.full_name AS organizer_name, 
e.status AS event_status, 
COUNT(e.event_id) AS total_events
FROM Users u
JOIN Events e ON u.user_id = e.organizer_id
GROUP BY u.user_id, u.full_name, e.status
ORDER BY organizer_name, event_status;