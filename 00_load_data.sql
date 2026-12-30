-- Load Olist orders and reviews into MySQL 8.0
-- Copy both CSV files into the secure_file_priv folder first
CREATE DATABASE IF NOT EXISTS olist;
USE olist;

DROP TABLE IF EXISTS orders;
CREATE TABLE orders (
  order_id VARCHAR(50),
  customer_id VARCHAR(50),
  order_status VARCHAR(20),
  purchase_date DATETIME,
  approved_date DATETIME,
  carrier_date DATETIME,
  delivered_date DATETIME,
  estimated_date DATETIME
);

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/olist_orders_dataset.csv'
INTO TABLE orders
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' ENCLOSED BY '"' ESCAPED BY ''
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(order_id, customer_id, order_status, @a, @b, @c, @d, @e)
SET purchase_date = NULLIF(@a,''),
    approved_date = NULLIF(@b,''),
    carrier_date = NULLIF(@c,''),
    delivered_date = NULLIF(@d,''),
    estimated_date = NULLIF(TRIM(TRAILING '\r' FROM @e),'');

DROP TABLE IF EXISTS reviews;
CREATE TABLE reviews (
  review_id VARCHAR(50),
  order_id VARCHAR(50),
  review_score INT,
  comment_title TEXT,
  comment_message TEXT,
  creation_date DATETIME,
  answer_date DATETIME
);

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/olist_order_reviews_dataset.csv'
INTO TABLE reviews
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' ENCLOSED BY '"' ESCAPED BY ''
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(review_id, order_id, review_score, comment_title, comment_message, @a, @b)
SET creation_date = NULLIF(@a,''),
    answer_date = NULLIF(TRIM(TRAILING '\r' FROM @b),'');

SELECT COUNT(*) FROM orders;   -- expected 99441
SELECT COUNT(*) FROM reviews;  -- expected 99224
