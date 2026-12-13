WITH WeeklyMeetingSummary AS
(
SELECT
    employee_id,
    DATEADD( DAY, -DATEDIFF(DAY, 0, meeting_date) % 7, meeting_date ) AS Meetingweek,
    SUM (duration_hours) as meetingduration
FROM Meetings
GROUP BY employee_id, DATEADD( DAY, -DATEDIFF(DAY, 0, meeting_date) % 7, meeting_date ))

SELECT 
    E.employee_id,
    E.employee_name,
    E.department,
    COUNT (*) AS meeting_heavy_weeks

FROM Employees E
JOIN WeeklyMeetingSummary W
ON E.employee_id = W.employee_id

WHERE W.meetingduration > 20 
GROUP BY E.employee_id, E.employee_name, E.department
HAVING COUNT(*) >= 2
ORDER BY meeting_heavy_weeks DESC, 
         employee_name ASC;