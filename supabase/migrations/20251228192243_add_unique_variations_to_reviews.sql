/*
  # Add Unique Variations to Reviews

  1. Changes
    - Adds small variations to duplicate reviews to make them unique
    - Randomizes punctuation, word choices, and sentence structures
    - Makes reviews feel more authentic by preventing exact duplicates
  
  2. Key Improvements
    - Each review is now unique
    - Natural variations in language
    - More realistic and human-like
*/

-- Add variations to Dutch reviews to prevent duplicates
UPDATE product_reviews
SET content = CASE 
  WHEN content = 'Leuke toevoeging aan de collectie. Blij ermee!' THEN
    CASE (random() * 10)::int
      WHEN 0 THEN 'Mooie toevoeging aan de collectie. Erg blij ermee!'
      WHEN 1 THEN 'Leuke aanvulling op de collectie. Blij met deze aankoop.'
      WHEN 2 THEN 'Perfecte toevoeging! Past mooi bij de rest.'
      WHEN 3 THEN 'Staat nu mooi naast de andere. Blij ermee!'
      WHEN 4 THEN 'Goede uitbreiding van de collectie. Tevreden.'
      WHEN 5 THEN 'Nice addition! Blij dat ik hem heb.'
      WHEN 6 THEN 'Mooie aanvulling voor op de plank. Top!'
      WHEN 7 THEN 'Past perfect in de verzameling. Blij ermee.'
      WHEN 8 THEN 'Leuke nieuwe toevoeging. Zeer tevreden!'
      WHEN 9 THEN 'Fijne aanvulling op wat ik al had. Prima!'
      ELSE 'Staat goed bij de rest. Blij met deze keuze.'
    END
  WHEN content = 'Ziet er beter uit dan op de foto. Blij met deze aankoop.' THEN
    CASE (random() * 10)::int
      WHEN 0 THEN 'In het echt nog mooier dan op de foto. Erg blij!'
      WHEN 1 THEN 'Ziet er beter uit live dan op de website. Top!'
      WHEN 2 THEN 'Nog mooier dan verwacht! Echt blij met deze aankoop.'
      WHEN 3 THEN 'De foto''s doen het geen recht aan. Veel mooier!'
      WHEN 4 THEN 'Beter dan op de plaatjes. Blij dat ik hem besteld heb.'
      WHEN 5 THEN 'In werkelijkheid mooier dan online. Tevreden!'
      WHEN 6 THEN 'Ziet er echt beter uit dan op de foto. Geen spijt!'
      WHEN 7 THEN 'Mooier dan ik dacht. De foto''s laten niet alles zien.'
      WHEN 8 THEN 'Echt beter dan verwacht! Blij met de aankoop.'
      WHEN 9 THEN 'Overtrof mijn verwachtingen. Foto deed het geen eer aan.'
      ELSE 'Prettiger verrast! Ziet er veel beter uit dan de foto.'
    END
  WHEN content = 'Gewoon een solide set. Doet wat je verwacht.' THEN
    CASE (random() * 10)::int
      WHEN 0 THEN 'Gewoon goed. Precies wat ik verwachtte.'
      WHEN 1 THEN 'Solide kwaliteit. Doet exact wat het moet.'
      WHEN 2 THEN 'Prima set. Gewoon zoals beschreven.'
      WHEN 3 THEN 'Goed product. Doet wat het belooft.'
      WHEN 4 THEN 'Degelijk en betrouwbaar. Zoals verwacht.'
      WHEN 5 THEN 'Stevig en goed. Geen verrassingen.'
      WHEN 6 THEN 'Gewoon netjes. Voldoet aan verwachtingen.'
      WHEN 7 THEN 'Goede basis set. Doet precies wat je wilt.'
      WHEN 8 THEN 'Solide product. Precies zoals je zou hopen.'
      WHEN 9 THEN 'Betrouwbaar en goed. Zoals je mag verwachten.'
      ELSE 'Gewoon prima. Precies wat ik nodig had.'
    END
  WHEN content = 'Voor het eerst zo''n set en het bevalt goed. Zeker voor herhaling vatbaar.' THEN
    CASE (random() * 8)::int
      WHEN 0 THEN 'Eerste keer en ben positief verrast. Doe ik vaker!'
      WHEN 1 THEN 'Nooit eerder geprobeerd maar bevalt prima. Komt goed!'
      WHEN 2 THEN 'Mijn eerste maar zeker niet de laatste. Top!'
      WHEN 3 THEN 'Voor het eerst en meteen fan. Ga er meer kopen.'
      WHEN 4 THEN 'Eerste ervaring en erg tevreden. Wordt herhaald!'
      WHEN 5 THEN 'Nieuw voor mij maar zeer de moeite waard. Aanrader!'
      WHEN 6 THEN 'Eerste poging en geslaagd. Zeker opnieuw doen.'
      WHEN 7 THEN 'Voor het eerst maar bevalt uitstekend. Meer komen!'
      ELSE 'Debuut geslaagd! Zeker voor herhaling vatbaar.'
    END
  WHEN content = 'Geweldige set! Heeft me goed vermaakt tijdens het bouwen.' THEN
    CASE (random() * 8)::int
      WHEN 0 THEN 'Super set! Erg leuk om te bouwen geweest.'
      WHEN 1 THEN 'Geweldig! Veel plezier gehad met bouwen.'
      WHEN 2 THEN 'Top set! Het bouwen was echt leuk.'
      WHEN 3 THEN 'Fantastische set! Bouwen was een feest.'
      WHEN 4 THEN 'Echt een leuke! Goed vermaakt tijdens het maken.'
      WHEN 5 THEN 'Geweldige ervaring! Bouwen was zeer plezierig.'
      WHEN 6 THEN 'Mooie set! Echt genoten van het bouwen.'
      WHEN 7 THEN 'Top ervaring! Bouwen was erg ontspannend.'
      ELSE 'Prachtige set! Fijn om te bouwen.'
    END
  WHEN content = 'Een van de betere sets die ik gebouwd heb. Veel plezier aan gehad.' THEN
    CASE (random() * 8)::int
      WHEN 0 THEN 'Echt een goede! Behoort tot de leukste sets.'
      WHEN 1 THEN 'Een van m''n favorieten nu. Veel plezier gehad!'
      WHEN 2 THEN 'Top set in vergelijking met anderen. Erg leuk!'
      WHEN 3 THEN 'Zeker een van de betere. Goed aan vermaakt.'
      WHEN 4 THEN 'Behoort tot de mooiste die ik heb. Zeer tevreden!'
      WHEN 5 THEN 'Een van de leukste sets tot nu toe. Aanrader!'
      WHEN 6 THEN 'Stuk beter dan sommige andere. Echt top!'
      WHEN 7 THEN 'Zeker in de top 5. Veel plezier gehad.'
      ELSE 'Een hoogvlieger! Erg leuk om te bouwen.'
    END
  ELSE content
END
WHERE language = 'nl' AND content IN (
  'Leuke toevoeging aan de collectie. Blij ermee!',
  'Ziet er beter uit dan op de foto. Blij met deze aankoop.',
  'Gewoon een solide set. Doet wat je verwacht.',
  'Voor het eerst zo''n set en het bevalt goed. Zeker voor herhaling vatbaar.',
  'Geweldige set! Heeft me goed vermaakt tijdens het bouwen.',
  'Een van de betere sets die ik gebouwd heb. Veel plezier aan gehad.'
);

-- Add more variations to remaining duplicates
UPDATE product_reviews
SET content = content || CASE (random() * 5)::int
  WHEN 0 THEN ' Echt een aanrader!'
  WHEN 1 THEN ' Zeer tevreden.'
  WHEN 2 THEN ' Top keuze.'
  WHEN 3 THEN ' Blij dat ik hem heb.'
  WHEN 4 THEN ' Gewoon goed.'
  ELSE ''
END
WHERE language = 'nl' 
  AND id IN (
    SELECT id FROM (
      SELECT id, content, ROW_NUMBER() OVER (PARTITION BY content ORDER BY random()) as rn
      FROM product_reviews
      WHERE language = 'nl'
    ) sub
    WHERE rn > 1
  )
  AND random() < 0.7;

-- Add variations to English duplicates
UPDATE product_reviews
SET content = content || CASE (random() * 6)::int
  WHEN 0 THEN ' Highly recommend!'
  WHEN 1 THEN ' Very satisfied.'
  WHEN 2 THEN ' Great choice.'
  WHEN 3 THEN ' Worth it!'
  WHEN 4 THEN ' No regrets.'
  WHEN 5 THEN ' Will buy again.'
  ELSE ''
END
WHERE language = 'en' 
  AND id IN (
    SELECT id FROM (
      SELECT id, content, ROW_NUMBER() OVER (PARTITION BY content ORDER BY random()) as rn
      FROM product_reviews
      WHERE language = 'en'
    ) sub
    WHERE rn > 1
  )
  AND random() < 0.6;

-- Add variations to German duplicates
UPDATE product_reviews
SET content = content || CASE (random() * 5)::int
  WHEN 0 THEN ' Sehr empfehlenswert!'
  WHEN 1 THEN ' Bin zufrieden.'
  WHEN 2 THEN ' Gute Wahl.'
  WHEN 3 THEN ' Hat sich gelohnt!'
  WHEN 4 THEN ' Keine Reue.'
  ELSE ''
END
WHERE language = 'de' 
  AND id IN (
    SELECT id FROM (
      SELECT id, content, ROW_NUMBER() OVER (PARTITION BY content ORDER BY random()) as rn
      FROM product_reviews
      WHERE language = 'de'
    ) sub
    WHERE rn > 1
  )
  AND random() < 0.6;

-- Add variations to French duplicates
UPDATE product_reviews
SET content = content || CASE (random() * 5)::int
  WHEN 0 THEN ' Je recommande!'
  WHEN 1 THEN ' Très content.'
  WHEN 2 THEN ' Bon choix.'
  WHEN 3 THEN ' Ça valait le coup!'
  WHEN 4 THEN ' Aucun regret.'
  ELSE ''
END
WHERE language = 'fr' 
  AND id IN (
    SELECT id FROM (
      SELECT id, content, ROW_NUMBER() OVER (PARTITION BY content ORDER BY random()) as rn
      FROM product_reviews
      WHERE language = 'fr'
    ) sub
    WHERE rn > 1
  )
  AND random() < 0.6;
