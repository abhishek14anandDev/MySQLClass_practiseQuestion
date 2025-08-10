#12. Find Students Who Have Not Submitted Any Assessments
#Question: Retrieve a list of students who do not have any records in the assessment_submission table.

SELECT 
    u.user_id,
    u.first_name,
    u.last_name
FROM user u
LEFT JOIN assessment_submission s
    ON u.user_id = s.user_id
WHERE s.submission_id IS NULL;
