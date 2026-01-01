/*
  # Fix Review Dates with Proper Distribution

  1. Changes
    - Updates all review dates starting from December 28, 2025
    - Distributes reviews going backwards in time
    - Each day has 1, 2, or 3 reviews
    - Some days intentionally have 0 reviews for realism

  2. Pattern
    - Randomly assigns 1-3 reviews per active day
    - After each active day, randomly decides whether next day has reviews (70% chance) or is empty (30% chance)
    - Creates varied timestamps throughout each day
*/

DO $$
DECLARE
  review_record RECORD;
  current_date_offset INT := 0;
  reviews_for_this_day INT;
  reviews_placed_today INT := 0;
  random_hours INT;
  random_minutes INT;
  new_date TIMESTAMP WITH TIME ZONE;
  skip_day BOOLEAN;
  all_reviews CURSOR FOR SELECT id FROM product_reviews ORDER BY created_at DESC;
BEGIN
  -- Open cursor
  OPEN all_reviews;
  
  -- Decide how many reviews for first day (Dec 28)
  reviews_for_this_day := FLOOR(RANDOM() * 3) + 1; -- 1, 2, or 3
  
  -- Loop through all reviews
  LOOP
    FETCH all_reviews INTO review_record;
    EXIT WHEN NOT FOUND;
    
    -- If we've placed all reviews for today, move to next day
    IF reviews_placed_today >= reviews_for_this_day THEN
      current_date_offset := current_date_offset + 1;
      reviews_placed_today := 0;
      
      -- Decide if next day should be empty (30% chance)
      skip_day := RANDOM() < 0.3;
      
      IF skip_day THEN
        -- Skip this day, move to next
        current_date_offset := current_date_offset + 1;
      END IF;
      
      -- Decide how many reviews for new day (1, 2, or 3)
      reviews_for_this_day := FLOOR(RANDOM() * 3) + 1;
    END IF;
    
    -- Generate random time for this review (between 8 AM and 10 PM)
    random_hours := FLOOR(RANDOM() * 14) + 8; -- 8-21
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
    reviews_placed_today := reviews_placed_today + 1;
  END LOOP;
  
  CLOSE all_reviews;
END $$;
