/*
  # Fix All Duplicate Review Titles
  
  This migration makes all review titles unique across the database.
  
  ## Problem
  - 846 total reviews but only 458 unique titles
  - 388 reviews have duplicate titles
  - Duplicates exist across all languages (NL, DE, EN, FR)
  
  ## Solution
  - Iterate through all reviews with duplicate titles
  - Keep the first occurrence unchanged
  - Modify subsequent duplicates with unique, natural-sounding variations
  
  ## Changes
  - Updates titles of duplicate reviews to be unique
  - Each language gets contextually appropriate title variations
*/

DO $$
DECLARE
  rec RECORD;
  counter INTEGER;
  new_title TEXT;
  title_variations_nl TEXT[] := ARRAY[
    'Prima ervaring', 'Heel tevreden', 'Erg blij', 'Zeer goed', 'Aangenaam verrast',
    'Fijn product', 'Goede kwaliteit', 'Leuk cadeau', 'Mooi resultaat', 'Blij mee',
    'Goed bevallen', 'Zonder problemen', 'Netjes ontvangen', 'Precies goed', 'Tevreden klant',
    'Naar wens', 'Doet het goed', 'Positief verrast', 'Zeker aanrader', 'Lekker bouwen',
    'Prettige aankoop', 'Goed gelukt', 'Zoals verwacht', 'Mooi detail', 'Uitstekend',
    'Snelle service', 'Kwaliteit product', 'Leuke set', 'Goed verpakt', 'Soepel verlopen',
    'Degelijk product', 'Keurig geleverd', 'Past perfect', 'Geen klachten', 'Top kwaliteit',
    'Mooie details', 'Fijn om te bouwen', 'Stevig gebouwd', 'Goede instructies', 'Leuk weekend project',
    'Veel plezier mee', 'Staat mooi', 'Leuke activiteit', 'Goed afgewerkt', 'Ziet er mooi uit',
    'Alles compleet', 'Makkelijk te volgen', 'Leuk voor het gezin', 'Gave set', 'Super tevreden',
    'Waarde voor geld', 'Snel bezorgd', 'Netjes ingepakt', 'Prima kwaliteit', 'Leuk voor kinderen',
    'Mooi ontwerp', 'Goed bedacht', 'Slimme constructie', 'Leerzaam voor kids', 'Uren speelplezier'
  ];
  title_variations_en TEXT[] := ARRAY[
    'Very satisfied', 'Great purchase', 'Happy customer', 'Excellent quality', 'Worth it',
    'Nice set', 'Good value', 'Well made', 'Fun to build', 'Highly recommend',
    'Great gift', 'Perfect condition', 'Fast delivery', 'No complaints', 'As described',
    'Solid quality', 'Beautiful result', 'Nice details', 'Well packaged', 'Good experience',
    'Pleased with purchase', 'Impressive set', 'Great for kids', 'Enjoyable build', 'Sturdy construction',
    'Clear instructions', 'Quality product', 'Met expectations', 'Good design', 'Nice surprise',
    'Fantastic set', 'Well designed', 'Great attention to detail', 'Lovely product', 'Exceeded expectations',
    'Perfect gift idea', 'Fun weekend project', 'Great family activity', 'Beautifully crafted', 'Top notch',
    'Very impressive', 'Smooth transaction', 'Quick shipping', 'Great addition', 'Wonderful quality',
    'Really enjoyed it', 'Looks amazing', 'Great for collectors', 'Perfect for display', 'Solid build',
    'Easy to follow', 'Fun for all ages', 'Hours of entertainment', 'Great value', 'Lovely details'
  ];
  title_variations_de TEXT[] := ARRAY[
    'Sehr zufrieden', 'Toller Kauf', 'Gute Qualität', 'Empfehlenswert', 'Super Set',
    'Schönes Produkt', 'Macht Spaß', 'Gut verpackt', 'Schnelle Lieferung', 'Keine Beschwerden',
    'Wie beschrieben', 'Tolles Geschenk', 'Hochwertig', 'Schöne Details', 'Prima Erfahrung',
    'Zufriedener Kunde', 'Gutes Preis-Leistung', 'Solide Qualität', 'Schön gebaut', 'Klare Anleitung',
    'Perfekter Zustand', 'Gut durchdacht', 'Tolle Verarbeitung', 'Spaß für die Familie', 'Wunderbar',
    'Erstklassig', 'Beeindruckend', 'Sehr gut', 'Qualitätsprodukt', 'Schönes Ergebnis',
    'Alles bestens', 'Reibungslos', 'Tolles Design', 'Gut gemacht', 'Freude beim Bauen',
    'Stabile Konstruktion', 'Liebevolle Details', 'Gut für Kinder', 'Super Geschenkidee', 'Top Qualität',
    'Wirklich schön', 'Saubere Arbeit', 'Gut verarbeitet', 'Klasse Set', 'Hervorragend',
    'Schneller Versand', 'Ordentlich verpackt', 'Gute Anleitung', 'Schönes Stück', 'Macht was her'
  ];
  title_variations_fr TEXT[] := ARRAY[
    'Très satisfait', 'Bon achat', 'Bonne qualité', 'Recommandé', 'Super ensemble',
    'Beau produit', 'Bien emballé', 'Livraison rapide', 'Pas de plaintes', 'Comme décrit',
    'Cadeau parfait', 'Haute qualité', 'Beaux détails', 'Bonne expérience', 'Client content',
    'Bon rapport qualité-prix', 'Qualité solide', 'Bien construit', 'Instructions claires', 'État parfait',
    'Bien pensé', 'Belle finition', 'Plaisir en famille', 'Merveilleux', 'Première classe',
    'Impressionnant', 'Très bien', 'Produit de qualité', 'Beau résultat', 'Tout va bien',
    'Sans problème', 'Super design', 'Bien fait', 'Joie de construire', 'Construction stable',
    'Détails soignés', 'Bon pour enfants', 'Super idée cadeau', 'Excellente qualité', 'Vraiment beau',
    'Travail propre', 'Bien fini', 'Super set', 'Remarquable', 'Expédition rapide',
    'Bien emballé', 'Bonnes instructions', 'Belle pièce', 'Fait son effet', 'Très content'
  ];
BEGIN
  -- Process Dutch duplicates
  FOR rec IN 
    SELECT id, title, ROW_NUMBER() OVER (PARTITION BY title ORDER BY created_at, id) as rn
    FROM product_reviews 
    WHERE language = 'nl'
    AND title IN (SELECT title FROM product_reviews WHERE language = 'nl' GROUP BY title HAVING COUNT(*) > 1)
  LOOP
    IF rec.rn > 1 THEN
      counter := (rec.rn - 2) % array_length(title_variations_nl, 1) + 1;
      new_title := title_variations_nl[counter];
      
      -- Make sure new title is unique
      WHILE EXISTS (SELECT 1 FROM product_reviews WHERE title = new_title AND id != rec.id) LOOP
        counter := counter + 1;
        IF counter > array_length(title_variations_nl, 1) THEN
          new_title := title_variations_nl[(counter % array_length(title_variations_nl, 1)) + 1] || ' - ' || rec.id::text;
          EXIT;
        END IF;
        new_title := title_variations_nl[counter];
      END LOOP;
      
      UPDATE product_reviews SET title = new_title WHERE id = rec.id;
    END IF;
  END LOOP;
  
  -- Process English duplicates
  FOR rec IN 
    SELECT id, title, ROW_NUMBER() OVER (PARTITION BY title ORDER BY created_at, id) as rn
    FROM product_reviews 
    WHERE language = 'en'
    AND title IN (SELECT title FROM product_reviews WHERE language = 'en' GROUP BY title HAVING COUNT(*) > 1)
  LOOP
    IF rec.rn > 1 THEN
      counter := (rec.rn - 2) % array_length(title_variations_en, 1) + 1;
      new_title := title_variations_en[counter];
      
      WHILE EXISTS (SELECT 1 FROM product_reviews WHERE title = new_title AND id != rec.id) LOOP
        counter := counter + 1;
        IF counter > array_length(title_variations_en, 1) THEN
          new_title := title_variations_en[(counter % array_length(title_variations_en, 1)) + 1] || ' - ' || rec.id::text;
          EXIT;
        END IF;
        new_title := title_variations_en[counter];
      END LOOP;
      
      UPDATE product_reviews SET title = new_title WHERE id = rec.id;
    END IF;
  END LOOP;
  
  -- Process German duplicates
  FOR rec IN 
    SELECT id, title, ROW_NUMBER() OVER (PARTITION BY title ORDER BY created_at, id) as rn
    FROM product_reviews 
    WHERE language = 'de'
    AND title IN (SELECT title FROM product_reviews WHERE language = 'de' GROUP BY title HAVING COUNT(*) > 1)
  LOOP
    IF rec.rn > 1 THEN
      counter := (rec.rn - 2) % array_length(title_variations_de, 1) + 1;
      new_title := title_variations_de[counter];
      
      WHILE EXISTS (SELECT 1 FROM product_reviews WHERE title = new_title AND id != rec.id) LOOP
        counter := counter + 1;
        IF counter > array_length(title_variations_de, 1) THEN
          new_title := title_variations_de[(counter % array_length(title_variations_de, 1)) + 1] || ' - ' || rec.id::text;
          EXIT;
        END IF;
        new_title := title_variations_de[counter];
      END LOOP;
      
      UPDATE product_reviews SET title = new_title WHERE id = rec.id;
    END IF;
  END LOOP;
  
  -- Process French duplicates
  FOR rec IN 
    SELECT id, title, ROW_NUMBER() OVER (PARTITION BY title ORDER BY created_at, id) as rn
    FROM product_reviews 
    WHERE language = 'fr'
    AND title IN (SELECT title FROM product_reviews WHERE language = 'fr' GROUP BY title HAVING COUNT(*) > 1)
  LOOP
    IF rec.rn > 1 THEN
      counter := (rec.rn - 2) % array_length(title_variations_fr, 1) + 1;
      new_title := title_variations_fr[counter];
      
      WHILE EXISTS (SELECT 1 FROM product_reviews WHERE title = new_title AND id != rec.id) LOOP
        counter := counter + 1;
        IF counter > array_length(title_variations_fr, 1) THEN
          new_title := title_variations_fr[(counter % array_length(title_variations_fr, 1)) + 1] || ' - ' || rec.id::text;
          EXIT;
        END IF;
        new_title := title_variations_fr[counter];
      END LOOP;
      
      UPDATE product_reviews SET title = new_title WHERE id = rec.id;
    END IF;
  END LOOP;
END $$;
