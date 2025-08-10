#11. Retrieve Courses Created After a Specific Date
#Question: List courses that were created after '2023-04-01'

select * from courses;
SELECT 
    course_id, 
    course_name, 
    description, 
    category_id, 
    created_at
FROM courses
WHERE created_at > '2023-04-01'
ORDER BY created_at;