#20. Find the Total Number of Assessments Per Course
#Question: For each course, count the total number of assessments available by joining courses, modules, and assessments.

SELECT
    c.course_id,
    c.course_name,
    COUNT(DISTINCT a.assessment_id) AS assessment_count
FROM courses c
LEFT JOIN modules m
    ON m.course_id = c.course_id
LEFT JOIN assessments a
    ON a.module_id = m.module_id
GROUP BY c.course_id, c.course_name
ORDER BY assessment_count DESC, c.course_name;
