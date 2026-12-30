-- Do late deliveries get lower ratings?
USE olist;

SELECT
  CASE WHEN DATE(o.delivered_date) > DATE(o.estimated_date)
       THEN 'Late' ELSE 'On time' END AS delivery_status,
  COUNT(*) AS total_reviews,
  ROUND(AVG(r.review_score), 2) AS avg_rating
FROM orders o
JOIN reviews r ON o.order_id = r.order_id
WHERE o.delivered_date IS NOT NULL
GROUP BY delivery_status;
