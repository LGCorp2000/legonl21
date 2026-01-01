/*
  # Update Review Dates to Realistic Distribution

  1. Changes
    - Updates all review dates to start from December 28, 2025
    - Distributes reviews backwards in time with 0-3 reviews per day
    - Creates a more natural, realistic pattern
    - Some days will have 0 reviews for authenticity

  2. Distribution Pattern
    - Randomly assigns 0-3 reviews per day
    - Goes back approximately 12 months
    - Creates varied timestamps throughout each day
*/

DO $$
DECLARE
  review_record RECORD;
  current_date_offset INT := 0;
  reviews_today INT := 0;
  max_reviews_per_day INT;
  random_hours INT;
  random_minutes INT;
  new_date TIMESTAMP WITH TIME ZONE;
BEGIN
  -- Loop through all reviews ordered by created_at
  FOR review_record IN 
    SELECT id FROM product_reviews ORDER BY created_at DESC
  LOOP
    -- Decide how many reviews for this day (0-3)
    IF reviews_today = 0 THEN
      max_reviews_per_day := FLOOR(RANDOM() * 4); -- 0, 1, 2, or 3
      
      -- If 0, skip this day
      IF max_reviews_per_day = 0 THEN
        current_date_offset := current_date_offset + 1;
        max_reviews_per_day := FLOOR(RANDOM() * 3) + 1; -- 1, 2, or 3 for next day
      END IF;
    END IF;
    
    -- Generate random time for this review
    random_hours := FLOOR(RANDOM() * 24);
    random_minutes := FLOOR(RANDOM() * 60);
    
    -- Calculate new date (starting from Dec 28, 2025 going backwards)
    new_date := TIMESTAMP '2025-12-28 00:00:00+00' - 
                (current_date_offset || ' days')::INTERVAL +
                (random_hours || ' hours')::INTERVAL +
                (random_minutes || ' minutes')::INTERVAL;
    
    -- Update the review
    UPDATE product_reviews
    SET created_at = new_date
    WHERE id = review_record.id;
    
    -- Increment counter
    reviews_today := reviews_today + 1;
    
    -- Move to next day if we've reached max for today
    IF reviews_today >= max_reviews_per_day THEN
      current_date_offset := current_date_offset + 1;
      reviews_today := 0;
    END IF;
  END LOOP;
END $$;
