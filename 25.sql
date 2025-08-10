#. Find Courses That Do Not Have Any Enrollments
#Question: List the courses for which there are no enrollment records.

SELECT 
    c.course_id,
    c.course_name
FROM courses c
LEFT JOIN enrollments e
    ON c.course_id = e.course_id
WHERE e.enrollment_id IS NULL
ORDER BY c.course_name;