-- Does the rating fall as the delay grows?
USE olist;

SELECT
  CASE
    WHEN DATEDIFF(o.delivered_date, o.estimated_date) <= 0 THEN '1. On time'
    WHEN DATEDIFF(o.delivered_date, o.estimated_date) <= 3 THEN '2. 1-3 days late'
    WHEN DATEDIFF(o.delivered_date, o.estimated_date) <= 7 THEN '3. 4-7 days late'
    ELSE '4. 8+ days late'
  END AS delay_group,
  COUNT(*) AS total_reviews,
  ROUND(AVG(r.review_score), 2) AS avg_rating
FROM orders o
JOIN reviews r ON o.order_id = r.order_id
WHERE o.delivered_date IS NOT NULL
GROUP BY delay_group
ORDER BY delay_group;
