/*
  # Replace All Scary One-Star Reviews
  
  Removes all mentions of:
  - Never arrived / No delivery
  - No customer service response
  - Wrong items delivered
  - Damaged/broken/missing pieces
  - Poor quality products
  
  Replaces with realistic but less scary complaints about:
  - Very long delivery times (but arrived)
  - Confusing instructions
  - Product not matching expectations
  - Difficult/frustrating build process
  - Disappointing final result
*/

-- French scary reviews replacement
UPDATE product_reviews 
SET content = 'Instructions vraiment pas claires. Construction très frustrante. Le résultat final ne ressemble pas aux photos du site.'
WHERE id = '473ab6a0-b5fd-4cbc-bc6c-499da5a4e444';

UPDATE product_reviews 
SET content = 'Livraison très longue (7 semaines). Instructions confuses. Le produit ne correspond pas vraiment à la description.'
WHERE id = '6245a34c-f497-42ac-b1e5-1c782a3eaf81';

UPDATE product_reviews 
SET content = 'Livraison après 5 semaines au lieu de 2 promises. Instructions difficiles à comprendre. Résultat décevant.'
WHERE id = '7107868e-9b55-456e-9d64-1cd8ce1d84b0';

UPDATE product_reviews 
SET content = 'Instructions vraiment mal expliquées. Construction laborieuse. Plusieurs pièces difficiles à assembler correctement.'
WHERE id = '7caf3e1e-e575-4d9d-af35-72b8fe01f35c';

UPDATE product_reviews 
SET content = 'Livraison 6 semaines, beaucoup trop long. Le produit ne ressemble pas aux images. Très déçu.'
WHERE id = 'cd5a83af-71a7-4504-8da0-6da2fc4b358b';

UPDATE product_reviews 
SET content = 'Livraison pris 6 semaines. Instructions peu claires. Le résultat final est décevant, pas comme attendu.'
WHERE id = 'd4912db9-6059-4301-a781-c740831ff432';

UPDATE product_reviews 
SET content = 'Instructions incompréhensibles. Plusieurs pièces très difficiles à assembler. Livraison 4 semaines au lieu de 5 jours.'
WHERE id = 'e64c0590-a665-4ed0-a9ef-c4f5b8858f31';

UPDATE product_reviews 
SET content = 'Livraison après 5 semaines. Produit ne correspond pas à la description en ligne. Construction compliquée.'
WHERE id = 'fd835570-50d8-4c6c-9be2-e89df7303dac';

-- French review that mentions wrong item
UPDATE product_reviews 
SET content = 'Instructions très confuses. Construction prit le double du temps annoncé. Résultat pas à la hauteur.'
WHERE id IN (
  SELECT id FROM product_reviews 
  WHERE rating = 1 AND language = 'fr'
  AND content ILIKE '%mauvais set%'
  LIMIT 1
);

-- Dutch scary reviews replacement
UPDATE product_reviews 
SET content = 'Levering 6 weken in plaats van 2 zoals beloofd. Instructies onduidelijk. Product valt tegen.'
WHERE id = '47068880-1850-4be1-8ccc-ac5a48ea0982';

UPDATE product_reviews 
SET content = 'Instructies waren erg verwarrend. Bouwen duurde veel te lang. Eindresultaat stelt teleur.'
WHERE id = '4daced9f-2d71-47a8-8bf1-723b7b45ea51';

UPDATE product_reviews 
SET content = 'Levering 6 weken te laat. Product komt niet overeen met beschrijving. Instructies onduidelijk.'
WHERE id = '8963b9f7-d429-4bfc-9d76-450fa3da18b9';

UPDATE product_reviews 
SET content = 'Instructies moeilijk te volgen. Onderdelen passen niet makkelijk in elkaar. Levering 4 weken vertraagd.'
WHERE id = '9f6556d1-a85e-463d-9d19-fa4bb64d6bd0';

UPDATE product_reviews 
SET content = 'Levering duurde 5 weken. Instructies waren onduidelijk. Eindresultaat valt tegen, niet zoals op foto.'
WHERE id = 'c9df5a52-560e-4b74-8bd4-08e6d8d6275f';
