SELECT 
    T.request_at AS Day,
    ROUND (
        AVG(
            CASE    
                WHEN status IN ('cancelled_by_driver','cancelled_by_client') THEN 1.0
                ELSE 0.0
            END
        ), 2) AS [Cancellation Rate]

FROM Trips T
JOIN Users U

ON T.client_id = U.users_id 

JOIN Users D
ON T.driver_id = D.users_id 

WHERE
U.banned = 'No' AND D.banned = 'No'
AND T.request_at BETWEEN '2013-10-01' AND '2013-10-03'

GROUP BY request_at
ORDER BY request_at