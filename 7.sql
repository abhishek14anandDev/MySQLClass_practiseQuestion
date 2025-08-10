#List All Enrollments with Student Names and Course Names

select E.enrollment_id, C.course_id, C.course_name, U.user_id as StudentId,  concat(U.first_name,' ', U.last_name) as StudentName , E.enrolled_at from enrollments E
INNER JOIN courses C ON C.course_id = E.course_id
INNER JOIN User U ON U.user_id = E.user_id order by E.enrollment_id