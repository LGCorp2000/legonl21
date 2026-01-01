/*
  # Update all review dates to recent period
  
  Updates all existing reviews to have realistic dates concentrated in the last 7 days,
  with a natural distribution pattern.
*/

-- Update all reviews to have dates from the last 7 days
-- Distribute them realistically with more recent reviews
WITH numbered_reviews AS (
  SELECT 
    id,
    ROW_NUMBER() OVER (ORDER BY created_at DESC, id) as rn,
    (SELECT COUNT(*) FROM product_reviews) as total
  FROM product_reviews
)
UPDATE product_reviews pr
SET created_at = (
  TIMESTAMP '2025-12-28 20:00:00+00' - 
  (INTERVAL '1 day' * FLOOR((nr.rn - 1) * 7.0 / GREATEST(nr.total, 1))) -
  (INTERVAL '1 hour' * FLOOR(RANDOM() * 12)) -
  (INTERVAL '1 minute' * FLOOR(RANDOM() * 60))
)
FROM numbered_reviews nr
WHERE pr.id = nr.id;
