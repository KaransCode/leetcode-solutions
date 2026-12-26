WITH ProductSummary AS
(
SELECT 
    P.product_id AS product1_id,
    R.product_id AS product2_id,
    COUNT (*) AS customer_count
FROM ProductPurchases P
INNER JOIN ProductPurchases R
ON P.user_id = R.user_id
WHERE P.product_id < R.product_id
GROUP BY P.product_id, R.product_id
HAVING COUNT (*) >= 3
)
SELECT 
    T.product1_id,
    T.product2_id,
    I.category AS product1_category,
    K.category AS product2_category,
    T.customer_count
FROM ProductSummary T

JOIN ProductInfo I
ON T.product1_id = I.product_id

JOIN ProductInfo K
ON T.product2_id = K.product_id

ORDER BY T.customer_count DESC, T.product1_id ASC, T.product2_id ASC;