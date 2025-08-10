#List Courses with the Total Number of Enrollments
#Question: For each course, display the course name along with the count of enrollments.

select * from Enrollments;

SELECT 
    c.course_id,
    c.course_name,
    COUNT(e.enrollment_id) AS enrollment_count
FROM courses c
LEFT JOIN enrollments e
    ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name
ORDER BY enrollment_count DESC;
