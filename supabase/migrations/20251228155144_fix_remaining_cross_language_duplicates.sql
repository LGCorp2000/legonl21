/*
  # Fix Remaining Cross-Language Duplicate Titles
  
  A few titles appear in multiple languages. This migration makes them unique.
  
  ## Duplicates Fixed
  - "Excellent!" (EN/FR)
  - "Happy" (EN/NL)
  - "Passable" (EN/FR)
  - "Perfect" (EN/NL)
  - "Super set" (FR/NL)
  - "Super!" (DE/FR)
*/

-- Fix French "Excellent!" -> "Excellente qualité"
UPDATE product_reviews 
SET title = 'Excellente qualité' 
WHERE id = '67894518-d5b2-47c0-82d3-6ecbe59633ae';

-- Fix NL "Happy" -> "Blije aankoop"  
UPDATE product_reviews 
SET title = 'Blije aankoop' 
WHERE id = 'ed397923-0e23-48fd-bec6-643d27a4cbf7';

-- Fix FR "Passable" -> "Correct dans l''ensemble"
UPDATE product_reviews 
SET title = 'Correct dans l''ensemble' 
WHERE id = '66bf4c11-8cde-45ce-9a00-7bf949eae090';

-- Fix NL "Perfect" -> "Helemaal perfect"
UPDATE product_reviews 
SET title = 'Helemaal perfect' 
WHERE id = '7cecdaf0-8b8b-4f54-994b-bc900bea1a53';

-- Fix NL "Super set" -> "Gave set"
UPDATE product_reviews 
SET title = 'Fantastische set' 
WHERE id = '850c3dc6-7649-405a-a6c0-acc47814fc24';

-- Fix FR "Super!" -> "Génial!"
UPDATE product_reviews 
SET title = 'Génial!' 
WHERE id = '965f858a-fd0b-43c1-b3f2-eb71551151d3';
