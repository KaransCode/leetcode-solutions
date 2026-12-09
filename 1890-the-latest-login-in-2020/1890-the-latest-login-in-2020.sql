WITH latest_login AS
(
    SELECT 
        user_id,
        time_stamp,
        ROW_NUMBER () OVER (PARTITION BY user_id ORDER BY time_stamp DESC) AS recent
    FROM Logins
    WHERE YEAR(time_stamp) = 2020
)

SELECT 
    user_id,
    time_stamp AS last_stamp
FROM latest_login
WHERE recent = 1;