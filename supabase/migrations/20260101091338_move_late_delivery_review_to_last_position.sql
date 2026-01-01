/*
  # Move Late Delivery Review to Last Position on Page 1

  1. Purpose
    - Reorder page 1 reviews to place the negative late delivery review at the end
    - This provides a better user experience by showing positive reviews first

  2. Changes
    - Move late delivery review (2 stars) from position 3 to position 9
    - Shift reviews at positions 4-9 up by one position each

  3. Timestamp Adjustments
    - Late delivery review: moves to 04:00 (last position)
    - Other reviews: shift timestamps to fill the gap
*/

-- Update late delivery review to position 9 (last on page 1)
UPDATE product_reviews
SET created_at = '2026-01-01 04:00:00+00'
WHERE id = 'd1d56580-4bfb-482e-a1a6-7f31cdd15931';

-- Shift mancave review up to position 3
UPDATE product_reviews
SET created_at = '2026-01-01 10:00:00+00'
WHERE id = 'cbd82c0b-8722-4050-bda5-2925780d1e25';

-- Shift Excellent achat review up to position 4
UPDATE product_reviews
SET created_at = '2026-01-01 09:00:00+00'
WHERE id = 'c9fd29cf-bf5f-4b8b-8df2-8f6de0e0670d';

-- Shift slower shipping review up to position 5
UPDATE product_reviews
SET created_at = '2026-01-01 08:00:00+00'
WHERE id = 'bfa4bcd3-29a3-4636-8f89-e96c99759a64';

-- Shift happy daughter review up to position 6
UPDATE product_reviews
SET created_at = '2026-01-01 07:00:00+00'
WHERE id = 'bf06a6c7-0ed6-4b30-8a9f-9a7d41e0430f';

-- Shift bubble wrap review up to position 7
UPDATE product_reviews
SET created_at = '2026-01-01 06:00:00+00'
WHERE id = 'b96e6937-327f-4fe7-aa37-1555adb39ead';

-- Shift top ware review up to position 8
UPDATE product_reviews
SET created_at = '2026-01-01 05:00:00+00'
WHERE id = 'b6a9e3b6-9804-4764-b325-08b529b31a7e';
