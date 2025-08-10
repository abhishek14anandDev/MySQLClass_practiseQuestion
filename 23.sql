#23. List All Users with Their Roles
#Question: Retrieve a list of all users showing their full names and roles.

select 
	user_id,
	CONCAT(first_name + ' '+ last_name) as FullName,
	email,
	role,
	created_at
from user