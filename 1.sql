# List all courses with their category names

Select * from courses;

select distinct category_id from courses;

#Solution using JOINS
SELECT C.course_id, C.course_name,  C.description , C.category_id, C.created_at, CT.category_id,CT.category_name
FROM courses C
INNER JOIN categories CT ON C.category_id = CT.category_id