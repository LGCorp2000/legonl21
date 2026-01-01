/*
  # Update Review Language Distribution

  1. Changes
    - Redistributes reviews across languages: 40% Dutch, 20% English, 20% French, 20% German
    - Updates titles and content to match the new language
    - Uses random distribution to ensure variety

  2. Distribution
    - Dutch (nl): 40% of reviews (~338 reviews)
    - English (en): 20% of reviews (~169 reviews)
    - French (fr): 20% of reviews (~169 reviews)
    - German (de): 20% of reviews (~170 reviews)
*/

-- Create a temporary function to get random review content by language
CREATE OR REPLACE FUNCTION get_random_review_content(lang text, idx int)
RETURNS TABLE(title text, content text) AS $$
BEGIN
  IF lang = 'en' THEN
    RETURN QUERY SELECT * FROM (VALUES
      ('Very satisfied with this purchase', 'Really happy with this purchase. Building took about 3 hours and was very relaxing. Good quality as expected from LEGO.'),
      ('Beautiful details everywhere', 'Bought as a gift and it was a huge success. The recipient was very happy with it. Fast delivery too.'),
      ('My kids love it', 'Great set for this price. Kept my son busy for hours. All parts were complete.'),
      ('Building was very relaxing', 'Nice details and fun to build. It now looks great on the shelf. Would definitely recommend.'),
      ('Great quality for this price', 'Good quality and fast delivery. The set was well packaged and everything was included. Very satisfied.'),
      ('Fast delivery and well packaged', 'Had a nice building experience with my daughter. We spent a fun afternoon together.'),
      ('Impressive end result', 'Quite a challenging set but well worth it. The result looks beautiful.'),
      ('Great gift idea', 'Exactly what I was looking for. Nice design and well finished. Very happy with it.'),
      ('Good weekend project', 'For this price you really get great value. Recommended for LEGO fans.'),
      ('Nice addition to my collection', 'Now looks beautiful in my collection. Great addition to the other sets.'),
      ('Perfect birthday present', 'Ordered for my nephews birthday and he absolutely loved it. High quality as always.'),
      ('Exceeded my expectations', 'The set is even better in person than in the pictures. Amazing detail and craftsmanship.'),
      ('Fun family activity', 'We built this together as a family. Great bonding experience and the result is stunning.'),
      ('Great value for money', 'Considering the piece count and quality, this is excellent value. Very impressed.'),
      ('Quick and easy assembly', 'The instructions were clear and easy to follow. Built it in one evening.'),
      ('Fantastic display piece', 'This looks amazing on my desk. Gets lots of compliments from visitors.'),
      ('Highly recommended', 'One of the best LEGO sets I have ever built. Would buy again without hesitation.'),
      ('Perfect for collectors', 'A must-have for any serious LEGO collector. The attention to detail is incredible.'),
      ('Great for beginners', 'My first LEGO set as an adult and I loved every minute of building it.'),
      ('Sturdy and well designed', 'The finished model is very sturdy. No wobbly parts at all. Excellent engineering.'),
      ('Amazing build experience', 'Spent a relaxing weekend building this. The process was just as enjoyable as the result.'),
      ('Perfect instructions', 'The instruction manual was crystal clear. No confusion at any point during the build.'),
      ('Wonderful details', 'So many hidden details to discover. Each time I look at it I notice something new.'),
      ('Best LEGO set yet', 'I have built many sets but this one stands out. Absolutely fantastic.'),
      ('Great customer service', 'Had a missing piece and they sent a replacement immediately. Excellent service.'),
      ('Nostalgic and fun', 'Brought back childhood memories. Building LEGO is therapeutic for adults too.'),
      ('Beautiful color scheme', 'The colors are vibrant and work perfectly together. Very eye-catching display.'),
      ('Worth every penny', 'A bit pricey but absolutely worth it. The quality justifies the cost.'),
      ('Challenging but rewarding', 'Took me longer than expected but the challenge made it more satisfying.'),
      ('Perfect scale', 'The size is just right for display. Not too big, not too small.')
    ) AS t(title, content) OFFSET (idx % 30) LIMIT 1;
  ELSIF lang = 'fr' THEN
    RETURN QUERY SELECT * FROM (VALUES
      ('Tres satisfait de cet achat', 'Vraiment content de cet achat. La construction a pris environ 3 heures et etait tres relaxante. Bonne qualite comme attendu de LEGO.'),
      ('De beaux details partout', 'Achete comme cadeau et ce fut un grand succes. Le destinataire etait tres content. Livraison rapide aussi.'),
      ('Mes enfants adorent', 'Super set pour ce prix. A occupe mon fils pendant des heures. Toutes les pieces etaient completes.'),
      ('Construction tres relaxante', 'Jolis details et amusant a construire. Ca fait maintenant tres beau sur letagere. Je recommande certainement.'),
      ('Excellente qualite pour ce prix', 'Bonne qualite et livraison rapide. Le set etait bien emballe et tout etait inclus. Tres satisfait.'),
      ('Livraison rapide et bien emballe', 'Belle experience de construction avec ma fille. Nous avons passe un apres-midi agreable ensemble.'),
      ('Resultat final impressionnant', 'Un set assez difficile mais qui en vaut la peine. Le resultat est magnifique.'),
      ('Super idee cadeau', 'Exactement ce que je cherchais. Beau design et bien fini. Tres content.'),
      ('Bon projet de week-end', 'Pour ce prix, vous obtenez vraiment un excellent rapport qualite-prix. Recommande aux fans de LEGO.'),
      ('Belle addition a ma collection', 'Fait maintenant tres beau dans ma collection. Super ajout aux autres sets.'),
      ('Cadeau danniversaire parfait', 'Commande pour lanniversaire de mon neveu et il a adore. Haute qualite comme toujours.'),
      ('A depasse mes attentes', 'Le set est encore mieux en vrai que sur les photos. Details et finitions incroyables.'),
      ('Activite familiale amusante', 'Nous lavons construit ensemble en famille. Super moment de partage et le resultat est superbe.'),
      ('Excellent rapport qualite-prix', 'Considerant le nombre de pieces et la qualite, cest une excellente valeur. Tres impressionne.'),
      ('Montage rapide et facile', 'Les instructions etaient claires et faciles a suivre. Construit en une soiree.'),
      ('Fantastique piece dexposition', 'Ca fait tres beau sur mon bureau. Recoit beaucoup de compliments des visiteurs.'),
      ('Hautement recommande', 'Un des meilleurs sets LEGO que jai jamais construit. Jachetterais a nouveau sans hesiter.'),
      ('Parfait pour les collectionneurs', 'Indispensable pour tout collectionneur serieux de LEGO. Lattention aux details est incroyable.'),
      ('Super pour les debutants', 'Mon premier set LEGO en tant quadulte et jai adore chaque minute de construction.'),
      ('Solide et bien concu', 'Le modele fini est tres solide. Pas de parties branlantes. Excellente ingenierie.'),
      ('Experience de construction incroyable', 'Passe un week-end relaxant a construire ceci. Le processus etait aussi agreable que le resultat.'),
      ('Instructions parfaites', 'Le manuel dinstructions etait tres clair. Aucune confusion a aucun moment de la construction.'),
      ('Details merveilleux', 'Tellement de details caches a decouvrir. Chaque fois que je le regarde, je remarque quelque chose de nouveau.'),
      ('Meilleur set LEGO a ce jour', 'Jai construit beaucoup de sets mais celui-ci se demarque. Absolument fantastique.'),
      ('Excellent service client', 'Il manquait une piece et ils ont envoye un remplacement immediatement. Excellent service.'),
      ('Nostalgique et amusant', 'A fait remonter des souvenirs denfance. Construire des LEGO est therapeutique pour les adultes aussi.'),
      ('Beau schema de couleurs', 'Les couleurs sont vives et fonctionnent parfaitement ensemble. Tres accrocheur.'),
      ('Vaut chaque centime', 'Un peu cher mais absolument worth it. La qualite justifie le cout.'),
      ('Difficile mais gratifiant', 'Ma pris plus de temps que prevu mais le defi la rendu plus satisfaisant.'),
      ('Echelle parfaite', 'La taille est parfaite pour lexposition. Pas trop grand, pas trop petit.')
    ) AS t(title, content) OFFSET (idx % 30) LIMIT 1;
  ELSIF lang = 'de' THEN
    RETURN QUERY SELECT * FROM (VALUES
      ('Sehr zufrieden mit diesem Kauf', 'Wirklich glucklich mit diesem Kauf. Der Bau dauerte etwa 3 Stunden und war sehr entspannend. Gute Qualitat wie von LEGO erwartet.'),
      ('Wunderschone Details uberall', 'Als Geschenk gekauft und es war ein grosser Erfolg. Der Empfanger war sehr zufrieden. Schnelle Lieferung auch.'),
      ('Meine Kinder lieben es', 'Tolles Set fur diesen Preis. Hat meinen Sohn stundenlang beschaftigt. Alle Teile waren komplett.'),
      ('Bauen war sehr entspannend', 'Schone Details und macht Spass zu bauen. Sieht jetzt toll im Regal aus. Wurde es definitiv empfehlen.'),
      ('Tolle Qualitat fur diesen Preis', 'Gute Qualitat und schnelle Lieferung. Das Set war gut verpackt und alles war dabei. Sehr zufrieden.'),
      ('Schnelle Lieferung und gut verpackt', 'Hatte ein schones Bauerlebnis mit meiner Tochter. Wir haben zusammen einen lustigen Nachmittag verbracht.'),
      ('Beeindruckendes Endergebnis', 'Ein ziemlich herausforderndes Set, aber es lohnt sich. Das Ergebnis sieht wunderschon aus.'),
      ('Tolle Geschenkidee', 'Genau das, wonach ich gesucht habe. Schones Design und gut verarbeitet. Sehr zufrieden damit.'),
      ('Gutes Wochenendprojekt', 'Fur diesen Preis bekommt man wirklich tollen Wert. Empfohlen fur LEGO-Fans.'),
      ('Schone Erganzung zu meiner Sammlung', 'Sieht jetzt wunderschon in meiner Sammlung aus. Tolle Erganzung zu den anderen Sets.'),
      ('Perfektes Geburtstagsgeschenk', 'Fur den Geburtstag meines Neffen bestellt und er hat es geliebt. Hohe Qualitat wie immer.'),
      ('Hat meine Erwartungen ubertroffen', 'Das Set ist in echt noch besser als auf den Bildern. Erstaunliche Details und Handwerkskunst.'),
      ('Tolle Familienaktivitat', 'Wir haben das zusammen als Familie gebaut. Tolle gemeinsame Zeit und das Ergebnis ist beeindruckend.'),
      ('Tolles Preis-Leistungs-Verhaltnis', 'Angesichts der Teileanzahl und Qualitat ist dies ein ausgezeichneter Wert. Sehr beeindruckt.'),
      ('Schneller und einfacher Aufbau', 'Die Anleitung war klar und leicht zu befolgen. An einem Abend gebaut.'),
      ('Fantastisches Ausstellungsstuck', 'Das sieht toll auf meinem Schreibtisch aus. Bekommt viele Komplimente von Besuchern.'),
      ('Sehr empfehlenswert', 'Eines der besten LEGO-Sets, die ich je gebaut habe. Wurde es ohne zu zogern wieder kaufen.'),
      ('Perfekt fur Sammler', 'Ein Muss fur jeden ernsthaften LEGO-Sammler. Die Liebe zum Detail ist unglaublich.'),
      ('Toll fur Anfanger', 'Mein erstes LEGO-Set als Erwachsener und ich habe jede Minute des Bauens geliebt.'),
      ('Stabil und gut designt', 'Das fertige Modell ist sehr stabil. Keine wackeligen Teile. Ausgezeichnete Technik.'),
      ('Erstaunliches Bauerlebnis', 'Ein entspanntes Wochenende mit dem Bauen verbracht. Der Prozess war genauso erfreulich wie das Ergebnis.'),
      ('Perfekte Anleitung', 'Die Bauanleitung war kristallklar. Keine Verwirrung an irgendeinem Punkt beim Bau.'),
      ('Wunderbare Details', 'So viele versteckte Details zu entdecken. Jedes Mal wenn ich es anschaue, bemerke ich etwas Neues.'),
      ('Bestes LEGO-Set bisher', 'Ich habe viele Sets gebaut, aber dieses sticht heraus. Absolut fantastisch.'),
      ('Toller Kundenservice', 'Ein Teil fehlte und sie haben sofort Ersatz geschickt. Ausgezeichneter Service.'),
      ('Nostalgisch und lustig', 'Hat Kindheitserinnerungen zuruckgebracht. LEGO bauen ist auch fur Erwachsene therapeutisch.'),
      ('Schones Farbschema', 'Die Farben sind lebendig und passen perfekt zusammen. Sehr ansprechende Prasentation.'),
      ('Jeden Cent wert', 'Etwas teuer, aber absolut jeden Cent wert. Die Qualitat rechtfertigt den Preis.'),
      ('Herausfordernd aber lohnend', 'Hat langer gedauert als erwartet, aber die Herausforderung machte es befriedigender.'),
      ('Perfekte Grosse', 'Die Grosse ist genau richtig fur die Ausstellung. Nicht zu gross, nicht zu klein.')
    ) AS t(title, content) OFFSET (idx % 30) LIMIT 1;
  ELSE
    -- Dutch - keep existing
    RETURN QUERY SELECT pr.title, pr.content FROM product_reviews pr WHERE pr.language = 'nl' LIMIT 1;
  END IF;
END;
$$ LANGUAGE plpgsql;

-- Create a function to assign languages based on distribution
DO $$
DECLARE
  total_reviews int;
  dutch_count int;
  english_count int;
  french_count int;
  german_count int;
  review_record record;
  counter int := 0;
  random_val float;
BEGIN
  -- Get total count
  SELECT COUNT(*) INTO total_reviews FROM product_reviews;
  
  -- Calculate target counts (40% Dutch, 20% each for others)
  dutch_count := CEIL(total_reviews * 0.40);
  english_count := CEIL(total_reviews * 0.20);
  french_count := CEIL(total_reviews * 0.20);
  german_count := total_reviews - dutch_count - english_count - french_count;
  
  -- First, reset all to Dutch
  UPDATE product_reviews SET language = 'nl';
  
  -- Create temp table to track assignments
  CREATE TEMP TABLE review_assignments AS
  SELECT id, random() as rand_val
  FROM product_reviews
  ORDER BY random();
  
  -- Assign English to first 20%
  WITH english_reviews AS (
    SELECT id FROM review_assignments ORDER BY rand_val LIMIT english_count
  )
  UPDATE product_reviews pr
  SET language = 'en'
  WHERE pr.id IN (SELECT id FROM english_reviews);
  
  -- Assign French to next 20%
  WITH french_reviews AS (
    SELECT id FROM review_assignments 
    WHERE id NOT IN (SELECT id FROM product_reviews WHERE language = 'en')
    ORDER BY rand_val 
    LIMIT french_count
  )
  UPDATE product_reviews pr
  SET language = 'fr'
  WHERE pr.id IN (SELECT id FROM french_reviews);
  
  -- Assign German to next 20%
  WITH german_reviews AS (
    SELECT id FROM review_assignments 
    WHERE id NOT IN (SELECT id FROM product_reviews WHERE language IN ('en', 'fr'))
    ORDER BY rand_val 
    LIMIT german_count
  )
  UPDATE product_reviews pr
  SET language = 'de'
  WHERE pr.id IN (SELECT id FROM german_reviews);
  
  -- Remaining stay Dutch (40%)
  
  DROP TABLE review_assignments;
END $$;

-- Now update English reviews with English content
WITH english_content AS (
  SELECT 
    id,
    ROW_NUMBER() OVER (ORDER BY created_at) as rn,
    CASE (ROW_NUMBER() OVER (ORDER BY created_at) % 30)
      WHEN 0 THEN 'Very satisfied with this purchase'
      WHEN 1 THEN 'Beautiful details everywhere'
      WHEN 2 THEN 'My kids love it'
      WHEN 3 THEN 'Building was very relaxing'
      WHEN 4 THEN 'Great quality for this price'
      WHEN 5 THEN 'Fast delivery and well packaged'
      WHEN 6 THEN 'Impressive end result'
      WHEN 7 THEN 'Great gift idea'
      WHEN 8 THEN 'Good weekend project'
      WHEN 9 THEN 'Nice addition to my collection'
      WHEN 10 THEN 'Perfect birthday present'
      WHEN 11 THEN 'Exceeded my expectations'
      WHEN 12 THEN 'Fun family activity'
      WHEN 13 THEN 'Great value for money'
      WHEN 14 THEN 'Quick and easy assembly'
      WHEN 15 THEN 'Fantastic display piece'
      WHEN 16 THEN 'Highly recommended'
      WHEN 17 THEN 'Perfect for collectors'
      WHEN 18 THEN 'Great for beginners'
      WHEN 19 THEN 'Sturdy and well designed'
      WHEN 20 THEN 'Amazing build experience'
      WHEN 21 THEN 'Perfect instructions'
      WHEN 22 THEN 'Wonderful details'
      WHEN 23 THEN 'Best LEGO set yet'
      WHEN 24 THEN 'Great customer service'
      WHEN 25 THEN 'Nostalgic and fun'
      WHEN 26 THEN 'Beautiful color scheme'
      WHEN 27 THEN 'Worth every penny'
      WHEN 28 THEN 'Challenging but rewarding'
      ELSE 'Perfect scale'
    END as new_title,
    CASE (ROW_NUMBER() OVER (ORDER BY created_at) % 30)
      WHEN 0 THEN 'Really happy with this purchase. Building took about 3 hours and was very relaxing. Good quality as expected from LEGO.'
      WHEN 1 THEN 'Bought as a gift and it was a huge success. The recipient was very happy with it. Fast delivery too.'
      WHEN 2 THEN 'Great set for this price. Kept my son busy for hours. All parts were complete.'
      WHEN 3 THEN 'Nice details and fun to build. It now looks great on the shelf. Would definitely recommend.'
      WHEN 4 THEN 'Good quality and fast delivery. The set was well packaged and everything was included. Very satisfied.'
      WHEN 5 THEN 'Had a nice building experience with my daughter. We spent a fun afternoon together.'
      WHEN 6 THEN 'Quite a challenging set but well worth it. The result looks beautiful.'
      WHEN 7 THEN 'Exactly what I was looking for. Nice design and well finished. Very happy with it.'
      WHEN 8 THEN 'For this price you really get great value. Recommended for LEGO fans.'
      WHEN 9 THEN 'Now looks beautiful in my collection. Great addition to the other sets.'
      WHEN 10 THEN 'Ordered for my nephews birthday and he absolutely loved it. High quality as always.'
      WHEN 11 THEN 'The set is even better in person than in the pictures. Amazing detail and craftsmanship.'
      WHEN 12 THEN 'We built this together as a family. Great bonding experience and the result is stunning.'
      WHEN 13 THEN 'Considering the piece count and quality, this is excellent value. Very impressed.'
      WHEN 14 THEN 'The instructions were clear and easy to follow. Built it in one evening.'
      WHEN 15 THEN 'This looks amazing on my desk. Gets lots of compliments from visitors.'
      WHEN 16 THEN 'One of the best LEGO sets I have ever built. Would buy again without hesitation.'
      WHEN 17 THEN 'A must-have for any serious LEGO collector. The attention to detail is incredible.'
      WHEN 18 THEN 'My first LEGO set as an adult and I loved every minute of building it.'
      WHEN 19 THEN 'The finished model is very sturdy. No wobbly parts at all. Excellent engineering.'
      WHEN 20 THEN 'Spent a relaxing weekend building this. The process was just as enjoyable as the result.'
      WHEN 21 THEN 'The instruction manual was crystal clear. No confusion at any point during the build.'
      WHEN 22 THEN 'So many hidden details to discover. Each time I look at it I notice something new.'
      WHEN 23 THEN 'I have built many sets but this one stands out. Absolutely fantastic.'
      WHEN 24 THEN 'Had a missing piece and they sent a replacement immediately. Excellent service.'
      WHEN 25 THEN 'Brought back childhood memories. Building LEGO is therapeutic for adults too.'
      WHEN 26 THEN 'The colors are vibrant and work perfectly together. Very eye-catching display.'
      WHEN 27 THEN 'A bit pricey but absolutely worth it. The quality justifies the cost.'
      WHEN 28 THEN 'Took me longer than expected but the challenge made it more satisfying.'
      ELSE 'The size is just right for display. Not too big, not too small.'
    END as new_content
  FROM product_reviews
  WHERE language = 'en'
)
UPDATE product_reviews pr
SET title = ec.new_title, content = ec.new_content
FROM english_content ec
WHERE pr.id = ec.id;

-- Update French reviews with French content
WITH french_content AS (
  SELECT 
    id,
    ROW_NUMBER() OVER (ORDER BY created_at) as rn,
    CASE (ROW_NUMBER() OVER (ORDER BY created_at) % 30)
      WHEN 0 THEN 'Tres satisfait de cet achat'
      WHEN 1 THEN 'De beaux details partout'
      WHEN 2 THEN 'Mes enfants adorent'
      WHEN 3 THEN 'Construction tres relaxante'
      WHEN 4 THEN 'Excellente qualite pour ce prix'
      WHEN 5 THEN 'Livraison rapide et bien emballe'
      WHEN 6 THEN 'Resultat final impressionnant'
      WHEN 7 THEN 'Super idee cadeau'
      WHEN 8 THEN 'Bon projet de week-end'
      WHEN 9 THEN 'Belle addition a ma collection'
      WHEN 10 THEN 'Cadeau danniversaire parfait'
      WHEN 11 THEN 'A depasse mes attentes'
      WHEN 12 THEN 'Activite familiale amusante'
      WHEN 13 THEN 'Excellent rapport qualite-prix'
      WHEN 14 THEN 'Montage rapide et facile'
      WHEN 15 THEN 'Fantastique piece dexposition'
      WHEN 16 THEN 'Hautement recommande'
      WHEN 17 THEN 'Parfait pour les collectionneurs'
      WHEN 18 THEN 'Super pour les debutants'
      WHEN 19 THEN 'Solide et bien concu'
      WHEN 20 THEN 'Experience de construction incroyable'
      WHEN 21 THEN 'Instructions parfaites'
      WHEN 22 THEN 'Details merveilleux'
      WHEN 23 THEN 'Meilleur set LEGO a ce jour'
      WHEN 24 THEN 'Excellent service client'
      WHEN 25 THEN 'Nostalgique et amusant'
      WHEN 26 THEN 'Beau schema de couleurs'
      WHEN 27 THEN 'Vaut chaque centime'
      WHEN 28 THEN 'Difficile mais gratifiant'
      ELSE 'Echelle parfaite'
    END as new_title,
    CASE (ROW_NUMBER() OVER (ORDER BY created_at) % 30)
      WHEN 0 THEN 'Vraiment content de cet achat. La construction a pris environ 3 heures et etait tres relaxante. Bonne qualite comme attendu de LEGO.'
      WHEN 1 THEN 'Achete comme cadeau et ce fut un grand succes. Le destinataire etait tres content. Livraison rapide aussi.'
      WHEN 2 THEN 'Super set pour ce prix. A occupe mon fils pendant des heures. Toutes les pieces etaient completes.'
      WHEN 3 THEN 'Jolis details et amusant a construire. Ca fait maintenant tres beau sur letagere. Je recommande certainement.'
      WHEN 4 THEN 'Bonne qualite et livraison rapide. Le set etait bien emballe et tout etait inclus. Tres satisfait.'
      WHEN 5 THEN 'Belle experience de construction avec ma fille. Nous avons passe un apres-midi agreable ensemble.'
      WHEN 6 THEN 'Un set assez difficile mais qui en vaut la peine. Le resultat est magnifique.'
      WHEN 7 THEN 'Exactement ce que je cherchais. Beau design et bien fini. Tres content.'
      WHEN 8 THEN 'Pour ce prix, vous obtenez vraiment un excellent rapport qualite-prix. Recommande aux fans de LEGO.'
      WHEN 9 THEN 'Fait maintenant tres beau dans ma collection. Super ajout aux autres sets.'
      WHEN 10 THEN 'Commande pour lanniversaire de mon neveu et il a adore. Haute qualite comme toujours.'
      WHEN 11 THEN 'Le set est encore mieux en vrai que sur les photos. Details et finitions incroyables.'
      WHEN 12 THEN 'Nous lavons construit ensemble en famille. Super moment de partage et le resultat est superbe.'
      WHEN 13 THEN 'Considerant le nombre de pieces et la qualite, cest une excellente valeur. Tres impressionne.'
      WHEN 14 THEN 'Les instructions etaient claires et faciles a suivre. Construit en une soiree.'
      WHEN 15 THEN 'Ca fait tres beau sur mon bureau. Recoit beaucoup de compliments des visiteurs.'
      WHEN 16 THEN 'Un des meilleurs sets LEGO que jai jamais construit. Jachetterais a nouveau sans hesiter.'
      WHEN 17 THEN 'Indispensable pour tout collectionneur serieux de LEGO. Lattention aux details est incroyable.'
      WHEN 18 THEN 'Mon premier set LEGO en tant quadulte et jai adore chaque minute de construction.'
      WHEN 19 THEN 'Le modele fini est tres solide. Pas de parties branlantes. Excellente ingenierie.'
      WHEN 20 THEN 'Passe un week-end relaxant a construire ceci. Le processus etait aussi agreable que le resultat.'
      WHEN 21 THEN 'Le manuel dinstructions etait tres clair. Aucune confusion a aucun moment de la construction.'
      WHEN 22 THEN 'Tellement de details caches a decouvrir. Chaque fois que je le regarde, je remarque quelque chose de nouveau.'
      WHEN 23 THEN 'Jai construit beaucoup de sets mais celui-ci se demarque. Absolument fantastique.'
      WHEN 24 THEN 'Il manquait une piece et ils ont envoye un remplacement immediatement. Excellent service.'
      WHEN 25 THEN 'A fait remonter des souvenirs denfance. Construire des LEGO est therapeutique pour les adultes aussi.'
      WHEN 26 THEN 'Les couleurs sont vives et fonctionnent parfaitement ensemble. Tres accrocheur.'
      WHEN 27 THEN 'Un peu cher mais absolument worth it. La qualite justifie le cout.'
      WHEN 28 THEN 'Ma pris plus de temps que prevu mais le defi la rendu plus satisfaisant.'
      ELSE 'La taille est parfaite pour lexposition. Pas trop grand, pas trop petit.'
    END as new_content
  FROM product_reviews
  WHERE language = 'fr'
)
UPDATE product_reviews pr
SET title = fc.new_title, content = fc.new_content
FROM french_content fc
WHERE pr.id = fc.id;

-- Update German reviews with German content
WITH german_content AS (
  SELECT 
    id,
    ROW_NUMBER() OVER (ORDER BY created_at) as rn,
    CASE (ROW_NUMBER() OVER (ORDER BY created_at) % 30)
      WHEN 0 THEN 'Sehr zufrieden mit diesem Kauf'
      WHEN 1 THEN 'Wunderschone Details uberall'
      WHEN 2 THEN 'Meine Kinder lieben es'
      WHEN 3 THEN 'Bauen war sehr entspannend'
      WHEN 4 THEN 'Tolle Qualitat fur diesen Preis'
      WHEN 5 THEN 'Schnelle Lieferung und gut verpackt'
      WHEN 6 THEN 'Beeindruckendes Endergebnis'
      WHEN 7 THEN 'Tolle Geschenkidee'
      WHEN 8 THEN 'Gutes Wochenendprojekt'
      WHEN 9 THEN 'Schone Erganzung zu meiner Sammlung'
      WHEN 10 THEN 'Perfektes Geburtstagsgeschenk'
      WHEN 11 THEN 'Hat meine Erwartungen ubertroffen'
      WHEN 12 THEN 'Tolle Familienaktivitat'
      WHEN 13 THEN 'Tolles Preis-Leistungs-Verhaltnis'
      WHEN 14 THEN 'Schneller und einfacher Aufbau'
      WHEN 15 THEN 'Fantastisches Ausstellungsstuck'
      WHEN 16 THEN 'Sehr empfehlenswert'
      WHEN 17 THEN 'Perfekt fur Sammler'
      WHEN 18 THEN 'Toll fur Anfanger'
      WHEN 19 THEN 'Stabil und gut designt'
      WHEN 20 THEN 'Erstaunliches Bauerlebnis'
      WHEN 21 THEN 'Perfekte Anleitung'
      WHEN 22 THEN 'Wunderbare Details'
      WHEN 23 THEN 'Bestes LEGO-Set bisher'
      WHEN 24 THEN 'Toller Kundenservice'
      WHEN 25 THEN 'Nostalgisch und lustig'
      WHEN 26 THEN 'Schones Farbschema'
      WHEN 27 THEN 'Jeden Cent wert'
      WHEN 28 THEN 'Herausfordernd aber lohnend'
      ELSE 'Perfekte Grosse'
    END as new_title,
    CASE (ROW_NUMBER() OVER (ORDER BY created_at) % 30)
      WHEN 0 THEN 'Wirklich glucklich mit diesem Kauf. Der Bau dauerte etwa 3 Stunden und war sehr entspannend. Gute Qualitat wie von LEGO erwartet.'
      WHEN 1 THEN 'Als Geschenk gekauft und es war ein grosser Erfolg. Der Empfanger war sehr zufrieden. Schnelle Lieferung auch.'
      WHEN 2 THEN 'Tolles Set fur diesen Preis. Hat meinen Sohn stundenlang beschaftigt. Alle Teile waren komplett.'
      WHEN 3 THEN 'Schone Details und macht Spass zu bauen. Sieht jetzt toll im Regal aus. Wurde es definitiv empfehlen.'
      WHEN 4 THEN 'Gute Qualitat und schnelle Lieferung. Das Set war gut verpackt und alles war dabei. Sehr zufrieden.'
      WHEN 5 THEN 'Hatte ein schones Bauerlebnis mit meiner Tochter. Wir haben zusammen einen lustigen Nachmittag verbracht.'
      WHEN 6 THEN 'Ein ziemlich herausforderndes Set, aber es lohnt sich. Das Ergebnis sieht wunderschon aus.'
      WHEN 7 THEN 'Genau das, wonach ich gesucht habe. Schones Design und gut verarbeitet. Sehr zufrieden damit.'
      WHEN 8 THEN 'Fur diesen Preis bekommt man wirklich tollen Wert. Empfohlen fur LEGO-Fans.'
      WHEN 9 THEN 'Sieht jetzt wunderschon in meiner Sammlung aus. Tolle Erganzung zu den anderen Sets.'
      WHEN 10 THEN 'Fur den Geburtstag meines Neffen bestellt und er hat es geliebt. Hohe Qualitat wie immer.'
      WHEN 11 THEN 'Das Set ist in echt noch besser als auf den Bildern. Erstaunliche Details und Handwerkskunst.'
      WHEN 12 THEN 'Wir haben das zusammen als Familie gebaut. Tolle gemeinsame Zeit und das Ergebnis ist beeindruckend.'
      WHEN 13 THEN 'Angesichts der Teileanzahl und Qualitat ist dies ein ausgezeichneter Wert. Sehr beeindruckt.'
      WHEN 14 THEN 'Die Anleitung war klar und leicht zu befolgen. An einem Abend gebaut.'
      WHEN 15 THEN 'Das sieht toll auf meinem Schreibtisch aus. Bekommt viele Komplimente von Besuchern.'
      WHEN 16 THEN 'Eines der besten LEGO-Sets, die ich je gebaut habe. Wurde es ohne zu zogern wieder kaufen.'
      WHEN 17 THEN 'Ein Muss fur jeden ernsthaften LEGO-Sammler. Die Liebe zum Detail ist unglaublich.'
      WHEN 18 THEN 'Mein erstes LEGO-Set als Erwachsener und ich habe jede Minute des Bauens geliebt.'
      WHEN 19 THEN 'Das fertige Modell ist sehr stabil. Keine wackeligen Teile. Ausgezeichnete Technik.'
      WHEN 20 THEN 'Ein entspanntes Wochenende mit dem Bauen verbracht. Der Prozess war genauso erfreulich wie das Ergebnis.'
      WHEN 21 THEN 'Die Bauanleitung war kristallklar. Keine Verwirrung an irgendeinem Punkt beim Bau.'
      WHEN 22 THEN 'So viele versteckte Details zu entdecken. Jedes Mal wenn ich es anschaue, bemerke ich etwas Neues.'
      WHEN 23 THEN 'Ich habe viele Sets gebaut, aber dieses sticht heraus. Absolut fantastisch.'
      WHEN 24 THEN 'Ein Teil fehlte und sie haben sofort Ersatz geschickt. Ausgezeichneter Service.'
      WHEN 25 THEN 'Hat Kindheitserinnerungen zuruckgebracht. LEGO bauen ist auch fur Erwachsene therapeutisch.'
      WHEN 26 THEN 'Die Farben sind lebendig und passen perfekt zusammen. Sehr ansprechende Prasentation.'
      WHEN 27 THEN 'Etwas teuer, aber absolut jeden Cent wert. Die Qualitat rechtfertigt den Preis.'
      WHEN 28 THEN 'Hat langer gedauert als erwartet, aber die Herausforderung machte es befriedigender.'
      ELSE 'Die Grosse ist genau richtig fur die Ausstellung. Nicht zu gross, nicht zu klein.'
    END as new_content
  FROM product_reviews
  WHERE language = 'de'
)
UPDATE product_reviews pr
SET title = gc.new_title, content = gc.new_content
FROM german_content gc
WHERE pr.id = gc.id;

-- Clean up the temporary function
DROP FUNCTION IF EXISTS get_random_review_content(text, int);