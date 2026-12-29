WITH FreeTrial AS
(
    SELECT 
        user_id,
        ROUND(AVG (1.0 * activity_duration),2) AS trial_avg_duration
    FROM UserActivity
    WHERE activity_type = 'free_trial'
    GROUP BY user_id
), PaidActivity AS
(
    SELECT 
        user_id,
        ROUND(AVG(1.0 * activity_duration),2) AS paid_avg_duration
    FROM UserActivity
    WHERE activity_type = 'paid'
    GROUP BY user_id
)
SELECT 
    F.user_id,
    F.trial_avg_duration,
    P.paid_avg_duration
FROM FreeTrial F
JOIN PaidActivity P
ON F.user_id = P.user_id
ORDER BY F.user_id ASC;