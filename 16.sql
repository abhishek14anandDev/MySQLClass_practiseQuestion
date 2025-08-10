#16. Find the Average Assessment Submission Score for Each Course
#Question: Calculate the average score of all assessment submissions for each course by joining courses, modules, assessments, and
#submissions.

SELECT
    c.course_id,
    c.course_name,
    AVG(s.score) AS avg_score,          -- NULL if no submissions
    COUNT(s.submission_id) AS submissions_count
FROM courses c
LEFT JOIN modules m
    ON m.course_id = c.course_id
LEFT JOIN assessments a
    ON a.module_id = m.module_id
LEFT JOIN assessment_submission s
    ON s.assessment_id = a.assessment_id
GROUP BY c.course_id, c.course_name
ORDER BY c.course_name;