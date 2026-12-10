SELECT
    book_id,
    title,
    author,
    genre,
    publication_year,
    current_borrowers
FROM
    (

    SELECT 
    -- Library_Books Table
        B.book_id,
        B.title,
        B.author,
        B.genre,
        B.publication_year,
        B.total_copies,
        COUNT(R.book_id) AS current_borrowers
    FROM library_books AS B
    LEFT JOIN borrowing_records AS R
    ON B.book_id = R.book_id
    AND R.return_date IS NULL

    GROUP BY    B.book_id,
                B.title,
                B.author,
                B.genre,
                B.publication_year,
                B.total_copies
    HAVING B.total_copies - COUNT(R.book_id) = 0) AS T

ORDER BY current_borrowers DESC, title ASC ;