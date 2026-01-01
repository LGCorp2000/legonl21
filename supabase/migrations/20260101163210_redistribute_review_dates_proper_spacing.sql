/*
  # Redistribute Review Dates with Proper Spacing
  
  1. Changes
    - Updates all review dates to have realistic distribution
    - 2-3 reviews per day, with occasional gaps
    - Ends at December 21, 2025
    - Preserves exact display order of reviews
    
  2. Notes
    - Reviews maintain their current order
    - Dates go backwards from December 21, 2025
    - Realistic spacing with some days having no reviews
*/

DO $$
DECLARE
  review_record RECORD;
  review_date TIMESTAMP WITH TIME ZONE := '2025-12-21 20:00:00+00'::timestamptz;
  reviews_today INTEGER := 0;
  reviews_per_day INTEGER;
  skip_days INTEGER;
BEGIN
  -- Loop through all approved reviews in their current display order
  FOR review_record IN (
    SELECT id 
    FROM product_reviews 
    WHERE status = 'approved'
    ORDER BY created_at DESC
  )
  LOOP
    -- Randomly decide how many reviews for this "day" (2-3)
    IF reviews_today = 0 THEN
      reviews_per_day := 2 + (RANDOM() * 2)::INTEGER; -- 2 or 3
    END IF;
    
    -- Update the review with current date and random time
    UPDATE product_reviews
    SET created_at = review_date - (RANDOM() * INTERVAL '12 hours')
    WHERE id = review_record.id;
    
    reviews_today := reviews_today + 1;
    
    -- Move to previous day if we've reached the limit
    IF reviews_today >= reviews_per_day THEN
      reviews_today := 0;
      
      -- Sometimes skip a day (20% chance)
      skip_days := CASE WHEN RANDOM() < 0.2 THEN 2 ELSE 1 END;
      review_date := review_date - (skip_days || ' days')::INTERVAL;
    END IF;
  END LOOP;
END $$;