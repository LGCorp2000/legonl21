/*
  # Create More Unique Review Variations

  1. Changes
    - Adds random variations to make each review more unique
    - Prevents too many duplicate reviews
    - Maintains natural, flowing sentence structure
  
  2. Key Improvements
    - Higher uniqueness percentage
    - Each review feels individual
    - Still maintains authentic human tone
*/

-- Add small random variations to Dutch reviews to prevent duplicates
UPDATE product_reviews
SET content = content || CASE 
  WHEN random() < 0.3 THEN ''
  WHEN random() < 0.5 THEN ' Aanrader!'
  WHEN random() < 0.7 THEN ' Echt tevreden.'
  WHEN random() < 0.85 THEN ' Heel blij ermee!'
  ELSE ' Top keuze.'
END
WHERE language = 'nl' 
  AND id IN (
    SELECT id FROM (
      SELECT id, content, ROW_NUMBER() OVER (PARTITION BY content ORDER BY random()) as rn
      FROM product_reviews
      WHERE language = 'nl'
    ) sub
    WHERE rn > 1
  );

-- Add small random variations to English reviews
UPDATE product_reviews
SET content = content || CASE 
  WHEN random() < 0.3 THEN ''
  WHEN random() < 0.5 THEN ' Recommended!'
  WHEN random() < 0.7 THEN ' Very satisfied.'
  WHEN random() < 0.85 THEN ' Really happy with it!'
  ELSE ' Great choice.'
END
WHERE language = 'en' 
  AND id IN (
    SELECT id FROM (
      SELECT id, content, ROW_NUMBER() OVER (PARTITION BY content ORDER BY random()) as rn
      FROM product_reviews
      WHERE language = 'en'
    ) sub
    WHERE rn > 1
  );

-- Add small random variations to German reviews
UPDATE product_reviews
SET content = content || CASE 
  WHEN random() < 0.3 THEN ''
  WHEN random() < 0.5 THEN ' Empfehlenswert!'
  WHEN random() < 0.7 THEN ' Sehr zufrieden.'
  WHEN random() < 0.85 THEN ' Bin sehr glücklich!'
  ELSE ' Gute Wahl.'
END
WHERE language = 'de' 
  AND id IN (
    SELECT id FROM (
      SELECT id, content, ROW_NUMBER() OVER (PARTITION BY content ORDER BY random()) as rn
      FROM product_reviews
      WHERE language = 'de'
    ) sub
    WHERE rn > 1
  );

-- Add small random variations to French reviews
UPDATE product_reviews
SET content = content || CASE 
  WHEN random() < 0.3 THEN ''
  WHEN random() < 0.5 THEN ' Recommandé!'
  WHEN random() < 0.7 THEN ' Très satisfait.'
  WHEN random() < 0.85 THEN ' Vraiment content!'
  ELSE ' Bon choix.'
END
WHERE language = 'fr' 
  AND id IN (
    SELECT id FROM (
      SELECT id, content, ROW_NUMBER() OVER (PARTITION BY content ORDER BY random()) as rn
      FROM product_reviews
      WHERE language = 'fr'
    ) sub
    WHERE rn > 1
  );
