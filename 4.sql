#Retrieve All modules for a specific course sorted by Module Order

select M.course_id, M.module_name, M.module_order, C.course_name from modules M INNER JOIN courses C ON M.course_id = C.course_id 
where M.course_id = 2
order by M.course_id, module_order;

select * from modules where course_id = 2 ORDER BY module_order -- Here course_name will not come


