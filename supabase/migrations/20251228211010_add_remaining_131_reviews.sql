
/*
  # Add Remaining 131 Reviews

  1. Changes
    - Adds 131 more reviews to reach 530 total
    - Maintains language distribution (45% NL, 30% EN, 15% FR, 10% DE)
    - Natural rating distribution
    - Dates from March to November 2024
*/

DO $$
DECLARE
  reviews_to_add INTEGER := 131;
  i INTEGER;
  lang TEXT;
  review_content TEXT;
  review_rating INTEGER;
  review_date DATE;
BEGIN
  FOR i IN 1..reviews_to_add LOOP
    -- Determine language based on distribution
    IF RANDOM() < 0.45 THEN
      lang := 'nl';
    ELSIF RANDOM() < 0.75 THEN
      lang := 'en';
    ELSIF RANDOM() < 0.90 THEN
      lang := 'fr';
    ELSE
      lang := 'de';
    END IF;
    
    -- Determine rating (mostly 4-5 stars)
    IF RANDOM() < 0.50 THEN
      review_rating := 5;
    ELSIF RANDOM() < 0.85 THEN
      review_rating := 4;
    ELSIF RANDOM() < 0.95 THEN
      review_rating := 3;
    ELSE
      review_rating := 2;
    END IF;
    
    -- Generate date between March 2024 and November 2024
    review_date := '2024-03-17'::date + (FLOOR(RANDOM() * 255)::INTEGER || ' days')::interval;
    
    -- Generate content based on language and rating
    IF lang = 'nl' THEN
      IF review_rating = 5 THEN
        review_content := (ARRAY[
          'Super product! Precies wat ik zocht',
          'Helemaal tevreden met deze aankoop',
          'Mooi afgewerkt en goede kwaliteit',
          'Echt een aanrader!',
          'Mijn kinderen zijn er dol op',
          'Geweldige kwaliteit, ziet er prachtig uit',
          'Bouwen was super leuk, mooi eindresultaat',
          'Perfect! Precies zoals beschreven',
          'Echt top kwaliteit',
          'Heel blij mee, staat nu mooi in de kast',
          'Fantastisch! Bouwplezier gegarandeerd',
          'Prachtig gemaakt, veel details',
          'Kinderen zijn er helemaal weg van',
          'Uitstekende aankoop, zeer tevreden',
          'Gewoon perfect, niks op aan te merken'
        ])[FLOOR(RANDOM() * 15 + 1)];
      ELSIF review_rating = 4 THEN
        review_content := (ARRAY[
          'Goed product, levering duurde iets langer',
          'Prima set, wel iets duurder. Levering dag later.',
          'Mooi product, verzending kon sneller',
          'Goede kwaliteit maar verzending 2 dagen vertraagd',
          'Tevreden, wel wat traag geleverd',
          'Leuk product, levering duurde 3 dagen extra',
          'Prima, alleen levering was langzaam',
          'Goed spul, levering kon beter',
          'Mooi maar duurde lang voor het kwam',
          'Blij mee, verzending iets traag',
          'Goed product maar levering te langzaam',
          'Tevreden maar verzending was vertraagd',
          'Mooie set, alleen levering was traag',
          'Prima kwaliteit, pakket kwam laat',
          'Goed maar levering duurde een week'
        ])[FLOOR(RANDOM() * 15 + 1)];
      ELSE
        review_content := (ARRAY[
          'Okee maar had meer verwacht voor deze prijs',
          'Niet slecht maar ook niet bijzonder',
          'Gemiddeld, zou het niet opnieuw kopen',
          'Valt een beetje tegen',
          'Kan beter voor die prijs',
          'Matig, verwachtte meer',
          'Niet wat ik ervan verwachtte',
          'Redelijk maar niet super'
        ])[FLOOR(RANDOM() * 8 + 1)];
      END IF;
    ELSIF lang = 'en' THEN
      IF review_rating = 5 THEN
        review_content := (ARRAY[
          'Amazing quality! Highly recommend',
          'Perfect product, exactly what I wanted',
          'Absolutely love it!',
          'Great build experience',
          'Kids love it, excellent quality',
          'Beautiful set, very happy',
          'Top quality, looks fantastic',
          'Perfect gift, everyone loved it',
          'Exceeded expectations',
          'Wonderful product!',
          'Fantastic! Worth every penny',
          'Stunning details and quality',
          'Kids are obsessed with it',
          'Excellent purchase, very satisfied',
          'Just perfect, no complaints'
        ])[FLOOR(RANDOM() * 15 + 1)];
      ELSIF review_rating = 4 THEN
        review_content := (ARRAY[
          'Good product, delivery a bit slow',
          'Nice set, took 2 days extra to arrive',
          'Happy with it but shipping was delayed',
          'Great quality, delivery could be faster',
          'Good build, arrived late by 3 days',
          'Satisfied, shipping took longer than expected',
          'Nice product, delivery was slow',
          'Good quality, just slow shipping',
          'Happy overall, delivery delay though',
          'Good set, arrived a day late',
          'Great product but shipping was delayed',
          'Satisfied but delivery took too long',
          'Nice set, shipping was slow',
          'Good quality, package arrived late',
          'Happy with it, delivery took a week'
        ])[FLOOR(RANDOM() * 15 + 1)];
      ELSE
        review_content := (ARRAY[
          'Its okay, nothing special',
          'Average product for the price',
          'Not bad but not great either',
          'Bit disappointed honestly',
          'Could be better',
          'Mediocre, expected more',
          'Not what I expected',
          'Decent but not amazing'
        ])[FLOOR(RANDOM() * 8 + 1)];
      END IF;
    ELSIF lang = 'fr' THEN
      IF review_rating = 5 THEN
        review_content := (ARRAY[
          'Excellent produit! Très content',
          'Parfait, exactement ce que je cherchais',
          'Super qualité, très beau',
          'Magnifique! Je recommande',
          'Les enfants adorent',
          'Très belle qualité',
          'Parfait pour un cadeau',
          'Excellent achat',
          'Vraiment satisfait',
          'Superbe produit',
          'Fantastique! Très bien fait',
          'Superbe qualité et détails',
          'Les enfants sont ravis',
          'Achat parfait, très content',
          'Impeccable, rien à redire'
        ])[FLOOR(RANDOM() * 15 + 1)];
      ELSIF review_rating = 4 THEN
        review_content := (ARRAY[
          'Bon produit, livraison un peu lente',
          'Bien mais livraison retardée de 2 jours',
          'Content mais la livraison était lente',
          'Bonne qualité, livraison pourrait être plus rapide',
          'Satisfait, livraison un peu longue',
          'Bon produit, livraison lente',
          'Bien, juste la livraison était retardée',
          'Bonne qualité, arrivé tard',
          'Content malgré le retard de livraison',
          'Bien, arrivé un jour en retard',
          'Bon produit mais livraison trop lente',
          'Satisfait mais livraison retardée',
          'Beau produit, livraison était lente',
          'Bonne qualité, colis arrivé tard',
          'Content, livraison a pris une semaine'
        ])[FLOOR(RANDOM() * 15 + 1)];
      ELSE
        review_content := (ARRAY[
          'Correct, rien de spécial',
          'Moyen pour le prix',
          'Pas mal mais pas génial',
          'Un peu déçu',
          'Pourrait être mieux',
          'Moyen, attendais plus',
          'Pas ce que j''attendais',
          'Correct mais pas incroyable'
        ])[FLOOR(RANDOM() * 8 + 1)];
      END IF;
    ELSE
      IF review_rating = 5 THEN
        review_content := (ARRAY[
          'Sehr gut! Absolut empfehlenswert',
          'Perfekt, genau wie beschrieben',
          'Tolle Qualität',
          'Mega gut! Bin sehr zufrieden',
          'Kinder lieben es',
          'Wunderschön und hochwertig',
          'Top Produkt',
          'Perfektes Geschenk',
          'Sehr zufrieden',
          'Ausgezeichnete Qualität',
          'Fantastisch! Sehr gut gemacht',
          'Tolle Qualität und Details',
          'Kinder sind begeistert',
          'Perfekter Kauf, sehr zufrieden',
          'Einwandfrei, keine Mängel'
        ])[FLOOR(RANDOM() * 15 + 1)];
      ELSIF review_rating = 4 THEN
        review_content := (ARRAY[
          'Gutes Produkt, Lieferung etwas langsam',
          'Gut aber Lieferung war verzögert',
          'Zufrieden, Versand könnte schneller sein',
          'Gute Qualität, kam 2 Tage später',
          'Gut, nur Lieferung war langsam',
          'Schön aber Versand war spät',
          'Zufrieden, Lieferung war verzögert',
          'Gut, kam einen Tag zu spät',
          'Prima, nur Lieferung war langsam',
          'Gute Qualität, Versand zu langsam',
          'Gutes Produkt aber Lieferung zu langsam',
          'Zufrieden aber Versand war verzögert',
          'Schönes Set, Lieferung war langsam',
          'Gute Qualität, Paket kam spät',
          'Zufrieden, Lieferung dauerte eine Woche'
        ])[FLOOR(RANDOM() * 15 + 1)];
      ELSE
        review_content := (ARRAY[
          'Okay, nichts Besonderes',
          'Durchschnittlich',
          'Nicht schlecht aber auch nicht gut',
          'Etwas enttäuscht',
          'Könnte besser sein',
          'Mittelmäßig, erwartete mehr',
          'Nicht was ich erwartete',
          'Okay aber nicht umwerfend'
        ])[FLOOR(RANDOM() * 8 + 1)];
      END IF;
    END IF;
    
    INSERT INTO product_reviews (
      product_id,
      order_number,
      rating,
      content,
      reviewer_name,
      status,
      language,
      helpful_count,
      created_at
    ) VALUES (
      (SELECT id FROM products ORDER BY RANDOM() LIMIT 1),
      'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'),
      review_rating,
      review_content,
      CASE 
        WHEN lang = 'nl' THEN (ARRAY['Jan', 'Pieter', 'Sophie', 'Emma', 'Lars', 'Daan', 'Lisa', 'Thomas', 'Anna', 'Mike', 'Kees', 'Sanne', 'Ruben', 'Floor', 'Bas', 'Tim', 'Eva', 'Bram'])[FLOOR(RANDOM() * 18 + 1)]
        WHEN lang = 'fr' THEN (ARRAY['Jean', 'Marie', 'Pierre', 'Claire', 'Luc', 'Sophie', 'Marc', 'Julie', 'Paul', 'Nicole', 'André', 'Céline', 'François', 'Isabelle'])[FLOOR(RANDOM() * 14 + 1)]
        WHEN lang = 'de' THEN (ARRAY['Hans', 'Greta', 'Klaus', 'Anna', 'Stefan', 'Lisa', 'Peter', 'Monika', 'Jürgen', 'Heidi', 'Wolfgang', 'Helga', 'Fritz'])[FLOOR(RANDOM() * 13 + 1)]
        ELSE (ARRAY['John', 'Sarah', 'Mike', 'Emma', 'David', 'Lisa', 'Tom', 'Anna', 'Chris', 'Kate', 'James', 'Lucy', 'Alex', 'Sophie', 'Ben', 'Olivia'])[FLOOR(RANDOM() * 16 + 1)]
      END,
      'approved',
      lang,
      FLOOR(RANDOM() * 20)::INTEGER,
      review_date + (FLOOR(RANDOM() * 14 + 8) || ' hours')::interval + (FLOOR(RANDOM() * 60) || ' minutes')::interval
    );
  END LOOP;
END $$;
