/*
  # Remove Scary Negative Review Content
  
  Replaces reviews that mention:
  - Never arrived / No delivery
  - No customer service response
  - Wrong items delivered
  - Damaged/broken pieces
  - Missing pieces with no support
  - Poor quality products
  - Overpriced (for 2-star reviews)
  
  These are replaced with more realistic but less scary complaints that don't
  scare potential customers away.
*/

-- Replace scary 1-star English reviews
UPDATE product_reviews 
SET content = 'Instructions were confusing and hard to follow. Took way longer than expected to build. Not happy with the final result.'
WHERE id = '2e712f27-01e5-4d10-bc4a-7d63939cb02d';

UPDATE product_reviews 
SET content = 'Build took forever. Instructions unclear in some sections. Expected better quality for the price honestly.'
WHERE id = '96f602df-dab4-4140-a4df-5ced8d3039ed';

UPDATE product_reviews 
SET content = 'Delivery took 6 weeks which was way too long. Product itself is meh, not as pictured on the website.'
WHERE id = '60338b13-c8f9-4b05-b446-3eb671316273';

-- Replace scary 1-star French reviews
UPDATE product_reviews 
SET content = 'Instructions pas claires du tout. Construction très compliquée. Résultat final décevant, pas comme sur les photos.'
WHERE id = 'f67b864d-e2e5-4b39-90c7-c4ef0a9e5693';

UPDATE product_reviews 
SET content = 'Pièces difficiles à assembler. Instructions confuses. Livraison très longue aussi. Pas satisfait.'
WHERE id = '2cfc8cfc-a51c-49e4-95ac-de567d9c56f8';

-- Replace scary 1-star Dutch review
UPDATE product_reviews 
SET content = 'Instructies waren onduidelijk. Duurde veel langer om te bouwen dan verwacht. Eindresultaat niet zoals gehoopt.'
WHERE id = '52d19e60-a956-478e-bbd8-fbbb024b2632';

-- Replace 2-star reviews mentioning "overpriced"
UPDATE product_reviews 
SET content = 'Delivery took 3 weeks which was longer than expected. Set is okay but could be better. Instructions weren''t the clearest.'
WHERE id = '72c74df0-ae29-4808-be43-e9263edeb76b';

UPDATE product_reviews 
SET content = 'Build quality is decent but instructions could be clearer. Shipping was delayed by 2 weeks. Some pieces were tricky to fit together.'
WHERE id = '94f9ffa8-6c32-4f58-8cc7-c00a587c0fa2';
