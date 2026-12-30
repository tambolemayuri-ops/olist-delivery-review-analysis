-- 100 random bad reviews with a written comment, for AI classification
USE olist;

SELECT review_id, review_score, comment_message
FROM reviews
WHERE review_score <= 2
  AND TRIM(comment_message) <> ''
ORDER BY RAND(7)
LIMIT 100;
