#19. List Courses Along with Their Modules and Content in Hierarchical Order
#Question: Retrieve a hierarchical list that shows each course, its modules, and the content items within each module.

SELECT
  c.course_id,
  c.course_name,
  m.module_id,
  m.module_order,
  m.module_name,
  ct.content_id,
  ct.title        AS content_title,
  ct.content_type,
  ct.url
FROM courses c
LEFT JOIN modules  m  ON m.course_id  = c.course_id
LEFT JOIN content  ct ON ct.module_id = m.module_id
ORDER BY
  c.course_name,
  m.module_order,
  ct.title;
