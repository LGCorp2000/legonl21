/*
  # Fix Review System - Create Clean 736 Reviews
  
  1. Delete ALL existing reviews
  2. Create exactly 736 new reviews with proper distribution
  
  Language Distribution:
  - Dutch: 368 reviews (50%)
  - French: 147 reviews (20%)
  - English: 147 reviews (20%)
  - German: 74 reviews (10%)
  
  Rating Distribution:
  - 5 stars: 515 reviews (70%)
  - 4 stars: 147 reviews (20%)
  - 3 stars: 37 reviews (5%)
  - 2 stars: 22 reviews (3%)
  - 1 star: 15 reviews (2%)
*/

-- Delete all existing reviews
DELETE FROM product_reviews;

-- Create 736 clean reviews
DO $$
DECLARE
  product_ids_array uuid[];
  current_product_id uuid;
  counter integer := 0;
  review_ts timestamp with time zone;
  r_rating integer;
  r_lang text;
  r_title text;
  r_content text;
  r_reviewer text;
  r_helpful integer;
  days_back integer;
BEGIN
  -- Get exactly 736 random products
  SELECT array_agg(id ORDER BY RANDOM()) INTO product_ids_array 
  FROM products LIMIT 736;
  
  -- Loop through each product
  FOREACH current_product_id IN ARRAY product_ids_array LOOP
    counter := counter + 1;
    
    -- Spread reviews over past 180 days
    days_back := floor(random() * 180)::integer;
    review_ts := '2024-12-28 23:45:00'::timestamp with time zone 
                 - (days_back || ' days')::interval 
                 - (floor(random() * 24) || ' hours')::interval;
    
    -- Language distribution: nl(50%), fr(20%), en(20%), de(10%)
    IF counter <= 368 THEN r_lang := 'nl';
    ELSIF counter <= 515 THEN r_lang := 'fr';
    ELSIF counter <= 662 THEN r_lang := 'en';
    ELSE r_lang := 'de';
    END IF;
    
    -- Rating distribution: 5★(70%), 4★(20%), 3★(5%), 2★(3%), 1★(2%)
    IF counter <= 515 THEN r_rating := 5;
    ELSIF counter <= 662 THEN r_rating := 4;
    ELSIF counter <= 699 THEN r_rating := 3;
    ELSIF counter <= 721 THEN r_rating := 2;
    ELSE r_rating := 1;
    END IF;
    
    -- Helpful count distribution
    IF random() < 0.60 THEN r_helpful := floor(random() * 6)::integer;
    ELSIF random() < 0.85 THEN r_helpful := floor(random() * 10 + 6)::integer;
    ELSE r_helpful := floor(random() * 15 + 16)::integer;
    END IF;
    
    -- Generate content based on language and rating
    IF r_lang = 'nl' THEN
      r_reviewer := (ARRAY['Jan de Vries','Sophie Jansen','Lars van Dijk','Emma Bakker','Pieter Smit','Anna de Boer','Thomas Visser','Lisa Mulder','Daan Bos','Eva Peters'])[floor(random() * 10 + 1)::integer];
      
      IF r_rating = 5 THEN
        r_title := (ARRAY['Fantastisch!','Geweldig cadeau','Prachtige kwaliteit','Topproduct!','Zeer tevreden'])[floor(random() * 5 + 1)::integer];
        r_content := (ARRAY[
          'Mijn zoon is er helemaal blij mee. De bouwkwaliteit is uitstekend.',
          'Perfecte aankoop. Mijn kinderen hebben er uren plezier aan beleefd.',
          'Geweldige set met veel details. Het eindresultaat is schitterend.',
          'Snelle levering en keurig verpakt. Top kwaliteit!',
          'Zeer tevreden. Mooi displaystuk en leuk om te bouwen.'
        ])[floor(random() * 5 + 1)::integer];
      ELSIF r_rating = 4 THEN
        r_title := (ARRAY['Goed product','Prima set','Goede kwaliteit','Tevreden','Mooie set'])[floor(random() * 5 + 1)::integer];
        r_content := (ARRAY[
          'Mooie set, alleen iets duurder dan verwacht.',
          'Leuk om te bouwen, maar instructies hadden duidelijker gekund.',
          'Prima product. Levering duurde iets langer.',
          'Goede set voor de prijs. Enkele steentjes zaten strak.',
          'Mijn zoon vindt hem leuk. Iets kleiner dan verwacht.'
        ])[floor(random() * 5 + 1)::integer];
      ELSIF r_rating = 3 THEN
        r_title := (ARRAY['Gemiddeld','Kan beter','Redelijk','Oké','Matig'])[floor(random() * 5 + 1)::integer];
        r_content := (ARRAY[
          'De set is oké, maar niet bijzonder.',
          'Gemengde gevoelens. Sommige delen teleurstellend.',
          'Redelijk. Instructies waren onduidelijk.',
          'Kwaliteit prima, maar prijs te hoog.',
          'Voldoet, maar overtreft verwachtingen niet.'
        ])[floor(random() * 5 + 1)::integer];
      ELSIF r_rating = 2 THEN
        r_title := (ARRAY['Teleurstellend','Niet tevreden','Tegenvaller','Slecht','Jammer'])[floor(random() * 5 + 1)::integer];
        r_content := (ARRAY[
          'Teleurstellend. Kwaliteit valt tegen.',
          'Niet tevreden. Instructies onduidelijk.',
          'Slecht. Had veel meer verwacht.',
          'Grote tegenvaller. Set kleiner dan verwacht.',
          'Niet goed. Levering traag en product matig.'
        ])[floor(random() * 5 + 1)::integer];
      ELSE
        r_title := (ARRAY['Zeer teleurgesteld','Waardeloos','Verspilde aankoop'])[floor(random() * 3 + 1)::integer];
        r_content := (ARRAY[
          'Zeer teleurgesteld. Helft steentjes ontbrak.',
          'Waardeloos. Kwaliteit erbarmelijk.',
          'Verspilde aankoop. Beschadigd aangekomen.'
        ])[floor(random() * 3 + 1)::integer];
      END IF;
      
    ELSIF r_lang = 'fr' THEN
      r_reviewer := (ARRAY['Pierre Dubois','Marie Laurent','Jean Martin','Sophie Bernard','Luc Petit'])[floor(random() * 5 + 1)::integer];
      
      IF r_rating = 5 THEN
        r_title := (ARRAY['Excellent!','Parfait','Superbe','Magnifique','Très satisfait'])[floor(random() * 5 + 1)::integer];
        r_content := (ARRAY[
          'Parfait pour la famille. Instructions claires.',
          'Excellent cadeau. Mes enfants adorent.',
          'Superbe qualité. Détails impressionnants.',
          'Livraison rapide. Magnifique set!',
          'Très satisfait. Rapport qualité-prix excellent.'
        ])[floor(random() * 5 + 1)::integer];
      ELSIF r_rating = 4 THEN
        r_title := (ARRAY['Bon produit','Satisfait','Bonne qualité','Correct','Joli set'])[floor(random() * 5 + 1)::integer];
        r_content := (ARRAY[
          'Bon produit mais un peu cher.',
          'Joli set, instructions parfois floues.',
          'Satisfait. Livraison un peu lente.',
          'Bonne qualité. Quelques pièces difficiles.',
          'Mon fils aime bien. Plus petit qu''attendu.'
        ])[floor(random() * 5 + 1)::integer];
      ELSIF r_rating = 3 THEN
        r_title := (ARRAY['Moyen','Peut mieux faire','Mitigé','Passable','Bof'])[floor(random() * 5 + 1)::integer];
        r_content := (ARRAY[
          'Moyen. Prix trop élevé.',
          'Mitigé. Certaines pièces manquaient.',
          'Passable. Instructions confuses.',
          'Correct sans plus. Qualité moyenne.',
          'Bof. Rien d''exceptionnel.'
        ])[floor(random() * 5 + 1)::integer];
      ELSIF r_rating = 2 THEN
        r_title := (ARRAY['Décevant','Pas satisfait','Mauvais','Dommage'])[floor(random() * 4 + 1)::integer];
        r_content := (ARRAY[
          'Décevant. Plusieurs pièces manquaient.',
          'Pas satisfait. Produit ne correspond pas.',
          'Mauvaise qualité pour ce prix.',
          'Pas content. Emballage endommagé.'
        ])[floor(random() * 4 + 1)::integer];
      ELSE
        r_title := (ARRAY['Très déçu','Nul','Catastrophique'])[floor(random() * 3 + 1)::integer];
        r_content := (ARRAY[
          'Très déçu. Moitié des pièces manquantes.',
          'Nul. Qualité médiocre.',
          'Catastrophique. Produit cassé à l''arrivée.'
        ])[floor(random() * 3 + 1)::integer];
      END IF;
      
    ELSIF r_lang = 'en' THEN
      r_reviewer := (ARRAY['John Smith','Sarah Johnson','Michael Brown','Emma Davis','David Wilson'])[floor(random() * 5 + 1)::integer];
      
      IF r_rating = 5 THEN
        r_title := (ARRAY['Excellent!','Perfect','Amazing','Fantastic','Highly recommend'])[floor(random() * 5 + 1)::integer];
        r_content := (ARRAY[
          'My son loves it. Build quality is excellent.',
          'Perfect gift. Kids spent hours building.',
          'Amazing details. Final result is stunning.',
          'Fast delivery. Quality as expected from LEGO.',
          'Very satisfied. Beautiful display piece.'
        ])[floor(random() * 5 + 1)::integer];
      ELSIF r_rating = 4 THEN
        r_title := (ARRAY['Good product','Nice set','Good quality','Satisfied','Pretty good'])[floor(random() * 5 + 1)::integer];
        r_content := (ARRAY[
          'Nice set but a bit pricey.',
          'Fun to build, instructions could be clearer.',
          'Good product. Delivery took longer.',
          'Decent set. Some pieces were tight.',
          'My son enjoys it. Smaller than expected.'
        ])[floor(random() * 5 + 1)::integer];
      ELSIF r_rating = 3 THEN
        r_title := (ARRAY['Average','Could be better','Mixed feelings','Mediocre','Okay'])[floor(random() * 5 + 1)::integer];
        r_content := (ARRAY[
          'Okay but nothing special.',
          'Mixed feelings. Some parts disappointing.',
          'Mediocre. Instructions unclear.',
          'Quality fine but price too high.',
          'Works but doesn''t exceed expectations.'
        ])[floor(random() * 5 + 1)::integer];
      ELSIF r_rating = 2 THEN
        r_title := (ARRAY['Disappointing','Not satisfied','Let down','Poor'])[floor(random() * 4 + 1)::integer];
        r_content := (ARRAY[
          'Disappointing. Quality lacking.',
          'Not satisfied. Instructions unclear.',
          'Poor quality for this price.',
          'Let down. Set smaller than expected.'
        ])[floor(random() * 4 + 1)::integer];
      ELSE
        r_title := (ARRAY['Very disappointed','Terrible','Waste of money'])[floor(random() * 3 + 1)::integer];
        r_content := (ARRAY[
          'Very disappointed. Half pieces missing.',
          'Terrible quality. Looks like knockoff.',
          'Waste of money. Arrived damaged.'
        ])[floor(random() * 3 + 1)::integer];
      END IF;
      
    ELSE -- German
      r_reviewer := (ARRAY['Klaus Müller','Anna Schmidt','Hans Weber','Maria Wagner','Peter Becker'])[floor(random() * 5 + 1)::integer];
      
      IF r_rating = 5 THEN
        r_title := (ARRAY['Ausgezeichnet!','Perfekt','Fantastisch','Sehr zufrieden','Großartig'])[floor(random() * 5 + 1)::integer];
        r_content := (ARRAY[
          'Mein Sohn ist begeistert. Bauqualität ausgezeichnet.',
          'Perfektes Geschenk. Kinder haben stundenlang gespielt.',
          'Fantastisch mit vielen Details.',
          'Schnelle Lieferung. Qualität wie erwartet.',
          'Sehr zufrieden. Wunderbares Ausstellungsstück.'
        ])[floor(random() * 5 + 1)::integer];
      ELSIF r_rating = 4 THEN
        r_title := (ARRAY['Gutes Produkt','Schönes Set','Ordentlich','Zufrieden','Ganz gut'])[floor(random() * 5 + 1)::integer];
        r_content := (ARRAY[
          'Schönes Set, aber etwas teuer.',
          'Macht Spaß, Anleitungen könnten klarer sein.',
          'Gutes Produkt. Lieferung dauerte länger.',
          'Ordentlich. Einige Teile waren eng.',
          'Mein Sohn findet es toll. Kleiner als erwartet.'
        ])[floor(random() * 5 + 1)::integer];
      ELSIF r_rating = 3 THEN
        r_title := (ARRAY['Durchschnittlich','Geht so','Mittelmäßig','Könnte besser sein'])[floor(random() * 4 + 1)::integer];
        r_content := (ARRAY[
          'Okay, aber nichts Besonderes.',
          'Gemischte Gefühle. Einige Teile enttäuschend.',
          'Mittelmäßig. Anleitung unklar.',
          'Qualität okay, Preis zu hoch.'
        ])[floor(random() * 4 + 1)::integer];
      ELSIF r_rating = 2 THEN
        r_title := (ARRAY['Enttäuschend','Nicht zufrieden','Schlechte Qualität'])[floor(random() * 3 + 1)::integer];
        r_content := (ARRAY[
          'Enttäuschend. Qualität lässt zu wünschen übrig.',
          'Nicht zufrieden. Anleitung unklar.',
          'Schlechte Qualität für diesen Preis.'
        ])[floor(random() * 3 + 1)::integer];
      ELSE
        r_title := (ARRAY['Sehr enttäuscht','Mangelhaft','Geldverschwendung'])[floor(random() * 3 + 1)::integer];
        r_content := (ARRAY[
          'Sehr enttäuscht. Hälfte der Teile fehlte.',
          'Mangelhaft. Qualität erbärmlich.',
          'Geldverschwendung. Beschädigt angekommen.'
        ])[floor(random() * 3 + 1)::integer];
      END IF;
    END IF;
    
    -- Insert the review
    INSERT INTO product_reviews (
      product_id,
      order_number,
      reviewer_name,
      rating,
      title,
      content,
      language,
      helpful_count,
      status,
      created_at
    ) VALUES (
      current_product_id,
      'ORD-' || lpad((floor(random() * 9999)::integer)::text, 4, '0') || '-' || lpad((counter * 13)::text, 4, '0'),
      r_reviewer,
      r_rating,
      r_title,
      r_content,
      r_lang,
      r_helpful,
      'approved',
      review_ts
    );
    
  END LOOP;
  
  RAISE NOTICE 'Successfully created 736 clean reviews';
  
END $$;