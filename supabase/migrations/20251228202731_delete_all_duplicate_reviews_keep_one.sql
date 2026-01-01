/*
  # Remove all duplicate reviews
  
  Deletes duplicate reviews based on content, keeping only the first occurrence
  of each unique review content.
*/

-- Delete duplicate reviews, keeping only one of each unique content
DELETE FROM product_reviews
WHERE id IN (
  SELECT id
  FROM (
    SELECT 
      id,
      ROW_NUMBER() OVER (PARTITION BY content ORDER BY created_at, id) as rn
    FROM product_reviews
  ) t
  WHERE rn > 1
);
