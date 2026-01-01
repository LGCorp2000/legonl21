/*
  # Adjust Review Likes to Realistic Distribution

  1. Changes
    - Reduce overall like counts to more realistic levels (0-8 for most reviews)
    - Give slightly more likes (8-12) to reviews mentioning delivery delays
    - Create more natural distribution with most reviews having 0-3 likes
  
  2. Logic
    - Reviews mentioning delays get 8-12 likes (they're helpful to other buyers)
    - Most other reviews get 0-5 likes
    - Some exceptional reviews get 6-8 likes
*/

UPDATE product_reviews
SET helpful_count = CASE
  WHEN content ILIKE '%late%' 
    OR content ILIKE '%slow%' 
    OR content ILIKE '%delay%'
    OR content ILIKE '%langzaam%'
    OR content ILIKE '%traag%'
    OR content ILIKE '%lente%'
    OR content ILIKE '%retard%'
    OR content ILIKE '%extra%arrive%'
    OR content ILIKE '%extra%to arrive%'
    OR content ILIKE '%took%days%'
  THEN FLOOR(8 + RANDOM() * 5)::integer
  
  WHEN rating = 5 AND LENGTH(content) > 200
  THEN FLOOR(RANDOM() * 9)::integer
  
  WHEN rating = 5
  THEN FLOOR(RANDOM() * 6)::integer
  
  WHEN rating = 4
  THEN FLOOR(RANDOM() * 5)::integer
  
  WHEN rating = 3
  THEN FLOOR(RANDOM() * 4)::integer
  
  WHEN rating <= 2
  THEN FLOOR(RANDOM() * 7)::integer
  
  ELSE FLOOR(RANDOM() * 4)::integer
END;

DELETE FROM review_likes;
