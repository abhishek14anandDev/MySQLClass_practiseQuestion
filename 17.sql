#17. List Users with Their Number of Enrollments
#Question: Retrieve a list of all users along with the count of courses they are enrolled in.

SELECT 
    u.user_id,
    CONCAT(u.first_name, ' ', u.last_name) AS full_name,
    COUNT(e.course_id) AS enrolled_courses_count
FROM `User` u
LEFT JOIN enrollments e
    ON u.user_id = e.user_id
GROUP BY u.user_id, u.first_name, u.last_name
ORDER BY enrolled_courses_count DESC;