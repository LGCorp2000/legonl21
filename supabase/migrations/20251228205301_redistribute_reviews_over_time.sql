/*
  # Redistribute Reviews Over Time
  
  Spreads out 566 reviews over approximately 283 days (going back from today)
  with 1-3 reviews per day to make it look more natural and realistic.
  
  This keeps all existing reviews but redistributes their created_at timestamps.
*/

DO $$
DECLARE
  review_record RECORD;
  current_date_offset INT := 0;
  reviews_today INT := 0;
  max_reviews_per_day INT;
  random_hour INT;
  random_minute INT;
  new_timestamp TIMESTAMPTZ;
BEGIN
  -- Loop through all reviews ordered by ID for consistency
  FOR review_record IN 
    SELECT id FROM product_reviews ORDER BY id
  LOOP
    -- If we've assigned the max reviews for today, move to next day
    IF reviews_today >= max_reviews_per_day THEN
      current_date_offset := current_date_offset + 1;
      reviews_today := 0;
    END IF;
    
    -- Randomly decide max reviews for this day (1-3)
    IF reviews_today = 0 THEN
      max_reviews_per_day := 1 + floor(random() * 3)::INT;
    END IF;
    
    -- Generate random time during business hours (9 AM - 9 PM)
    random_hour := 9 + floor(random() * 12)::INT;
    random_minute := floor(random() * 60)::INT;
    
    -- Calculate new timestamp: current date minus offset days, plus random time
    new_timestamp := (CURRENT_DATE - current_date_offset * INTERVAL '1 day') 
                   + (random_hour * INTERVAL '1 hour') 
                   + (random_minute * INTERVAL '1 minute');
    
    -- Update the review with new timestamp
    UPDATE product_reviews 
    SET created_at = new_timestamp
    WHERE id = review_record.id;
    
    reviews_today := reviews_today + 1;
  END LOOP;
END $$;
