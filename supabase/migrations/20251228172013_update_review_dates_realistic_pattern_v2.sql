/*
  # Update Review Dates with Realistic Pattern
  
  Updates all 840 reviews to have realistic date distribution:
  - Reviews start from today (2025-12-28) and go backwards
  - Average 2-3 reviews per day
  - Some days have 0 reviews (1-2 day gaps randomly)
  - Some days have 1 review
  - Most days have 2-3 reviews
  - Occasionally 4-5 reviews on busy days
  - Spreads across approximately 12-14 months
  
  Pattern creates natural variation that mimics real customer behavior.
*/

DO $$
DECLARE
  all_reviews RECORD;
  review_date timestamp with time zone;
  reviews_today integer;
  days_since_last integer;
  review_counter integer := 0;
  total_reviews integer;
  day_offset integer := 0;
  rand_val float;
BEGIN
  SELECT COUNT(*) INTO total_reviews FROM product_reviews;
  
  review_date := '2025-12-28 23:45:00'::timestamp with time zone;
  
  FOR all_reviews IN 
    SELECT id FROM product_reviews ORDER BY RANDOM()
  LOOP
    review_counter := review_counter + 1;
    
    IF review_counter = 1 THEN
      reviews_today := 0;
    END IF;
    
    IF reviews_today = 0 THEN
      rand_val := random();
      IF rand_val < 0.15 THEN
        reviews_today := 1;
      ELSIF rand_val < 0.50 THEN
        reviews_today := 2;
      ELSIF rand_val < 0.80 THEN
        reviews_today := 3;
      ELSIF rand_val < 0.95 THEN
        reviews_today := 4;
      ELSE
        reviews_today := 5;
      END IF;
      
      IF random() < 0.25 THEN
        days_since_last := 2;
      ELSIF random() < 0.15 THEN
        days_since_last := 3;
      ELSE
        days_since_last := 1;
      END IF;
      
      day_offset := day_offset + days_since_last;
      review_date := '2025-12-28 23:45:00'::timestamp with time zone - (day_offset || ' days')::interval;
    END IF;
    
    UPDATE product_reviews
    SET 
      created_at = review_date - (random() * interval '18 hours'),
      helpful_count = CASE 
        WHEN review_date < now() - interval '300 days' THEN floor(random() * 45)::int
        WHEN review_date < now() - interval '180 days' THEN floor(random() * 25)::int
        WHEN review_date < now() - interval '90 days' THEN floor(random() * 12)::int
        WHEN review_date < now() - interval '30 days' THEN floor(random() * 6)::int
        WHEN review_date < now() - interval '7 days' THEN floor(random() * 3)::int
        ELSE floor(random() * 2)::int
      END
    WHERE id = all_reviews.id;
    
    reviews_today := reviews_today - 1;
  END LOOP;
END $$;