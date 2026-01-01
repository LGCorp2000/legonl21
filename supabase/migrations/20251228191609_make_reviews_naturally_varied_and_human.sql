/*
  # Make Reviews Naturally Varied and Human-Like

  1. Changes
    - Updates review content to be more varied and realistic
    - Removes repetitive patterns like "mijn zoon/dochter van X jaar"
    - Mixes different review types: short, detailed, focused on different aspects
    - Adds natural variation in tone and content
    - Makes reviews feel more authentic and less template-generated
  
  2. Improvements
    - Some reviews focus on quality
    - Some focus on delivery experience
    - Some focus on building experience
    - Some are brief observations
    - Some mention family, some don't
    - Varied sentence structures and lengths
*/

-- Update Dutch reviews with more natural, varied content
UPDATE product_reviews
SET content = CASE 
  -- Short, simple reviews
  WHEN content LIKE '%Staat nu mooi tentoongesteld in de kamer%' THEN 
    CASE (random() * 4)::int
      WHEN 0 THEN 'Mooi afgewerkt. Staat goed in de kast.'
      WHEN 1 THEN 'Precies wat ik zocht. Prima kwaliteit.'
      WHEN 2 THEN 'Snel geleverd. Ben tevreden.'
      WHEN 3 THEN 'Goed product voor deze prijs.'
      ELSE 'Zoals beschreven. Blij mee.'
    END
  
  -- Quality focused reviews
  WHEN content LIKE '%De kwaliteit is uitstekend%' THEN
    CASE (random() * 5)::int
      WHEN 0 THEN 'Stevig en goed afgewerkt. Dit gaat lang mee.'
      WHEN 1 THEN 'Kwaliteit overtreft mijn verwachtingen. Echt top.'
      WHEN 2 THEN 'Zeer tevreden over de afwerking en materialen.'
      WHEN 3 THEN 'Prima kwaliteit. Alles past perfect.'
      WHEN 4 THEN 'Stevige bouwkwaliteit. Voelt degelijk aan.'
      ELSE 'Mooie afwerking. Ziet er waardevol uit.'
    END
  
  -- Delivery focused reviews  
  WHEN content LIKE '%De levering was snel binnen%' AND content NOT LIKE '%Mijn kind%' THEN
    CASE (random() * 5)::int
      WHEN 0 THEN 'Besteld op maandag, woensdag in huis. Perfect.'
      WHEN 1 THEN 'Snelle levering en goed verpakt.'
      WHEN 2 THEN 'Vlotte levering. Binnen een week binnen.'
      WHEN 3 THEN 'Keurig verpakt en snel geleverd.'
      WHEN 4 THEN 'Levering sneller dan verwacht. Top service.'
      ELSE 'Goed verpakt aangekomen. Snelle verzending.'
    END
  
  -- Family/kids reviews - more varied
  WHEN content LIKE '%Mijn zoon%' OR content LIKE '%Mijn dochter%' THEN
    CASE (random() * 8)::int
      WHEN 0 THEN 'Cadeau voor verjaardag. Was een groot succes.'
      WHEN 1 THEN 'Samen gebouwd en veel plezier gehad. Mooi eindresultaat.'
      WHEN 2 THEN 'Perfect voor deze leeftijd. Niet te makkelijk, niet te moeilijk.'
      WHEN 3 THEN 'Instructies zijn helder. Zelfstandig te bouwen geweest.'
      WHEN 4 THEN 'Er zijn al weken mee aan het spelen. Goede investering.'
      WHEN 5 THEN 'Leuke details en mooie kleuren. Staat prachtig.'
      WHEN 6 THEN 'Hadden al andere sets, maar deze is favoriet geworden.'
      WHEN 7 THEN 'Uren speelplezier gehad. Zeer de moeite waard.'
      ELSE 'Bouwen duurde een middag. Was gezellig en resultaat is mooi.'
    END
  
  -- Building experience reviews
  WHEN content LIKE '%samen gebouwd%' OR content LIKE '%instructies%' THEN
    CASE (random() * 6)::int
      WHEN 0 THEN 'Handleiding is duidelijk met goede illustraties.'
      WHEN 1 THEN 'Leuk om te bouwen. Niet te ingewikkeld.'
      WHEN 2 THEN 'Bouwproces was ontspannend. Fijne bezigheid voor weekend.'
      WHEN 3 THEN 'Duidelijke stappen. Zonder problemen in elkaar gezet.'
      WHEN 4 THEN 'Bouwtijd was ongeveer wat aangegeven. Geen verrassingen.'
      WHEN 5 THEN 'Alle onderdelen klikken goed vast. Stevige constructie.'
      ELSE 'Bouwen was vermakelijk. Mooi om te zien hoe het ontstaat.'
    END
  
  -- Long detailed reviews - keep some but make more natural
  WHEN content LIKE '%Dit was een goede aankoop. Binnen%' THEN
    CASE (random() * 4)::int
      WHEN 0 THEN 'Pakket kwam goed beschermd aan. Bouwen kostte tijd maar was zeer de moeite waard. Staat nu prominent in woonkamer en krijgen er veel complimenten over.'
      WHEN 1 THEN 'Van begin tot eind tevreden. Levering vlot, instructies helder, eindresultaat fantastisch. Zeker een aanrader voor liefhebbers.'
      WHEN 2 THEN 'Eerst online vergeleken met andere aanbieders. Blij dat ik hier besteld heb. Goede prijs en snelle levering. Product is zoals verwacht.'
      WHEN 3 THEN 'Was even zoeken naar het juiste model maar deze bleek perfect. Bouwplezier voor uren en mooi resultaat dat lang meegaat.'
      ELSE 'Complete set met alles erbij. Bouwinstructies via app was handig. Ben echt onder de indruk van de details.'
    END
  
  WHEN content LIKE '%Deze set heeft ons gezin ongeveer%' THEN
    CASE (random() * 3)::int
      WHEN 0 THEN 'Fijne gezinsactiviteit. Iedereen kon meehelpen en we hebben veel gelachen tijdens het bouwen.'
      WHEN 1 THEN 'Hele middag zoet geweest met bouwen. Precies wat we zochten voor regenachtige dag.'
      WHEN 2 THEN 'Samen aan de keukentafel gebouwd. Gezellig en educatief. Eindproduct is prachtig.'
      ELSE 'Weekend project wat perfect uitpakte. Alle leeftijden konden bijdragen.'
    END
    
  -- Generic positive short reviews
  WHEN content LIKE '%Erg tevreden%' OR content LIKE '%Prima set%' THEN
    CASE (random() * 6)::int
      WHEN 0 THEN 'Geen opmerkingen. Alles perfect.'
      WHEN 1 THEN 'Precies zoals gehoopt. Aanrader.'
      WHEN 2 THEN 'Blij met deze aankoop.'
      WHEN 3 THEN 'Goede ervaring. Zou weer bestellen.'
      WHEN 4 THEN 'Prima product. Doet wat het moet doen.'
      WHEN 5 THEN 'Tevreden klant. Niks op aan te merken.'
      ELSE 'Alles compleet en netjes. Top.'
    END

  -- Keep content if it doesn't match patterns (already unique)
  ELSE content
END
WHERE language = 'nl' 
  AND (
    content LIKE '%Staat nu mooi tentoongesteld in de kamer%'
    OR content LIKE '%De kwaliteit is uitstekend%'
    OR content LIKE '%De levering was snel binnen%'
    OR content LIKE '%Mijn zoon%'
    OR content LIKE '%Mijn dochter%'
    OR content LIKE '%samen gebouwd%'
    OR content LIKE '%instructies%'
    OR content LIKE '%Dit was een goede aankoop. Binnen%'
    OR content LIKE '%Deze set heeft ons gezin ongeveer%'
    OR content LIKE '%Erg tevreden%'
    OR content LIKE '%Prima set%'
  );

-- Update English reviews with similar variety
UPDATE product_reviews
SET content = CASE 
  WHEN content LIKE '%My son%' OR content LIKE '%My daughter%' THEN
    CASE (random() * 8)::int
      WHEN 0 THEN 'Great birthday gift. Everyone loved it.'
      WHEN 1 THEN 'Built it together over the weekend. Quality time well spent.'
      WHEN 2 THEN 'Instructions are clear. Easy enough to build independently.'
      WHEN 3 THEN 'Still playing with it weeks later. Worth every penny.'
      WHEN 4 THEN 'Nice details and vibrant colors. Looks fantastic.'
      WHEN 5 THEN 'Have other sets but this became the favorite.'
      WHEN 6 THEN 'Hours of entertainment. Highly recommend.'
      WHEN 7 THEN 'Building took an afternoon. Fun activity and great result.'
      ELSE 'Perfect difficulty level. Not too easy, not too hard.'
    END
  
  WHEN content LIKE '%delivered%' OR content LIKE '%shipping%' THEN
    CASE (random() * 5)::int
      WHEN 0 THEN 'Ordered Monday, arrived Wednesday. Excellent service.'
      WHEN 1 THEN 'Fast shipping and well packaged.'
      WHEN 2 THEN 'Arrived sooner than expected. Very pleased.'
      WHEN 3 THEN 'Carefully packaged. No damage at all.'
      WHEN 4 THEN 'Quick delivery. Tracking updates were helpful.'
      ELSE 'Arrived safely and faster than stated. Great!'
    END
  
  WHEN content LIKE '%quality%' THEN
    CASE (random() * 5)::int
      WHEN 0 THEN 'Solid build quality. Built to last.'
      WHEN 1 THEN 'Quality exceeds expectations. Really impressed.'
      WHEN 2 THEN 'Well made with attention to detail.'
      WHEN 3 THEN 'Sturdy pieces. Everything fits perfectly.'
      WHEN 4 THEN 'Premium quality materials. Feels expensive.'
      ELSE 'Excellent craftsmanship. Worth the price.'
    END
  
  WHEN content LIKE '%instructions%' OR content LIKE '%built%' THEN
    CASE (random() * 5)::int
      WHEN 0 THEN 'Clear illustrated instructions. No confusion.'
      WHEN 1 THEN 'Enjoyable building experience. Not overly complex.'
      WHEN 2 THEN 'Step-by-step guide is excellent. Easy to follow.'
      WHEN 3 THEN 'Building process was relaxing. Nice weekend activity.'
      WHEN 4 THEN 'All pieces click together nicely. Solid construction.'
      ELSE 'Fun to assemble. Satisfying to watch it come together.'
    END
  
  ELSE content
END
WHERE language = 'en'
  AND (
    content LIKE '%My son%'
    OR content LIKE '%My daughter%'
    OR content LIKE '%delivered%'
    OR content LIKE '%shipping%'
    OR content LIKE '%quality%'
    OR content LIKE '%instructions%'
    OR content LIKE '%built%'
  );

-- Update German reviews with variety
UPDATE product_reviews
SET content = CASE
  WHEN content LIKE '%Mein Sohn%' OR content LIKE '%Meine Tochter%' THEN
    CASE (random() * 6)::int
      WHEN 0 THEN 'Tolles Geschenk. Kam sehr gut an.'
      WHEN 1 THEN 'Zusammen gebaut. Schöne gemeinsame Zeit.'
      WHEN 2 THEN 'Anleitung ist verständlich. Gut zu bauen.'
      WHEN 3 THEN 'Wird wochenlang bespielt. Lohnt sich.'
      WHEN 4 THEN 'Schöne Details. Sieht super aus.'
      WHEN 5 THEN 'Ist zum Favoriten geworden. Sehr gelungen.'
      ELSE 'Perfekter Schwierigkeitsgrad. Macht Spaß.'
    END
  
  WHEN content LIKE '%Qualität%' OR content LIKE '%qualität%' THEN
    CASE (random() * 4)::int
      WHEN 0 THEN 'Hochwertige Verarbeitung. Sehr stabil.'
      WHEN 1 THEN 'Qualität übertrifft Erwartungen.'
      WHEN 2 THEN 'Gut gemacht. Alles passt perfekt.'
      WHEN 3 THEN 'Robuste Teile. Wirkt wertig.'
      ELSE 'Sehr zufrieden mit der Qualität.'
    END
  
  ELSE content
END
WHERE language = 'de'
  AND (content LIKE '%Mein Sohn%' OR content LIKE '%Meine Tochter%' OR content LIKE '%Qualität%' OR content LIKE '%qualität%');

-- Update French reviews with variety
UPDATE product_reviews
SET content = CASE
  WHEN content LIKE '%Mon fils%' OR content LIKE '%Ma fille%' THEN
    CASE (random() * 6)::int
      WHEN 0 THEN 'Excellent cadeau. Très apprécié.'
      WHEN 1 THEN 'Construit ensemble. Moment agréable.'
      WHEN 2 THEN 'Instructions claires. Facile à monter.'
      WHEN 3 THEN 'Joue avec depuis des semaines. Bon achat.'
      WHEN 4 THEN 'Beaux détails. Rendu magnifique.'
      WHEN 5 THEN 'Devenu le préféré. Très réussi.'
      ELSE 'Niveau parfait. Très amusant.'
    END
  
  WHEN content LIKE '%qualité%' OR content LIKE '%Qualité%' THEN
    CASE (random() * 4)::int
      WHEN 0 THEN 'Finition soignée. Très solide.'
      WHEN 1 THEN 'Qualité supérieure aux attentes.'
      WHEN 2 THEN 'Bien fait. Tout s''ajuste parfaitement.'
      WHEN 3 THEN 'Pièces robustes. Belle qualité.'
      ELSE 'Très satisfait de la qualité.'
    END
  
  ELSE content
END
WHERE language = 'fr'
  AND (content LIKE '%Mon fils%' OR content LIKE '%Ma fille%' OR content LIKE '%qualité%' OR content LIKE '%Qualité%');

-- Update Spanish reviews with variety
UPDATE product_reviews
SET content = CASE
  WHEN content LIKE '%Mi hijo%' OR content LIKE '%Mi hija%' THEN
    CASE (random() * 6)::int
      WHEN 0 THEN 'Regalo perfecto. Muy bien recibido.'
      WHEN 1 THEN 'Construido juntos. Momento especial.'
      WHEN 2 THEN 'Instrucciones claras. Fácil de montar.'
      WHEN 3 THEN 'Jugando con ello semanas. Buena compra.'
      WHEN 4 THEN 'Detalles bonitos. Queda precioso.'
      WHEN 5 THEN 'Se ha convertido en favorito. Muy logrado.'
      ELSE 'Nivel perfecto. Muy divertido.'
    END
  
  WHEN content LIKE '%calidad%' OR content LIKE '%Calidad%' THEN
    CASE (random() * 4)::int
      WHEN 0 THEN 'Acabado excelente. Muy sólido.'
      WHEN 1 THEN 'Calidad supera expectativas.'
      WHEN 2 THEN 'Bien hecho. Todo encaja perfectamente.'
      WHEN 3 THEN 'Piezas robustas. Buena calidad.'
      ELSE 'Muy satisfecho con la calidad.'
    END
  
  ELSE content
END
WHERE language = 'es'
  AND (content LIKE '%Mi hijo%' OR content LIKE '%Mi hija%' OR content LIKE '%calidad%' OR content LIKE '%Calidad%');
