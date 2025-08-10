#Count the Number of Assessment Submissions per Assessment
#Question: For each assessment, count how many submissions have been made.

select * from assessments order by assessment_id;
select * from assessment_submission;

SELECT 
    a.assessment_id,
    a.assessment_name,
    COUNT(s.submission_id) AS submission_count
FROM assessments a
LEFT JOIN assessment_submission s
    ON a.assessment_id = s.assessment_id
GROUP BY a.assessment_id, a.assessment_name
ORDER BY submission_count DESC;
