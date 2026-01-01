/*
  # Preserve Original Review Display Order
  
  1. Changes
    - Updates review dates to maintain original display order
    - Reviews are ordered by ID (creation sequence)
    - Newest IDs get most recent 2026 dates
    - Maintains the exact same page 1, page 2, etc. ordering as before
    
  2. Details
    - Uses ROW_NUMBER to assign dates based on ID order
    - Spreads reviews from Jan 1, 2026 backwards over time
    - Ensures reviews appear in same sequence as originally created
*/

-- Update review dates to preserve original display order
-- Reviews with higher IDs (created later) get newer dates
WITH ranked_reviews AS (
  SELECT 
    id,
    ROW_NUMBER() OVER (ORDER BY id DESC) as rn,
    (SELECT COUNT(*) FROM product_reviews) as total_count
  FROM product_reviews
)
UPDATE product_reviews
SET created_at = (
  '2026-01-01 12:00:00'::timestamptz - 
  (ranked_reviews.rn - 1) * INTERVAL '1 hour'
)
FROM ranked_reviews
WHERE product_reviews.id = ranked_reviews.id;
