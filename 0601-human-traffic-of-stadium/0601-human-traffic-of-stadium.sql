WITH FilteredSummary AS
(
    SELECT 
        id,
        visit_date,
        people,
        id - ROW_NUMBER () OVER ( ORDER BY id ASC) AS grp
    FROM Stadium
    WHERE people >= 100
)

SELECT 
    id,
    visit_date,
    people
FROM FilteredSummary
WHERE grp IN
    (
        SELECT 
            grp
        FROM FilteredSummary
        GROUP BY grp
        HAVING COUNT(*) >= 3
    )
ORDER BY visit_date ASC;