#14. Retrieve Modules That Have No Associated Content
#Question: List modules that do not have any content items linked to them.

select * from content;

select * from modules;

SELECT 
    m.module_id,
    m.module_name,
    m.course_id
FROM modules m
LEFT JOIN content ct
    ON m.module_id = ct.module_id
WHERE ct.content_id IS NULL
ORDER BY m.module_id;