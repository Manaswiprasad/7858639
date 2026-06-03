SELECT 
user_id,full_name,email
FROM users
WHERE user_id NOT IN (SELECT DISTINCT user_id FROM registrations
WHERE registration_date>=DATE_SUB(CURDATE(), INTERVAL 90 DAY)
);