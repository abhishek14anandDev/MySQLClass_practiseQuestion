#List All students full names and Email address
select email, CONCAT(first_name ,' ', last_name), role AS full_name from user where role = 'student'