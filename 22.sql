#22. Retrieve Assessment Submission Details Along with Course and Student Information
#Question: For each assessment submission, display the submission details along with the corresponding course name, student name,
#and assessment name.

SELECT 
    s.submission_id,
    s.user_id,
    CONCAT(u.first_name, ' ', u.last_name) AS student_name,
    c.course_name,
    a.assessment_name,
    s.score,
    s.submitted_at
FROM assessment_submission s
JOIN assessments a
    ON s.assessment_id = a.assessment_id
JOIN modules m
    ON a.module_id = m.module_id
JOIN courses c
    ON m.course_id = c.course_id
JOIN `User` u
    ON s.user_id = u.user_id
ORDER BY c.course_name, a.assessment_name, s.submitted_at;

