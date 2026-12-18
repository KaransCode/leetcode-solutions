WITH PositiveCases AS
(
    SELECT
        patient_id,
        MIN(test_date) AS test_date,
        result
    FROM covid_tests
    WHERE result = 'Positive'
    GROUP BY patient_id, result
), 
NegativeCases AS
(
    SELECT 
        C.patient_id,
        MIN(C.test_date) AS last_date,
        C.result
    FROM covid_tests C
    JOIN PositiveCases P 
    ON P.patient_id = C.patient_id
    WHERE C.result = 'Negative'
    AND C.test_date > P.test_date
    GROUP BY C.patient_id, C.result 
)

SELECT 
    P.patient_id,
    T.patient_name,
    T.age,
    DATEDIFF (day, P.test_date, N.last_date) AS recovery_time

FROM PositiveCases P
JOIN NegativeCases N
ON P.patient_id = N.patient_id

JOIN patients T
ON P.patient_id = T.patient_id

ORDER BY recovery_time ASC, T.patient_name ASC;