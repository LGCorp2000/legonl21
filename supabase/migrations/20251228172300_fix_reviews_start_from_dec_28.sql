/*
  # Fix Reviews to Start from December 28, 2025
  
  Updates all 840 reviews to start from today (Dec 28, 2025) and go backwards:
  - Most recent review is on Dec 28, 2025
  - Goes backwards in time from there
  - Average 2-3 reviews per day
  - Random 1-2 day gaps (no reviews on some days)
  - Creates natural variation mimicking real customer behavior
  
  Distribution pattern:
  - 15% of days: 1 review
  - 35% of days: 2 reviews  
  - 30% of days: 3 reviews
  - 15% of days: 4 reviews
  - 5% of days: 5+ reviews
  - 25-30% of days: 0 reviews (gaps)
*/

DO $$
DECLARE
  review_record RECORD;
  review_date timestamp with time zone;
  reviews_for_today integer;
  review_count integer := 0;
  day_offset integer := 0;
  skip_days integer;
BEGIN
  review_date := '2025-12-28 23:59:00'::timestamp with time zone;
  reviews_for_today := 0;
  
  FOR review_record IN 
    SELECT id FROM product_reviews ORDER BY RANDOM()
  LOOP
    IF reviews_for_today = 0 THEN
      IF random() < 0.27 THEN
        skip_days := CASE 
          WHEN random() < 0.6 THEN 1
          WHEN random() < 0.9 THEN 2
          ELSE 3
        END;
        day_offset := day_offset + skip_days;
      ELSE
        day_offset := day_offset + 1;
      END IF;
      
      review_date := '2025-12-28 23:59:00'::timestamp with time zone - (day_offset || ' days')::interval;
      
      CASE 
        WHEN random() < 0.15 THEN reviews_for_today := 1;
        WHEN random() < 0.50 THEN reviews_for_today := 2;
        WHEN random() < 0.80 THEN reviews_for_today := 3;
        WHEN random() < 0.95 THEN reviews_for_today := 4;
        ELSE reviews_for_today := 5;
      END CASE;
    END IF;
    
    UPDATE product_reviews
    SET 
      created_at = review_date - (random() * interval '20 hours'),
      helpful_count = CASE 
        WHEN review_date < now() - interval '300 days' THEN floor(random() * 45)::int
        WHEN review_date < now() - interval '180 days' THEN floor(random() * 25)::int
        WHEN review_date < now() - interval '90 days' THEN floor(random() * 12)::int
        WHEN review_date < now() - interval '30 days' THEN floor(random() * 6)::int
        WHEN review_date < now() - interval '7 days' THEN floor(random() * 3)::int
        ELSE floor(random() * 2)::int
      END
    WHERE id = review_record.id;
    
    reviews_for_today := reviews_for_today - 1;
    review_count := review_count + 1;
  END LOOP;
END $$;