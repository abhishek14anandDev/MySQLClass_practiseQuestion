#13. List the Content for Courses in the 'Programming' Category
#Question: Retrieve all content items for courses whose category is 'Programming'

SELECT 
    c.course_id,
    c.course_name,
    c.description,
    c.created_at
FROM courses c
JOIN categories cat 
    ON c.category_id = cat.category_id
WHERE cat.category_name = 'Programming'
ORDER BY c.course_name;