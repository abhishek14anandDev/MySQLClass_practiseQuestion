#18. Find the Assessment with the Highest Average Score

#Question: Identify the assessment that has the highest average submission score.

SELECT 
    a.assessment_id,
    a.assessment_name,
    AVG(s.score) AS avg_score
FROM assessments a
JOIN assessment_submission s
    ON a.assessment_id = s.assessment_id
GROUP BY a.assessment_id, a.assessment_name
ORDER BY avg_score DESC
LIMIT 1;

