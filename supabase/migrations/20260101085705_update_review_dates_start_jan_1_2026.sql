/*
  # Update Review Dates to Start from January 1, 2026

  1. Changes
    - Updates all review dates to start from January 1, 2026 for the most recent reviews
    - Distributes reviews backwards in time from that date
    - Maintains realistic time distribution with most reviews in recent months
  
  2. Distribution Pattern
    - Most recent reviews: January 1, 2026 going back
    - Earlier reviews distributed over previous 6 months
    - Creates natural-looking review pattern
*/

DO $$
DECLARE
  review_record RECORD;
  review_index INTEGER := 0;
  total_reviews INTEGER;
  days_offset INTEGER;
BEGIN
  SELECT COUNT(*) INTO total_reviews FROM product_reviews;
  
  FOR review_record IN 
    SELECT id FROM product_reviews ORDER BY created_at DESC
  LOOP
    review_index := review_index + 1;
    
    -- Calculate days to subtract from Jan 1, 2026
    -- More reviews in recent period, fewer as we go back
    IF review_index <= 100 THEN
      -- First 100 reviews: within last 30 days (Dec 2-31, 2025)
      days_offset := FLOOR(RANDOM() * 30);
    ELSIF review_index <= 250 THEN
      -- Next 150 reviews: 1-2 months back (Oct-Nov 2025)
      days_offset := 30 + FLOOR(RANDOM() * 60);
    ELSE
      -- Remaining reviews: 2-6 months back (Jul-Sep 2025)
      days_offset := 90 + FLOOR(RANDOM() * 90);
    END IF;
    
    -- Update the review date
    UPDATE product_reviews
    SET created_at = '2026-01-01 12:00:00'::TIMESTAMP - (days_offset || ' days')::INTERVAL
        - (FLOOR(RANDOM() * 24) || ' hours')::INTERVAL
        - (FLOOR(RANDOM() * 60) || ' minutes')::INTERVAL
    WHERE id = review_record.id;
  END LOOP;
END $$;