SELECT 
    employee_id
FROM 
    (
    SELECT
        E.employee_id AS employee_id
    FROM Employees AS E
    LEFT JOIN Salaries AS S
    ON E.employee_id = S.employee_id
    WHERE S.employee_id IS NULL

    UNION

    SELECT 
        S.employee_id
    FROM Salaries AS S 
    LEFT JOIN Employees AS E
    ON E.employee_id = S.employee_id
    WHERE E.employee_id IS NULL) T
ORDER BY employee_id ASC;