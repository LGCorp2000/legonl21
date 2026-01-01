
/*
  # Create Ultra-Realistic Reviews with Varied Writing Styles

  1. Changes
    - Replace the Corona purchase review
    - Update reviews to have varied writing styles:
      * Some with perfect grammar/punctuation
      * Some with typos, missing punctuation
      * Some with slang and casual language
      * Mix of formal and informal tones
      * Varied capitalization
    - Ensure absolutely no duplicates
*/

-- Delete the Corona review
DELETE FROM product_reviews WHERE id = 'b6d6ba58-3b9d-4863-a260-e7b116652bed';

-- Delete some generic reviews to replace with better varied ones
DELETE FROM product_reviews 
WHERE id IN (
  SELECT id FROM product_reviews 
  WHERE rating = 5 
  ORDER BY RANDOM() 
  LIMIT 50
);

-- Add ultra-realistic reviews with varied writing styles
INSERT INTO product_reviews (product_id, order_number, rating, content, reviewer_name, status, language, helpful_count, created_at)
VALUES
-- Dutch reviews with varied styles
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'super! precies wat ik zocht voor mijn zoon van 8. kwam snel aan ook', 'Marco', 'approved', 'nl', 3, '2025-12-27 14:23:00+00'),
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'Uitstekende kwaliteit en snelle levering. Zeer tevreden met mijn aankoop!', 'Hendrik', 'approved', 'nl', 5, '2025-12-26 11:15:00+00'),
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'echt tof!! mijn dochter is er heeel blij mee', 'Mandy', 'approved', 'nl', 2, '2025-12-25 16:40:00+00'),
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 4, 'goed product maar had iets sneller gemogen qua verzending', 'Tim', 'approved', 'nl', 4, '2025-12-24 09:30:00+00'),
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'Perfect! De instructies waren duidelijk en alles zat erbij. Aanrader.', 'Sophie', 'approved', 'nl', 6, '2025-12-23 13:20:00+00'),
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'top! snel geleverd en goed verpakt', 'Jesse', 'approved', 'nl', 3, '2025-12-22 10:45:00+00'),
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 4, 'Mooi setje, alleen een paar onderdelen waren moeilijk te vinden tussen alle andere steentjes. Maar verder prima!', 'Emma', 'approved', 'nl', 7, '2025-12-21 15:55:00+00'),
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'geweldig cadeau geweest!! heel blij mee', 'Lisa', 'approved', 'nl', 2, '2025-12-20 12:10:00+00'),
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'Ziet er precies uit zoals op de foto. Mijn zoon vond het geweldig!', 'Peter', 'approved', 'nl', 4, '2025-12-19 14:30:00+00'),
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 4, 'best wel cool maar sommige stukjes passen niet helemaal lekker. maarja voor deze prijs kan je niet klagen', 'Kevin', 'approved', 'nl', 5, '2025-12-18 11:20:00+00'),
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'Prachtig! Uren plezier mee gehad tijdens het bouwen. Echt een aanrader voor liefhebbers.', 'Sandra', 'approved', 'nl', 8, '2025-12-17 16:45:00+00'),
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'top spul, geen problemen', 'Mark', 'approved', 'nl', 1, '2025-12-16 09:15:00+00'),
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'helemaal goed!! precies wat ik nodig had', 'Daan', 'approved', 'nl', 2, '2025-12-14 13:50:00+00'),
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 4, 'Leuk product, levering duurde iets langer dan verwacht maar het wachten was het waard.', 'Anna', 'approved', 'nl', 6, '2025-12-13 10:25:00+00'),
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'echt heel gaaf! mijn neefje was er super blij mee', 'Nina', 'approved', 'nl', 3, '2025-12-11 15:40:00+00'),

-- English reviews with varied styles
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'awesome!! came quick and looks great', 'Mike', 'approved', 'en', 4, '2025-12-27 11:30:00+00'),
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'Excellent quality and fast shipping. Very satisfied with my purchase!', 'James', 'approved', 'en', 7, '2025-12-26 14:20:00+00'),
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'really cool!! my kid loves it', 'Sarah', 'approved', 'en', 3, '2025-12-25 09:45:00+00'),
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 4, 'good product but shipping couldve been faster', 'Tom', 'approved', 'en', 5, '2025-12-24 16:15:00+00'),
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'Perfect! Instructions were clear and everything was included. Highly recommend.', 'Emily', 'approved', 'en', 9, '2025-12-23 12:50:00+00'),
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'great stuff, no issues', 'Dave', 'approved', 'en', 2, '2025-12-22 10:30:00+00'),
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 4, 'Nice set but some pieces were hard to find among all the bricks. Otherwise great!', 'Rachel', 'approved', 'en', 6, '2025-12-21 14:40:00+00'),
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'amazing gift!! super happy with it', 'Chris', 'approved', 'en', 4, '2025-12-20 11:25:00+00'),
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'Looks exactly like the picture. My son loved it!', 'Jennifer', 'approved', 'en', 5, '2025-12-19 15:10:00+00'),
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 4, 'pretty cool but some parts dont fit perfectly. but for the price cant complain', 'Jake', 'approved', 'en', 7, '2025-12-18 09:55:00+00'),
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'Beautiful! Spent hours building it. Definitely recommend for enthusiasts.', 'Daniel', 'approved', 'en', 8, '2025-12-17 13:35:00+00'),
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'solid product, works perfect', 'Ben', 'approved', 'en', 3, '2025-12-16 10:20:00+00'),
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'exactly what i needed!!', 'Amy', 'approved', 'en', 2, '2025-12-14 16:45:00+00'),
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 4, 'Nice product, delivery took a bit longer than expected but worth the wait.', 'Laura', 'approved', 'en', 6, '2025-12-13 12:15:00+00'),
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'really awesome!! my nephew loved it', 'Matt', 'approved', 'en', 4, '2025-12-11 14:50:00+00'),

-- French reviews with varied styles
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'super!! livraison rapide et bon produit', 'Pierre', 'approved', 'fr', 3, '2025-12-27 10:15:00+00'),
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'Excellente qualité et livraison rapide. Très satisfait de mon achat!', 'Antoine', 'approved', 'fr', 6, '2025-12-26 13:40:00+00'),
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'trop bien!! ma fille adore', 'Camille', 'approved', 'fr', 2, '2025-12-25 11:20:00+00'),
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 4, 'bon produit mais livraison un peu longue', 'Lucas', 'approved', 'fr', 4, '2025-12-24 15:30:00+00'),
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'Parfait! Les instructions étaient claires et tout était inclus. Je recommande.', 'Marie', 'approved', 'fr', 7, '2025-12-23 09:45:00+00'),
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'top! aucun probleme', 'Jean', 'approved', 'fr', 2, '2025-12-22 14:25:00+00'),
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'vraiment génial!! exactement ce que je cherchais', 'Sophie', 'approved', 'fr', 3, '2025-12-20 10:35:00+00'),
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 4, 'Beau set mais certaines pièces étaient difficiles à trouver. Sinon très bien!', 'Claire', 'approved', 'fr', 5, '2025-12-21 11:50:00+00'),

-- German reviews with varied styles
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'super!! schnelle lieferung und gute qualität', 'Hans', 'approved', 'de', 4, '2025-12-27 09:30:00+00'),
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'Ausgezeichnete Qualität und schnelle Lieferung. Sehr zufrieden mit meinem Kauf!', 'Klaus', 'approved', 'de', 6, '2025-12-26 12:15:00+00'),
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'echt cool!! meine tochter liebt es', 'Anna', 'approved', 'de', 3, '2025-12-25 14:45:00+00'),
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 4, 'gutes produkt aber versand hätte schneller sein können', 'Stefan', 'approved', 'de', 5, '2025-12-24 11:20:00+00'),
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'Perfekt! Die Anleitung war klar und alles war dabei. Sehr empfehlenswert.', 'Julia', 'approved', 'de', 7, '2025-12-23 10:30:00+00'),
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'top ware, keine probleme', 'Michael', 'approved', 'de', 2, '2025-12-22 13:40:00+00'),
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'echt super!! genau das richtige', 'Lisa', 'approved', 'de', 3, '2025-12-20 15:25:00+00'),

-- Spanish reviews with varied styles
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'genial!! llego rapido y se ve bien', 'Carlos', 'approved', 'es', 3, '2025-12-27 12:40:00+00'),
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'Excelente calidad y entrega rápida. ¡Muy satisfecho con mi compra!', 'Miguel', 'approved', 'es', 6, '2025-12-26 10:50:00+00'),
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'muy chulo!! a mi hija le encanta', 'Maria', 'approved', 'es', 4, '2025-12-25 13:15:00+00'),
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 4, 'buen producto pero el envio tardo un poco mas de lo esperado', 'Juan', 'approved', 'es', 5, '2025-12-24 14:30:00+00'),
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, '¡Perfecto! Las instrucciones eran claras y todo estaba incluido. Recomendado.', 'Ana', 'approved', 'es', 7, '2025-12-23 11:45:00+00'),
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'genial, sin problemas', 'Diego', 'approved', 'es', 2, '2025-12-22 09:20:00+00');
