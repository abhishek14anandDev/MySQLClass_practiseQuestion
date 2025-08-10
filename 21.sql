#21. List All Enrollments from May 2023
#Question: Retrieve all enrollment records where the enrollment date falls within May 2023.

SELECT 
    enrollment_id,
    user_id,
    course_id,
    enrolled_at
FROM enrollments
WHERE enrolled_at BETWEEN '2023-05-01' AND '2023-05-31'
ORDER BY enrolled_at;

