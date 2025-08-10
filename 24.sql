#24. Find the Percentage of Passing Submissions for Each Assessment
#Question: Assuming a passing score is 60 or above, calculate the passing percentage for each assessment.

SELECT 
    a.assessment_id,
    a.assessment_name,
    COUNT(s.submission_id) AS total_submissions,
    SUM(CASE WHEN s.score >= 60 THEN 1 ELSE 0 END) AS passing_submissions,
    ROUND(
        COALESCE(SUM(CASE WHEN s.score >= 60 THEN 1 ELSE 0 END), 0) 
        * 100.0 / NULLIF(COUNT(s.submission_id), 0),
        2
    ) AS passing_percentage
FROM assessments a
LEFT JOIN assessment_submission s
    ON a.assessment_id = s.assessment_id
GROUP BY a.assessment_id, a.assessment_name
ORDER BY passing_percentage DESC;

