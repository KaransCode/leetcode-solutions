WITH promptSummary AS
(
    SELECT 
        user_id,
        tokens,
        COUNT (user_id) OVER (PARTITION BY user_id) AS nr_prompts,
        ROUND (AVG (1.0 * tokens) OVER (PARTITION BY user_id) , 2) AS avg_tokens
    FROM prompts
)

SELECT 
    DISTINCT
    user_id,
    nr_prompts AS prompt_count,
    avg_tokens
FROM promptSummary
WHERE nr_prompts >= 3
AND   tokens > avg_tokens
ORDER BY avg_tokens DESC, user_id ASC;