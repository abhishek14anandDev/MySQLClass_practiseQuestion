Select * from courses;

select distinct category_id from courses;

#Solution using JOINS This has benefit of seeing the category_name which is having more realization
SELECT count(course_id), CT.category_id, CT.category_name 
FROM courses C
INNER JOIN categories CT ON C.category_id = CT.category_id
GROUP BY category_id;

#Without Joins
SELECT Count(course_id), category_id  from courses 
GROUP BY category_id