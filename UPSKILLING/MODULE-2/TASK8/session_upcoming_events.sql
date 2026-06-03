SELECT 
 e.event_id, 
e.event_title, 
COUNT(s.session_id) AS scheduled_sessions
FROM Events e
LEFT JOIN Sessions s ON e.event_id = s.event_id
WHERE e.status = 'upcoming'
GROUP BY e.event_id, e.title;
