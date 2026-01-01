/*
  # Swap Page 1 Reviews with Featured Reviews

  1. Purpose
    - Move 9 specific featured reviews to page 1 (most recent position)
    - Move current page 1 reviews to the positions where featured reviews were

  2. Changes
    - Swap created_at timestamps between two sets of reviews
    - Featured reviews get Jan 1, 2026 timestamps (page 1)
    - Current page 1 reviews get Dec 29-31, 2025 timestamps (moved back)

  3. Reviews Being Promoted to Page 1
    - Dutch review about architecture set and White House
    - French review about daughter building set
    - Dutch review about mancave display
    - French "Excellent achat" review
    - Dutch review about slower shipping
    - German review about daughter being happy
    - Dutch review about bubble wrap packaging
    - German "top ware" review
    - English review about 2 week late delivery
*/

-- Store current page 1 timestamps temporarily
CREATE TEMP TABLE temp_timestamps AS
SELECT 
  id,
  created_at,
  ROW_NUMBER() OVER (ORDER BY created_at DESC) as rn
FROM product_reviews
WHERE id IN (
  'fae6ab77-9cad-4395-8ca4-cc412dda4d49',
  'f8ee74b1-4f3e-43da-9b65-fddf8e22b5c9',
  'f777aceb-728c-41e7-9997-be50563aefef',
  'f37b50b0-b070-4b74-83dc-0dfd46d677a6',
  'f33dc207-e842-49a0-b15a-f2dff6b715b9',
  'f1e28f5c-c93c-4678-a2cf-7fb429e16938',
  'f1107c8c-2123-46f1-8b26-95aba21fdcf1',
  'ec3d4d2a-2548-4103-a842-6d366b695f5e',
  'ebc2397f-c34e-4496-9459-bf13b350c1b5'
);

-- Store featured reviews timestamps
CREATE TEMP TABLE temp_featured_timestamps AS
SELECT 
  id,
  created_at,
  ROW_NUMBER() OVER (ORDER BY created_at DESC) as rn
FROM product_reviews
WHERE id IN (
  'df1ffb70-04d5-4011-b076-33f0e4299f3a',
  'd9463cd9-302c-44c5-a820-662bbe037095',
  'd1d56580-4bfb-482e-a1a6-7f31cdd15931',
  'cbd82c0b-8722-4050-bda5-2925780d1e25',
  'c9fd29cf-bf5f-4b8b-8df2-8f6de0e0670d',
  'bfa4bcd3-29a3-4636-8f89-e96c99759a64',
  'bf06a6c7-0ed6-4b30-8a9f-9a7d41e0430f',
  'b96e6937-327f-4fe7-aa37-1555adb39ead',
  'b6a9e3b6-9804-4764-b325-08b529b31a7e'
);

-- Update featured reviews to have page 1 timestamps (Jan 1, 2026)
UPDATE product_reviews pr
SET created_at = tt.created_at
FROM temp_timestamps tt,
     (SELECT id, ROW_NUMBER() OVER (ORDER BY created_at DESC) as rn FROM product_reviews WHERE id IN (
       'df1ffb70-04d5-4011-b076-33f0e4299f3a',
       'd9463cd9-302c-44c5-a820-662bbe037095',
       'd1d56580-4bfb-482e-a1a6-7f31cdd15931',
       'cbd82c0b-8722-4050-bda5-2925780d1e25',
       'c9fd29cf-bf5f-4b8b-8df2-8f6de0e0670d',
       'bfa4bcd3-29a3-4636-8f89-e96c99759a64',
       'bf06a6c7-0ed6-4b30-8a9f-9a7d41e0430f',
       'b96e6937-327f-4fe7-aa37-1555adb39ead',
       'b6a9e3b6-9804-4764-b325-08b529b31a7e'
     )) featured
WHERE pr.id = featured.id AND tt.rn = featured.rn;

-- Update old page 1 reviews to have featured review timestamps (Dec 29-31, 2025)
UPDATE product_reviews pr
SET created_at = tft.created_at
FROM temp_featured_timestamps tft,
     (SELECT id, ROW_NUMBER() OVER (ORDER BY created_at DESC) as rn FROM product_reviews WHERE id IN (
       'fae6ab77-9cad-4395-8ca4-cc412dda4d49',
       'f8ee74b1-4f3e-43da-9b65-fddf8e22b5c9',
       'f777aceb-728c-41e7-9997-be50563aefef',
       'f37b50b0-b070-4b74-83dc-0dfd46d677a6',
       'f33dc207-e842-49a0-b15a-f2dff6b715b9',
       'f1e28f5c-c93c-4678-a2cf-7fb429e16938',
       'f1107c8c-2123-46f1-8b26-95aba21fdcf1',
       'ec3d4d2a-2548-4103-a842-6d366b695f5e',
       'ebc2397f-c34e-4496-9459-bf13b350c1b5'
     )) old_page1
WHERE pr.id = old_page1.id AND tft.rn = old_page1.rn;

-- Clean up temp tables
DROP TABLE temp_timestamps;
DROP TABLE temp_featured_timestamps;
