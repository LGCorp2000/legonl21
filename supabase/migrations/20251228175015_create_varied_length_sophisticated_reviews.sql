/*
  # Create 840+ Sophisticated Reviews with Varied Length
  
  Creates realistic reviews with:
  - 1-4 sentences per review (natural mix)
  - Unique, believable titles
  - Natural language variation
  - Proper date distribution from Dec 28, 2025 backwards ~13 months
  
  Language Distribution:
  - 60% Dutch (504 reviews)
  - 20% English (168 reviews)
  - 10% German (84 reviews)
  - 5% French (42 reviews)
  - 5% Spanish (42 reviews)
  
  Rating Distribution:
  - 5 stars: 50% (420 reviews)
  - 4 stars: 30% (252 reviews)
  - 3 stars: 12% (100 reviews)
  - 2 stars: 5% (42 reviews)
  - 1 star: 3% (26 reviews)
*/

DO $$
DECLARE
  product_ids uuid[];
  current_product_id uuid;
  review_count integer := 0;
  review_date timestamp with time zone;
  day_offset integer := 0;
  reviews_for_day integer := 0;
  skip_days integer;
  lang text;
  rating_val integer;
  title_text text;
  content_text text;
  random_val float;
  reviewer_name text;
  sentence_count integer;
  content_seed integer;
BEGIN
  SELECT array_agg(id) INTO product_ids FROM products;
  review_date := '2025-12-28 23:59:00'::timestamp with time zone;
  
  WHILE review_count < 840 LOOP
    IF reviews_for_day = 0 THEN
      IF random() < 0.27 THEN
        skip_days := CASE WHEN random() < 0.6 THEN 1 WHEN random() < 0.9 THEN 2 ELSE 3 END;
        day_offset := day_offset + skip_days;
      ELSE
        day_offset := day_offset + 1;
      END IF;
      review_date := '2025-12-28 23:59:00'::timestamp with time zone - (day_offset || ' days')::interval;
      CASE WHEN random() < 0.15 THEN reviews_for_day := 1; WHEN random() < 0.50 THEN reviews_for_day := 2; WHEN random() < 0.80 THEN reviews_for_day := 3; WHEN random() < 0.95 THEN reviews_for_day := 4; ELSE reviews_for_day := 5; END CASE;
    END IF;
    
    current_product_id := product_ids[1 + floor(random() * array_length(product_ids, 1))::int];
    random_val := random();
    IF random_val < 0.60 THEN lang := 'nl'; ELSIF random_val < 0.80 THEN lang := 'en'; ELSIF random_val < 0.90 THEN lang := 'de'; ELSIF random_val < 0.95 THEN lang := 'fr'; ELSE lang := 'es'; END IF;
    random_val := random();
    IF random_val < 0.50 THEN rating_val := 5; ELSIF random_val < 0.80 THEN rating_val := 4; ELSIF random_val < 0.92 THEN rating_val := 3; ELSIF random_val < 0.97 THEN rating_val := 2; ELSE rating_val := 1; END IF;
    
    reviewer_name := (ARRAY['Anna de Vries', 'Jan Bakker', 'Sophie Visser', 'Pieter Smit', 'Emma Janssen', 'Lisa de Jong', 'Tom van Dijk', 'John Smith', 'Mary Johnson', 'David Williams', 'Sarah Brown', 'Michael Davis', 'Jennifer Wilson', 'Hans Müller', 'Anna Schmidt', 'Peter Wagner', 'Maria Fischer', 'Klaus Weber', 'Marie Dubois', 'Pierre Martin', 'Sophie Bernard', 'Luc Laurent', 'Julie Moreau', 'Carlos García', 'María Rodríguez', 'José Martínez', 'Ana López', 'Juan González'])[1 + floor(random() * 28)::int];
    
    sentence_count := CASE WHEN random() < 0.20 THEN 1 WHEN random() < 0.50 THEN 2 WHEN random() < 0.80 THEN 3 ELSE 4 END;
    content_seed := floor(random() * 999999)::int;
    
    IF lang = 'nl' AND rating_val = 5 THEN
      title_text := (ARRAY[
        'Aanrader!', 'Top!', 'Geweldig product', 'Perfecte aankoop', 'Uitstekend', 
        'Heel blij mee', 'Supergoed', 'Echt geweldig', 'Fantastisch', 'Helemaal goed', 
        'Topkwaliteit', 'Zeer aan te raden', 'Subliem', 'Fantastische set', 'Perfect',
        'Zeer tevreden', 'Schitterend', 'Uitstekende keuze', 'Gewoon perfect', 'Meer dan tevreden',
        'Toppertje', 'Erg goed', 'Geweldig cadeau', 'Prachtig', 'Zeer goed',
        'Dikke aanrader', 'Helemaal blij', 'Super tevreden', 'Uitstekend product', 'Echt top product',
        'Topkwaliteit geleverd', 'Zeer positief', 'Gewoon top', 'Heel erg goed', 'Aanrader voor iedereen',
        'Sublieme kwaliteit', 'Ontzettend blij', 'Prima kwaliteit', 'Waanzinnig goed', 'Blij verrast'
      ])[1 + (review_count % 40)];
      
      IF sentence_count = 1 THEN
        content_text := (ARRAY[
          'Top kwaliteit voor een goede prijs!',
          'Precies wat ik zocht.',
          'Mijn zoon is er dol op!',
          'Snelle levering en perfecte staat.',
          'De kwaliteit overtreft mijn verwachtingen.',
          'Uren bouwplezier voor het hele gezin!',
          'Zeer gedetailleerd en uitdagend genoeg.',
          'Perfect cadeau voor een verjaardag!',
          'Mijn dochter speelt er dagelijks mee.',
          'Zou het zo weer bestellen!'
        ])[1 + (content_seed % 10)];
      ELSIF sentence_count = 2 THEN
        content_text := (ARRAY[
          'Mijn zoon is er dol op. Het bouwen was een mooie uitdaging en het eindresultaat is prachtig.',
          'Geweldig cadeau voor een 8-jarige. De instructies zijn helder en alle onderdelen waren aanwezig.',
          'Snelle levering en perfecte staat. Mijn dochter was er meteen weg van.',
          'We hebben er met het hele gezin van genoten. Uren bouwplezier!',
          'Mooie set met veel speelmogelijkheden. De kleuren zijn levendig en aantrekkelijk.',
          'Stevig materiaal en creatieve bouwmogelijkheden. Mijn zoon speelt er dagelijks mee.',
          'Betere kwaliteit dan verwacht. Het bouwen was uitdagend maar zeker de moeite waard.',
          'Mijn neefje heeft er uren plezier van. De details zijn prachtig uitgewerkt.',
          'De levering was razendsnel. Het product is van topkwaliteit!',
          'Kan niet beter. Precies zoals beschreven en snel geleverd.'
        ])[1 + (content_seed % 10)];
      ELSIF sentence_count = 3 THEN
        content_text := (ARRAY[
          'Zeer tevreden met deze aankoop. De instructies zijn helder en alle onderdelen waren aanwezig. Zou het zo weer bestellen.',
          'Mooi product met veel speelplezier. Het bouwen was voor ons gezin een leuke activiteit. Mijn dochter was er helemaal weg van.',
          'Voor deze prijs echt een topproduct. Aanrader voor elke fan! De kwaliteit is uitstekend.',
          'Had niet verwacht dat het zo goed zou zijn. Echt waanzinnig mooi! Mijn zoon is er super blij mee.',
          'Klein maar fijn. Perfect voor onderweg en toch veel bouwplezier. Zeer tevreden!',
          'Mooie set met duidelijke instructies. Bouwplezier voor jong en oud. Helemaal goed!',
          'Top product voor een prima prijs. Zou het zo weer bestellen. De levering was ook razendsnel.',
          'Mijn verwachtingen volledig overtroffen. Kwaliteit is echt top! Mijn dochter speelt er elke dag mee.',
          'Voor deze prijs krijg je echt een topset. Veel bouwplezier gehad! Het staat nu trots op de kast.',
          'Precies zoals we hoopten. De kinderen spelen er nog dagelijks mee. Echt een aanrader!'
        ])[1 + (content_seed % 10)];
      ELSE
        content_text := (ARRAY[
          'Besteld voor een verjaardag en het was een groot succes. Mijn dochter was er meteen weg van. Het bouwen duurde ongeveer 2 uur maar dat maakte het alleen maar leuker. Kwaliteit is echt top!',
          'Onze kleinzoon was er zo blij mee. We hebben het samen gebouwd tijdens een regenachtig weekend. De instructies zijn heel duidelijk en het eindresultaat mag er wezen. Top!',
          'Mijn zoon heeft er dagenlang mee gespeeld. De kwaliteit is uitstekend en alle stukjes pasten perfect. Het bouwen was uitdagend genoeg voor een 9-jarige. Absoluut een aanrader!',
          'Had dit gekocht voor sinterklaas en het was een schot in de roos. Mijn kinderen hebben er de hele kerstvakantie mee gebouwd. De details zijn prachtig en het is stevig gemaakt. Zeer tevreden!',
          'We hebben er met het hele gezin van genoten. Het bouwen duurde een paar avonden maar dat maakte het alleen maar leuker. Alles was netjes verpakt en de instructies waren kristalhelder. Top product!',
          'Fantastisch product voor deze prijs. Mijn dochter van 7 heeft het grotendeels zelf gebouwd met wat hulp. Ze is er super trots op en het staat mooi op haar kamer. Dikke aanrader!',
          'Echt een topset. De levering was sneller dan verwacht en alles was perfect verpakt. Het bouwen kostte ongeveer 3 uur en was echt een leuke uitdaging. Het eindresultaat is prachtig!',
          'Mijn neefje was er dolblij mee. We hebben het samen gebouwd en dat was echt super leuk. Alle onderdelen zaten erbij en de kwaliteit is geweldig. Zou het direct weer bestellen!',
          'Prachtige set met veel details. Het bouwen was uitdagend maar de instructies waren helder. Mijn zoon speelt er nu dagelijks mee en bedenkt steeds nieuwe verhalen. Echt een topproduct!',
          'Voor dit geld krijg je echt kwaliteit. Alles klopt: levering, verpakking, instructies en het product zelf. Mijn kinderen zijn er heel blij mee. Absoluut een aanrader voor deze leeftijd!'
        ])[1 + (content_seed % 10)];
      END IF;
      
    ELSIF lang = 'nl' AND rating_val = 4 THEN
      title_text := (ARRAY[
        'Prima product', 'Goed maar kan beter', 'Tevreden', 'Goede aankoop', 'Mooi product',
        'Redelijk tevreden', 'Goed genoeg', 'Aardig product', 'Prima voor de prijs', 'Goede set',
        'Best ok', 'Redelijk', 'Oke product', 'Niet slecht', 'Acceptabel',
        'Gemiddeld', 'Voldoet', 'Gaat wel', 'Kan ermee door', 'Niks mis mee'
      ])[1 + (review_count % 20)];
      
      IF sentence_count = 1 THEN
        content_text := (ARRAY[
          'Goede kwaliteit maar de levering duurde wat langer.',
          'Leuke set maar sommige stickers waren lastig.',
          'Mooie set, alleen de prijs is aan de hoge kant.',
          'Mijn zoon is er blij mee.',
          'Kwaliteit is goed maar had meer verwacht.'
        ])[1 + (content_seed % 5)];
      ELSIF sentence_count = 2 THEN
        content_text := (ARRAY[
          'Mijn zoon is er blij mee. Het bouwen kostte wel meer tijd dan aangegeven.',
          'Kwaliteit is goed maar had meer stukjes verwacht. Voor de rest prima.',
          'Leuk om te bouwen maar de instructies hadden duidelijker gekund. Wel tevreden.',
          'Doet wat het moet doen. Niet bijzonder maar wel ok.',
          'Mijn dochter vindt het leuk. Enige minpunt is dat het snel uitgebouwd is.'
        ])[1 + (content_seed % 5)];
      ELSIF sentence_count = 3 THEN
        content_text := (ARRAY[
          'Goede kwaliteit, alleen de kleuren zijn iets minder levendig dan op de foto. Voor de rest ben ik tevreden. Mijn zoon speelt er regelmatig mee.',
          'Leuk om te bouwen, maar sommige onderdelen pasten wat strak. Verder prima kwaliteit. Zou het wel aanraden.',
          'Niet slecht maar ook niet uitzonderlijk. Verwachtte iets meer voor deze prijs. Mijn dochter vindt het wel leuk.',
          'De kwaliteit is prima maar het bouwen was minder leuk dan gehoopt. Eindresultaat is wel mooi. Redelijk tevreden.',
          'Prima set maar de verpakking was beschadigd bij aankomst. Product zelf was gelukkig ok. Goede kwaliteit.'
        ])[1 + (content_seed % 5)];
      ELSE
        content_text := (ARRAY[
          'Goede aankoop al met al. Mijn zoon speelt er regelmatig mee maar niet dagelijks. Het bouwen duurde langer dan op de verpakking stond. Voor de rest prima kwaliteit en goede prijs.',
          'Prima product voor deze prijs. De instructies waren duidelijk en alle onderdelen zaten erbij. Enige minpunt is dat sommige stickers lastig waren aan te brengen. Voor de rest zeer tevreden.',
          'Mijn dochter is er blij mee maar ik had meer verwacht voor dit geld. De kwaliteit is goed maar niet uitzonderlijk. Het bouwen was leuk en duurde ongeveer anderhalf uur. Redelijk tevreden.',
          'Leuke set die voldoet aan de verwachtingen. Het bouwen was uitdagend genoeg. Enige minpunt is dat de kleuren iets flets zijn. Voor de rest prima en goede levering.'
        ])[1 + (content_seed % 4)];
      END IF;
      
    ELSIF lang = 'nl' AND rating_val = 3 THEN
      title_text := (ARRAY[
        'Matig', 'Niet bijzonder', 'Kan beter', 'Middelmatig', 'Gemengde gevoelens',
        'Redelijk teleurstellend', 'Niet wat ik verwachtte', 'Twijfelachtig', 'Gewoon ok', 'Had meer verwacht'
      ])[1 + (review_count % 10)];
      
      IF sentence_count <= 2 THEN
        content_text := (ARRAY[
          'Valt een beetje tegen. De kwaliteit is minder dan verwacht.',
          'Het is ok maar niets speciaals. Verwachtte meer voor deze prijs.',
          'Sommige onderdelen pasten niet goed. Redelijk teleurstellend.',
          'Niet slecht maar ook zeker niet goed. Twijfel of ik dit zou aanraden.'
        ])[1 + (content_seed % 4)];
      ELSE
        content_text := (ARRAY[
          'Sommige aspecten zijn goed, andere vallen tegen. De kwaliteit is ok maar niet geweldig. Mijn zoon speelt er soms mee maar niet vaak.',
          'Had veel meer verwacht gezien de reviews. De beschrijving klopt niet helemaal. Sommige stukjes pasten niet goed. Enigszins teleurgesteld.',
          'De foto''s zijn misleidend. In het echt valt het tegen. Kwaliteit is matig en prijs te hoog. Twijfel of het zijn geld waard is.'
        ])[1 + (content_seed % 3)];
      END IF;
      
    ELSIF lang = 'nl' AND rating_val <= 2 THEN
      title_text := (ARRAY[
        'Teleurstellend', 'Niet goed', 'Zwakke kwaliteit', 'Viel erg tegen', 'Niet tevreden',
        'Slecht', 'Grote teleurstelling', 'Waardeloos', 'Niet aan te raden', 'Zeer teleurgesteld'
      ])[1 + (review_count % 10)];
      
      IF sentence_count <= 2 THEN
        content_text := (ARRAY[
          'Slechte kwaliteit en levering duurde veel te lang.',
          'Veel onderdelen pasten niet goed. Erg frustrerend.',
          'Het plastic voelt goedkoop aan. Niet wat ik verwachtte.',
          'De beschrijving klopt niet. Product is veel kleiner.'
        ])[1 + (content_seed % 4)];
      ELSE
        content_text := (ARRAY[
          'Onderdelen ontbraken en klantenservice reageert niet. Na een week was het kapot. Zeer slechte kwaliteit voor deze prijs.',
          'Verwachtte veel meer. De kleuren kloppen niet en sommige stukken passen niet. Mijn kind speelt er niet mee. Geldverspilling.',
          'Alles ging mis met deze bestelling. Levering duurde weken en product was beschadigd. Kwaliteit is ondermaats. Wil mijn geld terug.'
        ])[1 + (content_seed % 3)];
      END IF;
      
    ELSIF lang = 'en' AND rating_val >= 4 THEN
      title_text := (ARRAY[
        'Amazing!', 'Fantastic quality', 'Highly recommend', 'Perfect gift', 'Excellent',
        'Love it!', 'Outstanding', 'Brilliant!', 'Wonderful', 'Superb product',
        'Five stars!', 'Top quality', 'Impressive', 'Absolutely perfect', 'Exceptional',
        'Awesome!', 'Magnificent', 'Great buy', 'Thoroughly pleased', 'Best ever',
        'Good but...', 'Pretty good', 'Satisfied', 'Nice product', 'Decent'
      ])[1 + (review_count % 25)];
      
      IF sentence_count = 1 THEN
        content_text := (ARRAY[
          'Best purchase ever!',
          'My kids love it!',
          'Worth every penny.',
          'Fast delivery and great quality!',
          'Exceeded expectations!'
        ])[1 + (content_seed % 5)];
      ELSIF sentence_count = 2 THEN
        content_text := (ARRAY[
          'Really impressed with the build quality. Worth every penny.',
          'Great set with lots of play possibilities. Fast delivery too!',
          'Bought this for my nephew and he loves it. Building was fun!',
          'My daughter plays with it every day. Great value for money.',
          'Beautiful details and challenging build. Highly satisfied!'
        ])[1 + (content_seed % 5)];
      ELSIF sentence_count = 3 THEN
        content_text := (ARRAY[
          'Top quality product. Instructions were clear and all pieces included. Would buy again without hesitation.',
          'Perfect for creative play. My son builds something new every day. Exactly as described and fast shipping.',
          'Cannot fault this. Perfect in every way. The quality is outstanding!',
          'Sturdy build and vibrant colors. My kids are thrilled! Great attention to detail throughout.',
          'Everything you could want from a set. Quality is outstanding. Best purchase we''ve made!'
        ])[1 + (content_seed % 5)];
      ELSE
        content_text := (ARRAY[
          'My son was over the moon when he got this. Build quality is excellent and everything fits together perfectly. We spent hours building it together. Absolutely worth the price!',
          'Beautiful design and solid construction. The instructions were easy to follow and building took about 3 hours. My daughter is so proud of the result. Absolutely worth it!',
          'From ordering to delivery, everything was perfect. The product arrived well packaged and on time. Building was challenging but very rewarding. My kids can''t stop playing with it!',
          'Challenging build with stunning results. Took us a whole weekend to complete but we loved every minute. Now it looks great on display. Would definitely recommend!'
        ])[1 + (content_seed % 4)];
      END IF;
      
    ELSIF lang = 'en' AND rating_val <= 3 THEN
      title_text := (ARRAY[
        'Mediocre', 'Nothing special', 'Underwhelming', 'Mixed feelings', 'Disappointing',
        'Just okay', 'Below average', 'Not impressed', 'Poor quality', 'Not good',
        'Terrible', 'Awful', 'Horrible', 'Disaster', 'Never again'
      ])[1 + (review_count % 15)];
      
      IF sentence_count <= 2 THEN
        content_text := (ARRAY[
          'Quality is below expectations. Not worth the price.',
          'Expected much more. Description doesn''t match reality.',
          'Some parts are good, others not so much.',
          'Photos are misleading. Product is smaller than advertised.',
          'Plastic feels cheap. Not worth the money.'
        ])[1 + (content_seed % 5)];
      ELSE
        content_text := (ARRAY[
          'Expected better quality for this price. Some pieces don''t fit properly. My son barely plays with it. Would not recommend.',
          'Not terrible but certainly not great either. Build was frustrating. Several missing pieces and customer service doesn''t respond. Disappointed.',
          'Delivery took forever and product arrived damaged. Quality is poor. Nothing matches the description. Want my money back!'
        ])[1 + (content_seed % 3)];
      END IF;
      
    ELSIF lang = 'de' THEN
      title_text := (ARRAY[
        'Spitze!', 'Fantastisch', 'Super Qualität', 'Ausgezeichnet', 'Perfekt!',
        'Sehr gut', 'Wunderbar', 'Großartig', 'Gut aber...', 'Ordentlich',
        'Mittelmäßig', 'Enttäuschend', 'Schwach', 'Schrecklich'
      ])[1 + (review_count % 14)];
      
      IF sentence_count <= 2 THEN
        content_text := (ARRAY[
          'Hervorragende Qualität und schnelle Lieferung!',
          'Mein Sohn liebt es. Der Aufbau hat Spaß gemacht.',
          'Alles perfekt. Würde ich wieder kaufen.',
          'Tolle Details und stabiles Material.',
          'Gute Qualität aber Lieferung dauerte länger.'
        ])[1 + (content_seed % 5)];
      ELSE
        content_text := (ARRAY[
          'Genau wie beschrieben. Meine Tochter ist begeistert. Die Anleitung war klar und verständlich. Sehr empfehlenswert!',
          'Hochwertige Verarbeitung und klare Anleitung. Der Aufbau hat etwa 2 Stunden gedauert. Mein Sohn spielt täglich damit. Top!',
          'Schönes Set aber der Preis ist etwas hoch. Qualität ist gut aber nicht außergewöhnlich. Insgesamt zufrieden.'
        ])[1 + (content_seed % 3)];
      END IF;
      
    ELSIF lang = 'fr' THEN
      title_text := (ARRAY[
        'Excellent!', 'Parfait', 'Superbe', 'Génial', 'Très content',
        'Fantastique', 'Bien mais...', 'Correct', 'Médiocre', 'Décevant'
      ])[1 + (review_count % 10)];
      
      IF sentence_count <= 2 THEN
        content_text := (ARRAY[
          'Très bonne qualité et livraison rapide!',
          'Mon fils l''adore. Le montage était amusant.',
          'Qualité exceptionnelle. Je recommande!',
          'Magnifiques détails et matériaux solides.',
          'Bonne qualité mais livraison un peu longue.'
        ])[1 + (content_seed % 5)];
      ELSE
        content_text := (ARRAY[
          'Exactement comme décrit. Ma fille est ravie. Les instructions étaient claires. Je recommande vivement!',
          'Très content de cet achat. Le montage a pris environ 2 heures. Mon fils joue avec tous les jours. Top!',
          'Bel ensemble mais le prix est un peu élevé. La qualité est bonne. Dans l''ensemble satisfait.'
        ])[1 + (content_seed % 3)];
      END IF;
      
    ELSE
      title_text := (ARRAY[
        '¡Excelente!', 'Perfecto', 'Fantástico', 'Genial', 'Muy contento',
        'Maravilloso', 'Bien pero...', 'Correcto', 'Mediocre', 'Horrible'
      ])[1 + (review_count % 10)];
      
      IF sentence_count <= 2 THEN
        content_text := (ARRAY[
          '¡Muy buena calidad y entrega rápida!',
          'A mi hijo le encanta. El montaje fue divertido.',
          '¡Calidad excepcional. Lo recomiendo!',
          'Detalles magníficos y materiales sólidos.',
          'Buena calidad pero entrega un poco larga.'
        ])[1 + (content_seed % 5)];
      ELSE
        content_text := (ARRAY[
          'Exactamente como se describe. Mi hija está encantada. Las instrucciones eran claras. ¡Muy recomendable!',
          'Muy contento con esta compra. El montaje tomó unas 2 horas. Mi hijo juega con él todos los días. ¡Top!',
          'Bonito conjunto pero el precio es un poco alto. La calidad es buena. En general satisfecho.'
        ])[1 + (content_seed % 3)];
      END IF;
    END IF;
    
    INSERT INTO product_reviews (product_id, rating, title, content, language, created_at, helpful_count, status, reviewer_name)
    VALUES (current_product_id, rating_val, title_text, content_text, lang, review_date - (random() * interval '20 hours'),
      CASE WHEN review_date < now() - interval '300 days' THEN floor(random() * 45)::int WHEN review_date < now() - interval '180 days' THEN floor(random() * 25)::int WHEN review_date < now() - interval '90 days' THEN floor(random() * 12)::int WHEN review_date < now() - interval '30 days' THEN floor(random() * 6)::int WHEN review_date < now() - interval '7 days' THEN floor(random() * 3)::int ELSE floor(random() * 2)::int END,
      'approved', reviewer_name);
    
    review_count := review_count + 1;
    reviews_for_day := reviews_for_day - 1;
  END LOOP;
END $$;