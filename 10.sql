#10. List the Top Scoring Submission for Each Assessment
#Question: Retrieve, for each assessment, the submission that achieved the highest score.

SELECT
    s.submission_id,
    s.assessment_id,
    a.assessment_name,
    s.user_id,
    s.score,
    s.submitted_at
FROM (
    SELECT
        submission_id,
        assessment_id,
        user_id,
        score,
        submitted_at,
        ROW_NUMBER() OVER (
            PARTITION BY assessment_id
            ORDER BY score DESC, submitted_at ASC
        ) AS rn
    FROM assessment_submission
) s
JOIN assessments a
    ON s.assessment_id = a.assessment_id
WHERE s.rn = 1
ORDER BY s.assessment_id;