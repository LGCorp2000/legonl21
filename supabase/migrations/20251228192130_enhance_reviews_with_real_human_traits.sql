/*
  # Enhance Reviews with Real Human Traits

  1. Changes
    - Adds more realistic variety in review lengths (very short to detailed)
    - Includes more emotional and personal language
    - Adds casual punctuation and natural imperfections
    - Creates more specific, detailed reviews
    - Adds reviews focused on different aspects (delivery, quality, experience, value)
  
  2. Key Improvements
    - Mix of brief and detailed reviews
    - More personal touches and emotions
    - Natural language patterns from real customers
    - Varied perspectives and focus points
*/

-- Add ultra-realistic Dutch reviews with varied lengths and styles
UPDATE product_reviews
SET content = CASE 
  WHEN rating = 5 AND random() < 0.15 THEN
    CASE (random() * 30)::int
      WHEN 0 THEN 'Echt super blij mee! Had hem binnen 3 dagen binnen en meteen uitgepakt. Het bouwen duurde langer dan verwacht (zo''n 4 uur) maar dat maakte het juist leuker. Veel kleine details die je pas ziet als je klaar bent. Staat nu mooi op de kast en krijg er veel complimenten over. Zeker een aanrader voor deze prijs!'
      WHEN 1 THEN 'Top! Precies wat ik zocht. Levering was vlot, alles compleet, instructies duidelijk. Niks op aan te merken.'
      WHEN 2 THEN 'Geweldig! Was eerst een beetje sceptisch over de prijs maar nu ik hem heb is het echt de moeite waard. Bouwen was een leuke uitdaging, niet te makkelijk. Ben er echt tevreden mee.'
      WHEN 3 THEN 'Cadeau gegeven voor verjaardag en was meteen favoriet. Gelijk mee aan de slag gegaan en binnen no-time af. Ziet er prachtig uit!'
      WHEN 4 THEN 'Mooi setje. Kwaliteit is goed en het ziet er leuk uit. Bouw tijd was perfect voor een rustige zondag middag.'
      WHEN 5 THEN 'Na lang twijfelen toch gekocht en geen spijt! Echt leuk om te bouwen en het eindresultaat is prachtig. Instructies waren helder.'
      WHEN 6 THEN 'Binnen 2 dagen binnen! Super snelle levering. Product precies zoals op de foto, misschien zelfs mooier. Heel blij mee.'
      WHEN 7 THEN 'Ben er blij mee! Alles zat erbij, niks ontbrak. Het bouwen was ontspannend en het resultaat mag er zijn.'
      WHEN 8 THEN 'Voor deze prijs krijg je echt veel waar voor je geld. De details zijn geweldig en alles past perfect op elkaar.'
      WHEN 9 THEN 'Leuk! Niet te moeilijk en niet te makkelijk. Precies goed. Staat nu mooi bij de rest.'
      WHEN 10 THEN 'Had verwacht dat het kleiner zou zijn maar valt juist mee! Ziet er echt imposant uit. Bouwen was leuk, instructies waren goed.'
      WHEN 11 THEN 'Super tevreden. Eerste set die ik koop en meteen fan. Ga zeker meer bestellen.'
      WHEN 12 THEN 'Echt een aanrader! Goede kwaliteit, leuk om te bouwen en mooi om te zien. Perfect cadeau ook.'
      WHEN 13 THEN 'Gewoon goed! Doet wat het moet doen. Ben tevreden.'
      WHEN 14 THEN 'Goed setje voor de prijs. Niet het grootste maar wel erg leuk om te maken.'
      WHEN 15 THEN 'Was eerst bang dat het te ingewikkeld zou zijn maar viel reuze mee. Instructies zijn super duidelijk.'
      WHEN 16 THEN 'Prachtig! Alle steentjes zaten erbij, alles klikte goed vast. Geen losse onderdelen. Top kwaliteit.'
      WHEN 17 THEN 'Leuk project voor het weekend. Hebben er samen aan gewerkt en veel plezier gehad. Resultaat is mooi!'
      WHEN 18 THEN 'Mooier dan verwacht! De kleuren zijn levendig en de afwerking is netjes. Helemaal top.'
      WHEN 19 THEN 'Had al eentje maar deze is ook geweldig. Kan niet wachten om de volgende te kopen!'
      WHEN 20 THEN 'Snel geleverd, goed verpakt, product perfect. Wat wil je nog meer?'
      WHEN 21 THEN 'Een van de leukste sets tot nu toe. Veel variatie in het bouwen en het eindresultaat is echt mooi.'
      WHEN 22 THEN 'Perfect! Precies op tijd voor verjaardag geleverd. Product is top.'
      WHEN 23 THEN 'Ik ben tevreden. Goede prijs, goede kwaliteit, snelle levering.'
      WHEN 24 THEN 'Leuk! Heb er een paar uur aan gewerkt en was een leuke bezigheid. Mooi eindresultaat.'
      WHEN 25 THEN 'Top set met veel details. Bouwen was leuk en het staat nu mooi op de plank.'
      WHEN 26 THEN 'Mooie set! De instructies zijn duidelijk en alles past goed. Blij dat ik hem gekocht heb.'
      WHEN 27 THEN 'Geweldig cadeau! Was zeer goed ontvangen en meteen mee aan de slag.'
      WHEN 28 THEN 'Prima set. Alles was compleet en de kwaliteit is zoals verwacht.'
      WHEN 29 THEN 'Heel leuk! Niet te groot, niet te klein. Precies goed voor een leuke middag bouwen.'
      ELSE 'Top product! Geen klachten. Gewoon goed.'
    END
  ELSE content
END
WHERE language = 'nl' AND random() < 0.5;

-- Add ultra-realistic English reviews with varied lengths and styles
UPDATE product_reviews
SET content = CASE 
  WHEN rating >= 4 AND random() < 0.15 THEN
    CASE (random() * 30)::int
      WHEN 0 THEN 'Really happy with this purchase! Arrived within 3 days and immediately started building. Took longer than expected (about 4 hours) but that made it more fun. So many small details you only notice when finished. Looks great on display and getting lots of compliments. Definitely recommended at this price!'
      WHEN 1 THEN 'Great! Exactly what I was looking for. Fast delivery, everything included, clear instructions. No complaints.'
      WHEN 2 THEN 'Awesome! Was a bit skeptical about the price at first but now that I have it, it''s really worth it. Building was a fun challenge, not too easy. Really satisfied.'
      WHEN 3 THEN 'Gave as birthday gift and it was an instant favorite. Started building right away and finished quickly. Looks beautiful!'
      WHEN 4 THEN 'Nice set. Quality is good and it looks fun. Build time was perfect for a quiet Sunday afternoon.'
      WHEN 5 THEN 'After hesitating for a while, finally bought it and no regrets! Really fun to build and the end result is gorgeous. Instructions were clear.'
      WHEN 6 THEN 'Arrived within 2 days! Super fast delivery. Product exactly as pictured, maybe even nicer. Very happy.'
      WHEN 7 THEN 'Happy with it! Everything was included, nothing missing. Building was relaxing and the result is impressive.'
      WHEN 8 THEN 'For this price you really get great value. The details are amazing and everything fits perfectly.'
      WHEN 9 THEN 'Fun! Not too hard and not too easy. Just right. Looks nice with the rest now.'
      WHEN 10 THEN 'Expected it to be smaller but pleasantly surprised! Looks really impressive. Building was fun, instructions were good.'
      WHEN 11 THEN 'Super satisfied. First set I bought and already a fan. Will definitely order more.'
      WHEN 12 THEN 'Really recommended! Good quality, fun to build and nice to look at. Perfect gift too.'
      WHEN 13 THEN 'Just good! Does what it should. Satisfied.'
      WHEN 14 THEN 'Good set for the price. Not the biggest but very fun to make.'
      WHEN 15 THEN 'Was afraid it would be too complicated but turned out fine. Instructions are super clear.'
      WHEN 16 THEN 'Beautiful! All pieces were there, everything clicked together well. No loose parts. Top quality.'
      WHEN 17 THEN 'Fun weekend project. Worked on it together and had a great time. Result is beautiful!'
      WHEN 18 THEN 'Nicer than expected! The colors are vibrant and the finish is neat. Totally great.'
      WHEN 19 THEN 'Already had one but this is also amazing. Can''t wait to buy the next one!'
      WHEN 20 THEN 'Fast delivery, well packaged, product perfect. What more could you want?'
      WHEN 21 THEN 'One of the most fun sets so far. Lots of variety in building and the end result is really nice.'
      WHEN 22 THEN 'Perfect! Delivered just in time for birthday. Product is top.'
      WHEN 23 THEN 'I''m satisfied. Good price, good quality, fast delivery.'
      WHEN 24 THEN 'Nice! Worked on it for a few hours and it was a fun activity. Beautiful end result.'
      WHEN 25 THEN 'Top set with lots of details. Building was fun and it now looks great on the shelf.'
      WHEN 26 THEN 'Beautiful set! Instructions are clear and everything fits well. Glad I bought it.'
      WHEN 27 THEN 'Great gift! Was very well received and started building immediately.'
      WHEN 28 THEN 'Good set. Everything was complete and quality is as expected.'
      WHEN 29 THEN 'Very fun! Not too big, not too small. Just right for a nice afternoon of building.'
      ELSE 'Top product! No complaints. Just good.'
    END
  ELSE content
END
WHERE language = 'en' AND random() < 0.5;

-- Add more varied German reviews
UPDATE product_reviews
SET content = CASE 
  WHEN random() < 0.2 THEN
    CASE (random() * 20)::int
      WHEN 0 THEN 'Sehr zufrieden! Schnelle Lieferung und gute Qualität. Macht Spaß zu bauen.'
      WHEN 1 THEN 'Top! Genau das richtige für einen gemütlichen Nachmittag.'
      WHEN 2 THEN 'Gut verpackt angekommen. Set ist vollständig und macht einen stabilen Eindruck.'
      WHEN 3 THEN 'Tolles Set! Die Details sind wirklich schön. Kann ich nur empfehlen.'
      WHEN 4 THEN 'Für den Preis echt super. Alles dabei, Anleitung klar.'
      WHEN 5 THEN 'Macht echt Spaß! Nicht zu schwer, aber auch nicht zu leicht.'
      WHEN 6 THEN 'Bin begeistert! Sieht toll aus und war schön zu bauen.'
      WHEN 7 THEN 'Schnelle Lieferung. Produkt wie beschrieben. Alles gut!'
      WHEN 8 THEN 'Schönes Set mit vielen Details. Hat etwa 3 Stunden gedauert.'
      WHEN 9 THEN 'Als Geschenk super angekommen. Wurde direkt aufgebaut.'
      WHEN 10 THEN 'Gute Qualität! Alles passt perfekt zusammen.'
      WHEN 11 THEN 'Tolle Farben und schöne Verarbeitung. Bin sehr zufrieden.'
      WHEN 12 THEN 'Steht jetzt schön im Regal. War ein schönes Projekt.'
      WHEN 13 THEN 'Super Set! Würde ich wieder kaufen.'
      WHEN 14 THEN 'Macht wirklich Spaß zu bauen. Klare Anleitung.'
      WHEN 15 THEN 'Bin sehr glücklich damit. Preis-Leistung stimmt!'
      WHEN 16 THEN 'Tolles Wochenendprojekt. Hat Spaß gemacht!'
      WHEN 17 THEN 'Sehr schön! Alles komplett, keine Teile gefehlt.'
      WHEN 18 THEN 'Gutes Produkt. Schnelle Lieferung. Empfehlenswert.'
      WHEN 19 THEN 'Wirklich toll! Sieht besser aus als auf dem Bild.'
      ELSE 'Sehr zufrieden! Top Qualität.'
    END
  ELSE content
END
WHERE language = 'de' AND random() < 0.5;

-- Add more varied French reviews
UPDATE product_reviews
SET content = CASE 
  WHEN random() < 0.2 THEN
    CASE (random() * 20)::int
      WHEN 0 THEN 'Très content! Livraison rapide et bonne qualité. C''est amusant à construire.'
      WHEN 1 THEN 'Top! Exactement ce qu''il faut pour un après-midi tranquille.'
      WHEN 2 THEN 'Bien emballé à l''arrivée. Set complet et semble solide.'
      WHEN 3 THEN 'Super set! Les détails sont vraiment beaux. Je recommande.'
      WHEN 4 THEN 'Pour le prix c''est vraiment super. Tout inclus, instructions claires.'
      WHEN 5 THEN 'C''est vraiment amusant! Ni trop difficile, ni trop facile.'
      WHEN 6 THEN 'Je suis ravi! Superbe résultat et agréable à construire.'
      WHEN 7 THEN 'Livraison rapide. Produit conforme. Tout est bien!'
      WHEN 8 THEN 'Beau set avec beaucoup de détails. A pris environ 3 heures.'
      WHEN 9 THEN 'Super cadeau! Très bien reçu. Monté tout de suite.'
      WHEN 10 THEN 'Bonne qualité! Tout s''emboîte parfaitement.'
      WHEN 11 THEN 'Belles couleurs et belle finition. Très content.'
      WHEN 12 THEN 'Maintenant bien exposé sur l''étagère. C''était un beau projet.'
      WHEN 13 THEN 'Super set! Je l''achèterais à nouveau.'
      WHEN 14 THEN 'Vraiment amusant à construire. Instructions claires.'
      WHEN 15 THEN 'Je suis très content. Bon rapport qualité-prix!'
      WHEN 16 THEN 'Super projet de week-end. C''était amusant!'
      WHEN 17 THEN 'Très beau! Tout complet, aucune pièce manquante.'
      WHEN 18 THEN 'Bon produit. Livraison rapide. Recommandé.'
      WHEN 19 THEN 'Vraiment super! Plus beau qu''en photo.'
      ELSE 'Très satisfait! Qualité top.'
    END
  ELSE content
END
WHERE language = 'fr' AND random() < 0.5;
