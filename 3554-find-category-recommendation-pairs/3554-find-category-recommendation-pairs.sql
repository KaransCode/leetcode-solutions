WITH UniqueCategory AS
(
    SELECT  DISTINCT
            P.user_id,
            I.category
    FROM ProductPurchases P
    JOIN ProductInfo I
    ON P.product_id = I.product_id
)
, CategoryPairs AS
(
    SELECT 
        U.category AS category1,
        R.category AS category2
        FROM UniqueCategory U
    JOIN UniqueCategory R
    ON U.user_id = R.user_id
    AND U.category < R.category
)
SELECT 
    DISTINCT
    category1,
    category2,
    COUNT (*) AS customer_count
FROM CategoryPairs
GROUP BY category1, category2
HAVING COUNT (*) >= 3
ORDER BY customer_count DESC, category1 , category2;