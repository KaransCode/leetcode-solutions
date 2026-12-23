WITH RatingSummary AS
(
    SELECT
        employee_id,
        rating,
        ROW_NUMBER () OVER (PARTITION BY employee_id ORDER BY review_date DESC) AS recent_reviews
    FROM performance_reviews
), latest_reviews AS
(
    SELECT
        employee_id,
        MAX(CASE WHEN recent_reviews = 3 THEN rating END) AS first_review,
        MAX(CASE WHEN recent_reviews = 2 THEN rating END) AS middle_review,
        MAX(CASE WHEN recent_reviews = 1 THEN rating END) AS last_review
    FROM RatingSummary
    WHERE recent_reviews <= 3
    GROUP BY employee_id
)

SELECT
    P.employee_id,
    E.name,
    (P.last_review - P.first_review) AS improvement_score
FROM latest_reviews P
JOIN employees E
ON P.employee_id = E.employee_id
WHERE P.first_review < P.middle_review 
AND P.middle_review < P.last_review
ORDER BY improvement_score DESC, E.name ASC;