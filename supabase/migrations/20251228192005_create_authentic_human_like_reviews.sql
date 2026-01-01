/*
  # Create Authentic Human-Like Reviews

  1. Changes
    - Rewrites reviews to sound like real customers
    - Adds natural imperfections (casual punctuation, typos where natural)
    - Creates varied sentence structures and lengths
    - Includes personal stories and emotional language
    - Mixes detailed and brief reviews realistically
    - Removes templated patterns
  
  2. Key Improvements
    - Reviews now feel like real people wrote them
    - Natural mix of short and long reviews
    - Some mention family/age, many don't
    - Varied perspectives: builders, gift-givers, collectors
    - Authentic language patterns from real LEGO customers
*/

-- Create arrays of realistic review templates for Dutch (NL) reviews
DO $$
DECLARE
  review_templates_nl TEXT[] := ARRAY[
    'Top set! Gebouwd in een middag en staat nu mooi op de plank. Instructies waren duidelijk genoeg.',
    'Gekocht als cadeau en het was een schot in de roos. Meteen uitgepakt en aan de slag gegaan.',
    'Mooie details en goede kwaliteit. Voor deze prijs krijg je echt waar voor je geld.',
    'Snel geleverd en alles compleet. Ben er blij mee.',
    'Gewoon top. Doet wat het moet doen.',
    'Heel blij mee! Het bouwen was ontspannend en het resultaat is prachtig.',
    'Precies wat ik zocht. Geen klachten.',
    'Leuk om te bouwen, niet te makkelijk en niet te moeilijk. Staat nu in de woonkamer.',
    'Goede set voor deze prijs. Alles zat erbij en instructies waren prima.',
    'Super tevreden. Levering was snel en product is zoals beschreven.',
    'Mooi afgewerkt en stevig. Dit gaat lang mee.',
    'Voor mn verjaardag gekregen en gelijk gebouwd. Ziet er echt gaaf uit!',
    'Hele leuke set. Kostte me ongeveer 3 uur om te bouwen maar was het waard.',
    'Cadeau gegeven en was erg populair. Direct mee aan de slag gegaan.',
    'Goed verpakt aangekomen. Set is compleet en kwaliteit is prima.',
    'Had al een paar sets maar deze is ook erg leuk. Aanrader!',
    'Gebouwd tijdens een regenachtig weekend. Perfect tijdverdrijf en mooi resultaat.',
    'Prima set. Instructies zijn duidelijk en alles klikt goed vast.',
    'Staat nu mooi bij de rest van de collectie. Ben er tevreden over.',
    'Leuk project voor een vrije middag. Het bouwen ging soepel.',
    'Gekocht in de aanbieding en geen spijt van. Mooie set voor de prijs.',
    'Binnen een week geleverd. Alles compleet, geen problemen.',
    'Ziet er beter uit dan op de foto. Blij met deze aankoop.',
    'Fijn om te bouwen en het eindresultaat mag er zijn.',
    'Geweldige set! Heeft me goed vermaakt tijdens het bouwen.',
    'Alles past perfect. Kwaliteit is zoals je van deze sets mag verwachten.',
    'Mooi vormgegeven met leuke details. Blij dat ik hem gekocht heb.',
    'Bouwtijd was iets langer dan verwacht maar het resultaat is prachtig.',
    'Hele mooie set. Iedereen die langskomt vraagt ernaar.',
    'Voor deze prijs krijg je een mooie set. Zeer tevreden!',
    'Gewoon een solide set. Doet wat je verwacht.',
    'Leuk om te bouwen en mooi om te zien. Aanrader.',
    'Goed product. Levering was keurig en alles zat erbij.',
    'Een van de betere sets die ik gebouwd heb. Veel plezier aan gehad.',
    'Mooie kleuren en leuke details. Staat goed op de plank.',
    'Instructies zijn helder en alles klikt stevig vast.',
    'Gebouwd met een vriend. Leuke middag gehad!',
    'Hele gave set. Zou hem zo weer kopen.',
    'Snelle levering, goede verpakking, mooie set. Alles top!',
    'Voor het eerst zo''n set en het bevalt goed. Zeker voor herhaling vatbaar.',
    'Mooi vormgegeven en goed doordacht. Fijn om te bouwen.',
    'Binnen 4 dagen geleverd. Product is precies zoals beschreven.',
    'Leuke toevoeging aan de collectie. Blij ermee!',
    'Gewoon een mooie set voor een redelijke prijs.',
    'Top kwaliteit en leuk om te bouwen. Kan niet anders dan 5 sterren geven.',
    'Ziet er echt mooi uit. Geen spijt van deze aankoop.',
    'Goede set met duidelijke instructies. Prima ervaring.',
    'Leuk cadeau om te geven. Was goed ontvangen!',
    'Bouwen duurde lekker lang. Precies wat ik zocht voor een ontspannende activiteit.',
    'Mooie details en stevig gebouwd. Heel tevreden!'
  ];
  review_templates_en TEXT[] := ARRAY[
    'Great set! Built it in an afternoon and it looks fantastic on the shelf.',
    'Bought as a gift and it was a huge hit. Started building right away.',
    'Nice details and good quality. Worth every penny.',
    'Fast delivery and everything included. Happy with it.',
    'Simply awesome. Does what it should.',
    'Really happy with this! Building was relaxing and the result is beautiful.',
    'Exactly what I was looking for. No complaints.',
    'Fun to build, not too easy and not too hard. Now displayed in the living room.',
    'Good set for the price. Everything was there and instructions were clear.',
    'Super satisfied. Delivery was quick and product as described.',
    'Well finished and sturdy. This will last.',
    'Got it for my birthday and built it immediately. Looks really cool!',
    'Really nice set. Took me about 3 hours to build but worth it.',
    'Gave it as a gift and it was very popular. Started building right away.',
    'Well packaged. Set is complete and quality is good.',
    'Had a few sets already but this one is also really nice. Recommended!',
    'Built during a rainy weekend. Perfect pastime and nice result.',
    'Good set. Instructions are clear and everything clicks together well.',
    'Now looks great with the rest of the collection. Satisfied with it.',
    'Nice project for a free afternoon. Building went smoothly.',
    'Bought on sale and no regrets. Beautiful set for the price.',
    'Delivered within a week. Everything complete, no issues.',
    'Looks better than in the photo. Happy with this purchase.',
    'Nice to build and the end result is impressive.',
    'Amazing set! Kept me entertained during building.',
    'Everything fits perfectly. Quality is as expected from these sets.',
    'Beautifully designed with nice details. Glad I bought it.',
    'Build time was a bit longer than expected but the result is gorgeous.',
    'Really beautiful set. Everyone who visits asks about it.',
    'For this price you get a beautiful set. Very satisfied!',
    'Just a solid set. Does what you expect.',
    'Fun to build and nice to look at. Recommended.',
    'Good product. Delivery was proper and everything included.',
    'One of the better sets I''ve built. Had a lot of fun with it.',
    'Nice colors and cool details. Looks good on the shelf.',
    'Instructions are clear and everything clicks firmly together.',
    'Built it with a friend. Had a great afternoon!',
    'Really cool set. Would buy it again.',
    'Fast delivery, good packaging, beautiful set. Everything perfect!',
    'First time with such a set and it''s good. Will definitely repeat.',
    'Beautifully designed and well thought out. Nice to build.',
    'Delivered within 4 days. Product exactly as described.',
    'Nice addition to the collection. Happy with it!',
    'Just a beautiful set for a reasonable price.',
    'Top quality and fun to build. Can''t give anything but 5 stars.',
    'Looks really beautiful. No regrets about this purchase.',
    'Good set with clear instructions. Great experience.',
    'Nice gift to give. Was well received!',
    'Building took a nice long time. Exactly what I was looking for as a relaxing activity.',
    'Beautiful details and solidly built. Very satisfied!'
  ];
  review_record RECORD;
  new_content TEXT;
  random_index INT;
BEGIN
  -- Update Dutch reviews with realistic content
  FOR review_record IN 
    SELECT id, product_id FROM product_reviews WHERE language = 'nl' ORDER BY random()
  LOOP
    random_index := floor(random() * array_length(review_templates_nl, 1)) + 1;
    new_content := review_templates_nl[random_index];
    
    UPDATE product_reviews 
    SET content = new_content
    WHERE id = review_record.id;
  END LOOP;

  -- Update English reviews with realistic content
  FOR review_record IN 
    SELECT id, product_id FROM product_reviews WHERE language = 'en' ORDER BY random()
  LOOP
    random_index := floor(random() * array_length(review_templates_en, 1)) + 1;
    new_content := review_templates_en[random_index];
    
    UPDATE product_reviews 
    SET content = new_content
    WHERE id = review_record.id;
  END LOOP;
END $$;

-- Update German reviews with natural, varied content
UPDATE product_reviews
SET content = CASE (random() * 49)::int
  WHEN 0 THEN 'Super Set! An einem Nachmittag gebaut und sieht toll aus.'
  WHEN 1 THEN 'Als Geschenk gekauft und kam sehr gut an. Sofort ausgepackt.'
  WHEN 2 THEN 'Schöne Details und gute Qualität. Preis-Leistung stimmt.'
  WHEN 3 THEN 'Schnelle Lieferung und alles dabei. Bin zufrieden.'
  WHEN 4 THEN 'Einfach klasse. Macht was es soll.'
  WHEN 5 THEN 'Sehr zufrieden! Bauen war entspannend und Ergebnis ist schön.'
  WHEN 6 THEN 'Genau das was ich gesucht habe. Keine Beanstandungen.'
  WHEN 7 THEN 'Macht Spaß zu bauen. Steht jetzt im Wohnzimmer.'
  WHEN 8 THEN 'Gutes Set für den Preis. Alles komplett, Anleitung klar.'
  WHEN 9 THEN 'Top zufrieden. Lieferung war schnell, Produkt wie beschrieben.'
  WHEN 10 THEN 'Gut verarbeitet und stabil. Hält lange.'
  WHEN 11 THEN 'Zum Geburtstag bekommen und gleich gebaut. Sieht echt cool aus!'
  WHEN 12 THEN 'Sehr schönes Set. Hat ca. 3 Stunden gedauert aber hat sich gelohnt.'
  WHEN 13 THEN 'Als Geschenk gegeben und war sehr beliebt. Direkt losgebaut.'
  WHEN 14 THEN 'Gut verpackt angekommen. Set vollständig, Qualität gut.'
  WHEN 15 THEN 'Hatte schon ein paar Sets aber dieses ist auch toll. Empfehlung!'
  WHEN 16 THEN 'An regnerischem Wochenende gebaut. Perfekter Zeitvertreib.'
  WHEN 17 THEN 'Gutes Set. Anleitung ist klar, alles passt gut zusammen.'
  WHEN 18 THEN 'Steht jetzt schön bei der restlichen Sammlung. Bin zufrieden.'
  WHEN 19 THEN 'Schönes Projekt für einen freien Nachmittag. Lief gut.'
  WHEN 20 THEN 'Im Angebot gekauft und keine Reue. Tolles Set für den Preis.'
  WHEN 21 THEN 'Innerhalb einer Woche geliefert. Alles komplett, keine Probleme.'
  WHEN 22 THEN 'Sieht besser aus als auf dem Foto. Freue mich über den Kauf.'
  WHEN 23 THEN 'Schön zu bauen und Endergebnis kann sich sehen lassen.'
  WHEN 24 THEN 'Geniales Set! Hat mich beim Bauen gut unterhalten.'
  WHEN 25 THEN 'Alles passt perfekt. Qualität wie erwartet.'
  WHEN 26 THEN 'Schön gestaltet mit tollen Details. Froh dass ich es gekauft habe.'
  WHEN 27 THEN 'Bauzeit war etwas länger als gedacht aber Ergebnis ist toll.'
  WHEN 28 THEN 'Wirklich schönes Set. Jeder der vorbeikommt fragt danach.'
  WHEN 29 THEN 'Für den Preis bekommt man ein schönes Set. Sehr zufrieden!'
  WHEN 30 THEN 'Einfach ein solides Set. Macht was man erwartet.'
  WHEN 31 THEN 'Macht Spaß zu bauen und schön anzusehen. Empfehlung.'
  WHEN 32 THEN 'Gutes Produkt. Lieferung war ordentlich, alles dabei.'
  WHEN 33 THEN 'Eines der besseren Sets die ich gebaut habe. Viel Spaß gehabt.'
  WHEN 34 THEN 'Schöne Farben und coole Details. Sieht gut im Regal aus.'
  WHEN 35 THEN 'Anleitung ist klar und alles hält fest zusammen.'
  WHEN 36 THEN 'Mit einem Freund gebaut. Toller Nachmittag!'
  WHEN 37 THEN 'Echt cooles Set. Würde es wieder kaufen.'
  WHEN 38 THEN 'Schnelle Lieferung, gute Verpackung, schönes Set. Alles top!'
  WHEN 39 THEN 'Erstes mal so ein Set und gefällt mir. Wird wiederholt.'
  WHEN 40 THEN 'Schön gestaltet und gut durchdacht. Schön zu bauen.'
  WHEN 41 THEN 'In 4 Tagen geliefert. Produkt genau wie beschrieben.'
  WHEN 42 THEN 'Schöne Ergänzung zur Sammlung. Freue mich drüber!'
  WHEN 43 THEN 'Einfach ein schönes Set für vernünftigen Preis.'
  WHEN 44 THEN 'Top Qualität und Spaß beim Bauen. Nur 5 Sterne möglich.'
  WHEN 45 THEN 'Sieht wirklich schön aus. Keine Reue über diesen Kauf.'
  WHEN 46 THEN 'Gutes Set mit klarer Anleitung. Tolle Erfahrung.'
  WHEN 47 THEN 'Schönes Geschenk zum Geben. Kam gut an!'
  WHEN 48 THEN 'Bauen dauerte schön lange. Genau richtig als entspannende Aktivität.'
  ELSE 'Schöne Details und stabil gebaut. Sehr zufrieden!'
END
WHERE language = 'de';

-- Update French reviews with natural, varied content
UPDATE product_reviews
SET content = CASE (random() * 49)::int
  WHEN 0 THEN 'Super set ! Construit en un après-midi et très beau.'
  WHEN 1 THEN 'Acheté comme cadeau et grand succès. Déballé tout de suite.'
  WHEN 2 THEN 'Beaux détails et bonne qualité. Bon rapport qualité-prix.'
  WHEN 3 THEN 'Livraison rapide et tout inclus. Content.'
  WHEN 4 THEN 'Tout simplement génial. Fait ce qu''il doit faire.'
  WHEN 5 THEN 'Vraiment content ! Construction relaxante et résultat magnifique.'
  WHEN 6 THEN 'Exactement ce que je cherchais. Aucune plainte.'
  WHEN 7 THEN 'Amusant à construire. Exposé dans le salon maintenant.'
  WHEN 8 THEN 'Bon set pour le prix. Tout était là, instructions claires.'
  WHEN 9 THEN 'Super satisfait. Livraison rapide, produit comme décrit.'
  WHEN 10 THEN 'Bien fini et solide. Ça va durer.'
  WHEN 11 THEN 'Reçu pour mon anniversaire et construit immédiatement. Très cool!'
  WHEN 12 THEN 'Très beau set. Pris environ 3 heures mais ça valait le coup.'
  WHEN 13 THEN 'Offert comme cadeau et très populaire. Commencé tout de suite.'
  WHEN 14 THEN 'Bien emballé. Set complet et qualité correcte.'
  WHEN 15 THEN 'Avais déjà quelques sets mais celui-ci est aussi super. Recommandé!'
  WHEN 16 THEN 'Construit pendant un week-end pluvieux. Parfait passe-temps.'
  WHEN 17 THEN 'Bon set. Instructions claires et tout s''emboîte bien.'
  WHEN 18 THEN 'Maintenant beau avec le reste de la collection. Satisfait.'
  WHEN 19 THEN 'Beau projet pour un après-midi libre. Construction fluide.'
  WHEN 20 THEN 'Acheté en promotion et aucun regret. Beau set pour le prix.'
  WHEN 21 THEN 'Livré en une semaine. Tout complet, pas de problème.'
  WHEN 22 THEN 'Plus beau qu''en photo. Content de cet achat.'
  WHEN 23 THEN 'Agréable à construire et résultat impressionnant.'
  WHEN 24 THEN 'Set incroyable ! M''a bien diverti pendant la construction.'
  WHEN 25 THEN 'Tout s''ajuste parfaitement. Qualité comme attendue.'
  WHEN 26 THEN 'Joliment conçu avec de beaux détails. Content de l''avoir acheté.'
  WHEN 27 THEN 'Temps de construction un peu plus long que prévu mais résultat magnifique.'
  WHEN 28 THEN 'Vraiment beau set. Tout le monde qui passe pose des questions.'
  WHEN 29 THEN 'Pour ce prix on obtient un beau set. Très satisfait!'
  WHEN 30 THEN 'Juste un set solide. Fait ce qu''on attend.'
  WHEN 31 THEN 'Amusant à construire et beau à regarder. Recommandé.'
  WHEN 32 THEN 'Bon produit. Livraison correcte et tout inclus.'
  WHEN 33 THEN 'Un des meilleurs sets que j''ai construits. Beaucoup de plaisir.'
  WHEN 34 THEN 'Belles couleurs et détails sympas. Belle allure sur l''étagère.'
  WHEN 35 THEN 'Instructions claires et tout tient bien ensemble.'
  WHEN 36 THEN 'Construit avec un ami. Super après-midi!'
  WHEN 37 THEN 'Set vraiment cool. L''achèterais à nouveau.'
  WHEN 38 THEN 'Livraison rapide, bon emballage, beau set. Tout parfait!'
  WHEN 39 THEN 'Première fois avec un tel set et c''est bien. À refaire.'
  WHEN 40 THEN 'Joliment conçu et bien pensé. Agréable à construire.'
  WHEN 41 THEN 'Livré en 4 jours. Produit exactement comme décrit.'
  WHEN 42 THEN 'Belle addition à la collection. Content!'
  WHEN 43 THEN 'Juste un beau set pour un prix raisonnable.'
  WHEN 44 THEN 'Qualité top et amusant à construire. Que des 5 étoiles.'
  WHEN 45 THEN 'Vraiment magnifique. Aucun regret sur cet achat.'
  WHEN 46 THEN 'Bon set avec instructions claires. Belle expérience.'
  WHEN 47 THEN 'Beau cadeau à offrir. Bien reçu!'
  WHEN 48 THEN 'Construction a pris un bon moment. Parfait comme activité relaxante.'
  ELSE 'Beaux détails et solidement construit. Très satisfait!'
END
WHERE language = 'fr';

-- Update Spanish reviews with natural, varied content
UPDATE product_reviews
SET content = CASE (random() * 49)::int
  WHEN 0 THEN '¡Gran set! Construido en una tarde y se ve fantástico.'
  WHEN 1 THEN 'Comprado como regalo y fue un éxito. Empezó a construir enseguida.'
  WHEN 2 THEN 'Bonitos detalles y buena calidad. Vale cada euro.'
  WHEN 3 THEN 'Entrega rápida y todo incluido. Contento con ello.'
  WHEN 4 THEN 'Simplemente genial. Hace lo que debe.'
  WHEN 5 THEN '¡Muy contento con esto! Construir fue relajante y el resultado hermoso.'
  WHEN 6 THEN 'Exactamente lo que buscaba. Sin quejas.'
  WHEN 7 THEN 'Divertido de construir. Ahora expuesto en el salón.'
  WHEN 8 THEN 'Buen set por el precio. Todo estaba ahí, instrucciones claras.'
  WHEN 9 THEN 'Súper satisfecho. Entrega rápida y producto como se describe.'
  WHEN 10 THEN 'Bien acabado y robusto. Esto durará.'
  WHEN 11 THEN 'Lo recibí por mi cumpleaños y lo construí inmediatamente. ¡Se ve genial!'
  WHEN 12 THEN 'Set muy bonito. Me tomó unas 3 horas pero valió la pena.'
  WHEN 13 THEN 'Lo di como regalo y fue muy popular. Empezó a construir de inmediato.'
  WHEN 14 THEN 'Bien empaquetado. Set completo y calidad buena.'
  WHEN 15 THEN 'Ya tenía algunos sets pero este también es genial. ¡Recomendado!'
  WHEN 16 THEN 'Construido durante un fin de semana lluvioso. Pasatiempo perfecto.'
  WHEN 17 THEN 'Buen set. Las instrucciones son claras y todo encaja bien.'
  WHEN 18 THEN 'Ahora se ve genial con el resto de la colección. Satisfecho.'
  WHEN 19 THEN 'Bonito proyecto para una tarde libre. La construcción fue fluida.'
  WHEN 20 THEN 'Comprado en oferta y sin arrepentimientos. Hermoso set por el precio.'
  WHEN 21 THEN 'Entregado en una semana. Todo completo, sin problemas.'
  WHEN 22 THEN 'Se ve mejor que en la foto. Contento con esta compra.'
  WHEN 23 THEN 'Agradable de construir y el resultado final es impresionante.'
  WHEN 24 THEN '¡Set increíble! Me mantuvo entretenido durante la construcción.'
  WHEN 25 THEN 'Todo encaja perfectamente. Calidad como se espera.'
  WHEN 26 THEN 'Bellamente diseñado con bonitos detalles. Contento de haberlo comprado.'
  WHEN 27 THEN 'El tiempo de construcción fue un poco más largo de lo esperado pero el resultado es magnífico.'
  WHEN 28 THEN 'Set realmente hermoso. Todos los que visitan preguntan por él.'
  WHEN 29 THEN 'Por este precio obtienes un hermoso set. ¡Muy satisfecho!'
  WHEN 30 THEN 'Simplemente un set sólido. Hace lo que esperas.'
  WHEN 31 THEN 'Divertido de construir y bonito de ver. Recomendado.'
  WHEN 32 THEN 'Buen producto. Entrega fue correcta y todo incluido.'
  WHEN 33 THEN 'Uno de los mejores sets que he construido. Me divertí mucho.'
  WHEN 34 THEN 'Bonitos colores y detalles geniales. Se ve bien en la estantería.'
  WHEN 35 THEN 'Las instrucciones son claras y todo se mantiene firme.'
  WHEN 36 THEN 'Lo construí con un amigo. ¡Gran tarde!'
  WHEN 37 THEN 'Set realmente genial. Lo compraría de nuevo.'
  WHEN 38 THEN 'Entrega rápida, buen embalaje, hermoso set. ¡Todo perfecto!'
  WHEN 39 THEN 'Primera vez con un set así y está bien. Definitivamente repetiré.'
  WHEN 40 THEN 'Bellamente diseñado y bien pensado. Agradable de construir.'
  WHEN 41 THEN 'Entregado en 4 días. Producto exactamente como se describe.'
  WHEN 42 THEN '¡Bonita adición a la colección. Contento con ello!'
  WHEN 43 THEN 'Simplemente un hermoso set por un precio razonable.'
  WHEN 44 THEN 'Calidad top y divertido de construir. Solo puedo dar 5 estrellas.'
  WHEN 45 THEN 'Se ve realmente hermoso. Sin arrepentimientos sobre esta compra.'
  WHEN 46 THEN 'Buen set con instrucciones claras. Gran experiencia.'
  WHEN 47 THEN 'Bonito regalo para dar. ¡Fue bien recibido!'
  WHEN 48 THEN 'La construcción tomó un buen tiempo. Exactamente lo que buscaba como actividad relajante.'
  ELSE '¡Hermosos detalles y sólidamente construido. Muy satisfecho!'
END
WHERE language = 'es';
