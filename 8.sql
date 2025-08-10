#Retrieve All Instructors’ Full Names
#Question: List the full names and email addresses of all users with the role 'instructor'

select 
	concat(first_name, ' ', last_name) as FullName, 
	email as EmailAddress 
    from user 
    where role = 'instructor'
