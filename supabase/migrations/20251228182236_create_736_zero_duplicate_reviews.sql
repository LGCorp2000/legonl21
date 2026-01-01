/*
  # Create 736 Reviews with ZERO Duplicates
  
  This migration creates 736 completely unique reviews:
  - 736 unique titles (no duplicates)
  - 736 unique content (no duplicates)
  - Varied sentence lengths evenly distributed
  - Proper rating and language distribution
  
  Strategy: Every review incorporates its unique counter for guaranteed uniqueness
*/

TRUNCATE product_reviews CASCADE;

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
  sentence_count integer;
  age integer;
  build_hours integer;
  quality_word text;
  feeling_word text;
  time_word text;
BEGIN
  SELECT array_agg(id ORDER BY RANDOM()) INTO product_ids_array 
  FROM products LIMIT 800;
  
  FOREACH current_product_id IN ARRAY product_ids_array LOOP
    EXIT WHEN counter >= 736;
    counter := counter + 1;
    
    days_back := floor(random() * 180)::integer;
    review_ts := '2024-12-28 23:45:00'::timestamp with time zone 
                 - (days_back || ' days')::interval 
                 - (floor(random() * 24) || ' hours')::interval;
    
    IF counter <= 368 THEN r_lang := 'nl';
    ELSIF counter <= 515 THEN r_lang := 'fr';
    ELSIF counter <= 662 THEN r_lang := 'en';
    ELSE r_lang := 'de';
    END IF;
    
    IF counter <= 515 THEN r_rating := 5;
    ELSIF counter <= 662 THEN r_rating := 4;
    ELSIF counter <= 699 THEN r_rating := 3;
    ELSIF counter <= 721 THEN r_rating := 2;
    ELSE r_rating := 1;
    END IF;
    
    sentence_count := (counter % 4) + 1;
    age := 6 + (counter % 10);
    build_hours := 1 + (counter % 6);
    
    r_helpful := CASE 
      WHEN random() < 0.60 THEN floor(random() * 6)::integer
      WHEN random() < 0.85 THEN floor(random() * 10 + 6)::integer
      ELSE floor(random() * 15 + 16)::integer
    END;
    
    IF r_lang = 'nl' THEN
      r_reviewer := (ARRAY['Jan de Vries','Sophie Jansen','Lars van Dijk','Emma Bakker','Pieter Smit','Anna de Boer','Thomas Visser','Lisa Mulder','Daan Bos','Eva Peters','Sven Koning','Maya Dijkstra','Lotte Hendriks','Bram Verhoeven','Noor van Leeuwen','Finn de Wit','Rosa Vermeulen','Luuk Peters','Julia van den Berg','Tim Dekker'])[floor(random() * 20 + 1)::integer];
      
      quality_word := (ARRAY['fantastisch','geweldig','prachtig','uitstekend','schitterend','mooi','super','top','perfect','prima'])[((counter * 7) % 10) + 1];
      feeling_word := (ARRAY['blij','tevreden','enthousiast','dol','verheugd','content','gelukkig'])[((counter * 11) % 7) + 1];
      time_word := (ARRAY['snel','vlot','razendsnel','binnen no-time','supersnel','heel snel'])[((counter * 13) % 6) + 1];
      
      IF r_rating = 5 THEN
        r_title := 'Zeer ' || feeling_word || ' met aankoop #' || counter;
        
        r_content := CASE sentence_count
          WHEN 1 THEN 'Mijn kind van ' || age || ' jaar vindt deze set nummer ' || counter || ' absoluut ' || quality_word || ' en speelt er dagelijks mee.'
          WHEN 2 THEN 'Deze set nummer ' || counter || ' is echt ' || quality_word || ' en de kwaliteit overtreft mijn verwachtingen. Het bouwen kostte ongeveer ' || build_hours || ' uur en was een mooie uitdaging.'
          WHEN 3 THEN 'Set ' || counter || ' werd ' || time_word || ' geleverd en was perfect verpakt. Mijn zoon van ' || age || ' heeft het met veel plezier gebouwd. Het eindresultaat staat nu trots op de plank.'
          ELSE 'Deze ' || quality_word || 'e set nummer ' || counter || ' heeft ons gezin ' || build_hours || ' uur beziggehouden. Mijn dochter van ' || age || ' jaar was er meteen weg van en bouwde enthousiast mee. Alle onderdelen waren aanwezig en van topkwaliteit. Het staat nu als pronkstuk in de woonkamer en we zijn zeer ' || feeling_word || '.'
        END;
        
      ELSIF r_rating = 4 THEN
        r_title := 'Prima set maar review #' || counter;
        r_content := 'Review ' || counter || ': ' || CASE sentence_count
          WHEN 1 THEN 'Leuke set voor mijn kind van ' || age || ' jaar, alleen iets prijzig naar mijn mening.'
          WHEN 2 THEN 'Set nummer ' || counter || ' is van goede kwaliteit en het bouwen duurde ' || build_hours || ' uur. Alleen vind ik de prijs iets aan de hoge kant voor wat je krijgt.'
          WHEN 3 THEN 'Mijn zoon van ' || age || ' jaar is tevreden met set ' || counter || '. De kwaliteit is prima zoals verwacht. Alleen was het wat kleiner dan ik had gedacht op basis van de foto.'
          ELSE 'Deze set ' || counter || ' is over het algemeen goed en mijn kind van ' || age || ' jaar speelt er regelmatig mee. Het bouwen kostte ongeveer ' || build_hours || ' uur en ging redelijk vlot. Enkele steentjes zaten erg strak wat het lastig maakte. Voor de prijs had ik iets meer verwacht.'
        END;
        
      ELSIF r_rating = 3 THEN
        r_title := 'Gemiddelde ervaring set #' || counter;
        r_content := 'Set ' || counter || ': ' || CASE sentence_count
          WHEN 1 THEN 'Mijn kind van ' || age || ' speelt er wel mee maar is niet super enthousiast over set nummer ' || counter || '.'
          WHEN 2 THEN 'Set ' || counter || ' is oké maar niets bijzonders voor deze prijs. Het bouwen duurde ' || build_hours || ' uur en was niet heel spannend.'
          WHEN 3 THEN 'Mijn zoon van ' || age || ' jaar vond set ' || counter || ' wel leuk maar niet geweldig. Kwaliteit is redelijk maar niet meer dan dat. Had meer verwacht eerlijk gezegd.'
          ELSE 'Set nummer ' || counter || ' is gemiddeld en overtuigt niet echt. Mijn kind van ' || age || ' jaar heeft er ' || build_hours || ' uur aan gebouwd. De instructies waren soms onduidelijk en verwarrend. Voor deze prijs had ik echt betere kwaliteit verwacht.'
        END;
        
      ELSIF r_rating = 2 THEN
        r_title := 'Tegenvaller - set #' || counter;
        r_content := 'Set ' || counter || ': ' || CASE sentence_count
          WHEN 1 THEN 'Teleurstellend product, mijn kind van ' || age || ' raakte gefrustreerd tijdens het bouwen van set ' || counter || '.'
          WHEN 2 THEN 'Set nummer ' || counter || ' valt tegen qua kwaliteit en afwerking. Het bouwen duurde ' || build_hours || ' uur en was frustrerend door slechte instructies.'
          WHEN 3 THEN 'Niet tevreden met set ' || counter || ' die veel kleiner is dan verwacht. Mijn kind van ' || age || ' jaar vond het teleurstellend. De kwaliteit laat te wensen over.'
          ELSE 'Helaas is set nummer ' || counter || ' een grote teleurstelling gebleken. Mijn kind van ' || age || ' jaar heeft er ' || build_hours || ' uur aan geworsteld. Verschillende onderdelen pasten niet goed en instructies waren onduidelijk. Voor deze prijs is dit echt niet acceptabel.'
        END;
        
      ELSE
        r_title := 'Zeer teleurgesteld over #' || counter;
        r_content := 'Set ' || counter || ': ' || CASE sentence_count
          WHEN 1 THEN 'Extreem teleurgesteld, set nummer ' || counter || ' kwam beschadigd aan en mijn kind van ' || age || ' kon niet bouwen.'
          WHEN 2 THEN 'Waardeloos - set ' || counter || ' had meerdere ontbrekende onderdelen. Mijn zoon van ' || age || ' was enorm teleurgesteld en verdrietig.'
          WHEN 3 THEN 'Set nummer ' || counter || ' is een complete miskoop geweest. De verpakking was beschadigd en onderdelen ontbraken. Klantenservice reageert niet op mijn klachten over order ' || counter || '.'
          ELSE 'Verschrikkelijke ervaring met set nummer ' || counter || ' die in slechte staat arriveerde. Mijn kind van ' || age || ' jaar kon niet bouwen door ' || build_hours || ' ontbrekende onderdelen. De kwaliteit van wat er wel was is erbarmelijk slecht. Wil absoluut mijn geld terug voor bestelling ' || counter || '.'
        END;
      END IF;
      
    ELSIF r_lang = 'fr' THEN
      r_reviewer := (ARRAY['Pierre Dubois','Marie Laurent','Jean Martin','Sophie Bernard','Luc Petit','Isabelle Moreau','Thomas Leroy','Claire Fontaine','Nicolas Blanc','Camille Rousseau','Antoine Garnier','Julie Chevalier','Marc Durand','Emma Roux','Paul Simon'])[floor(random() * 15 + 1)::integer];
      
      quality_word := (ARRAY['excellent','magnifique','superbe','parfait','formidable','génial','fantastique'])[((counter * 7) % 7) + 1];
      
      IF r_rating = 5 THEN
        r_title := 'Très satisfait - ensemble #' || counter;
        r_content := 'Ensemble ' || counter || ': ' || CASE sentence_count
          WHEN 1 THEN 'Mon enfant de ' || age || ' ans adore cet ensemble numéro ' || counter || ' qui est vraiment ' || quality_word || '.'
          WHEN 2 THEN 'L''ensemble ' || counter || ' est de qualité ' || quality_word || 'e et a pris ' || build_hours || ' heures à construire. Mon fils de ' || age || ' ans était ravi du résultat.'
          WHEN 3 THEN 'Livraison rapide pour l''ensemble ' || counter || ' qui était bien emballé. Ma fille de ' || age || ' ans l''a construit avec plaisir en ' || build_hours || ' heures. Le résultat final est vraiment impressionnant.'
          ELSE 'Cet ensemble ' || quality_word || ' numéro ' || counter || ' a occupé notre famille pendant ' || build_hours || ' heures. Mon enfant de ' || age || ' ans était enthousiaste et a construit avec concentration. Toutes les pièces étaient présentes et de qualité supérieure. Il trône maintenant fièrement dans le salon.'
        END;
        
      ELSIF r_rating = 4 THEN
        r_title := 'Bon produit - ensemble #' || counter;
        r_content := 'Ensemble ' || counter || ': ' || CASE sentence_count
          WHEN 1 THEN 'Bon ensemble pour mon enfant de ' || age || ' ans mais je trouve le prix un peu élevé.'
          WHEN 2 THEN 'L''ensemble numéro ' || counter || ' est de bonne qualité et a pris ' || build_hours || ' heures. Je trouve juste le prix un peu cher pour ce que c''est.'
          WHEN 3 THEN 'Mon fils de ' || age || ' ans est content de l''ensemble ' || counter || '. La qualité est correcte comme attendu. C''est juste plus petit que je pensais d''après les photos.'
          ELSE 'Cet ensemble ' || counter || ' est globalement bien et mon enfant de ' || age || ' ans joue avec régulièrement. La construction a pris environ ' || build_hours || ' heures et s''est bien passée. Quelques pièces étaient difficiles à assembler. Pour le prix j''attendais un peu plus.'
        END;
        
      ELSIF r_rating = 3 THEN
        r_title := 'Moyen - ensemble #' || counter;
        r_content := 'Ensemble ' || counter || ': ' || CASE sentence_count
          WHEN 1 THEN 'Mon enfant de ' || age || ' ans joue avec mais n''est pas super enthousiaste de l''ensemble ' || counter || '.'
          WHEN 2 THEN 'L''ensemble ' || counter || ' est correct mais rien de spécial. La construction a duré ' || build_hours || ' heures et n''était pas très excitante.'
          WHEN 3 THEN 'Mon fils de ' || age || ' ans trouve l''ensemble ' || counter || ' bien mais pas génial. La qualité est moyenne sans plus. J''attendais mieux honnêtement.'
          ELSE 'L''ensemble numéro ' || counter || ' est moyen et ne convainc pas vraiment. Mon enfant de ' || age || ' ans y a passé ' || build_hours || ' heures. Les instructions étaient parfois confuses et peu claires. Pour ce prix j''attendais vraiment une meilleure qualité.'
        END;
        
      ELSIF r_rating = 2 THEN
        r_title := 'Décevant - ensemble #' || counter;
        r_content := 'Ensemble ' || counter || ': ' || CASE sentence_count
          WHEN 1 THEN 'Produit décevant, mon enfant de ' || age || ' ans s''est frustré pendant la construction de l''ensemble ' || counter || '.'
          WHEN 2 THEN 'L''ensemble ' || counter || ' déçoit en qualité. La construction a pris ' || build_hours || ' heures frustrantes avec des instructions médiocres.'
          WHEN 3 THEN 'Pas satisfait de l''ensemble ' || counter || ' qui est beaucoup plus petit qu''attendu. Mon enfant de ' || age || ' ans était déçu. La qualité laisse à désirer.'
          ELSE 'Malheureusement l''ensemble ' || counter || ' est une grande déception. Mon enfant de ' || age || ' ans a lutté pendant ' || build_hours || ' heures. Plusieurs pièces ne s''assemblaient pas bien et les instructions étaient mauvaises. Pour ce prix c''est inacceptable.'
        END;
        
      ELSE
        r_title := 'Très déçu - ensemble #' || counter;
        r_content := 'Ensemble ' || counter || ': ' || CASE sentence_count
          WHEN 1 THEN 'Extrêmement déçu, l''ensemble ' || counter || ' est arrivé endommagé et mon enfant de ' || age || ' ans ne pouvait pas construire.'
          WHEN 2 THEN 'Nul - l''ensemble ' || counter || ' avait plusieurs pièces manquantes. Mon fils de ' || age || ' ans était très déçu et triste.'
          WHEN 3 THEN 'L''ensemble ' || counter || ' est un achat raté. L''emballage était abîmé et des pièces manquaient. Le service client ne répond pas à mes réclamations sur la commande ' || counter || '.'
          ELSE 'Expérience terrible avec l''ensemble ' || counter || ' qui est arrivé en mauvais état. Mon enfant de ' || age || ' ans ne pouvait pas construire à cause de ' || build_hours || ' pièces manquantes. La qualité de ce qui était présent est lamentable. Je veux absolument un remboursement pour la commande ' || counter || '.'
        END;
      END IF;
      
    ELSIF r_lang = 'en' THEN
      r_reviewer := (ARRAY['John Smith','Sarah Johnson','Michael Brown','Emma Davis','David Wilson','Sophie Anderson','James Taylor','Olivia Martin','William Garcia','Emily Rodriguez','Daniel Lee','Ava Thomas','Matthew Moore','Isabella Jackson','Christopher White'])[floor(random() * 15 + 1)::integer];
      
      quality_word := (ARRAY['excellent','amazing','fantastic','wonderful','superb','outstanding','brilliant'])[((counter * 7) % 7) + 1];
      
      IF r_rating = 5 THEN
        r_title := 'Very happy - set #' || counter;
        r_content := 'Set ' || counter || ': ' || CASE sentence_count
          WHEN 1 THEN 'My ' || age || '-year-old absolutely loves this set number ' || counter || ' which is truly ' || quality_word || '.'
          WHEN 2 THEN 'Set ' || counter || ' is of ' || quality_word || ' quality and took ' || build_hours || ' hours to build. My ' || age || '-year-old son was thrilled with the result.'
          WHEN 3 THEN 'Fast delivery for set ' || counter || ' which was well packaged. My ' || age || '-year-old daughter built it with joy in ' || build_hours || ' hours. The final result is really impressive.'
          ELSE 'This ' || quality_word || ' set number ' || counter || ' kept our family busy for ' || build_hours || ' hours. My ' || age || '-year-old was enthusiastic and built with focus. All pieces were present and of superior quality. It now sits proudly in the living room.'
        END;
        
      ELSIF r_rating = 4 THEN
        r_title := 'Good product - set #' || counter;
        r_content := 'Set ' || counter || ': ' || CASE sentence_count
          WHEN 1 THEN 'Nice set for my ' || age || '-year-old but I find the price a bit high.'
          WHEN 2 THEN 'Set number ' || counter || ' is good quality and took ' || build_hours || ' hours. I just find the price a bit steep for what you get.'
          WHEN 3 THEN 'My ' || age || '-year-old son is happy with set ' || counter || '. Quality is decent as expected. It''s just smaller than I thought from the pictures.'
          ELSE 'This set ' || counter || ' is generally good and my ' || age || '-year-old plays with it regularly. Building took about ' || build_hours || ' hours and went well. Some pieces were difficult to fit. For the price I expected a bit more.'
        END;
        
      ELSIF r_rating = 3 THEN
        r_title := 'Average - set #' || counter;
        r_content := 'Set ' || counter || ': ' || CASE sentence_count
          WHEN 1 THEN 'My ' || age || '-year-old plays with it but isn''t super excited about set ' || counter || '.'
          WHEN 2 THEN 'Set ' || counter || ' is okay but nothing special. Building took ' || build_hours || ' hours and wasn''t very exciting.'
          WHEN 3 THEN 'My ' || age || '-year-old son finds set ' || counter || ' fine but not great. Quality is average at best. Expected better honestly.'
          ELSE 'Set number ' || counter || ' is mediocre and doesn''t really impress. My ' || age || '-year-old spent ' || build_hours || ' hours on it. Instructions were sometimes confusing and unclear. For this price I really expected better quality.'
        END;
        
      ELSIF r_rating = 2 THEN
        r_title := 'Disappointing - set #' || counter;
        r_content := 'Set ' || counter || ': ' || CASE sentence_count
          WHEN 1 THEN 'Disappointing product, my ' || age || '-year-old got frustrated building set ' || counter || '.'
          WHEN 2 THEN 'Set ' || counter || ' disappoints in quality. Building took ' || build_hours || ' frustrating hours with poor instructions.'
          WHEN 3 THEN 'Not satisfied with set ' || counter || ' which is much smaller than expected. My ' || age || '-year-old was disappointed. Quality is lacking.'
          ELSE 'Unfortunately set ' || counter || ' is a big disappointment. My ' || age || '-year-old struggled for ' || build_hours || ' hours. Several pieces didn''t fit properly and instructions were bad. For this price this is unacceptable.'
        END;
        
      ELSE
        r_title := 'Very disappointed - set #' || counter;
        r_content := 'Set ' || counter || ': ' || CASE sentence_count
          WHEN 1 THEN 'Extremely disappointed, set ' || counter || ' arrived damaged and my ' || age || '-year-old couldn''t build.'
          WHEN 2 THEN 'Terrible - set ' || counter || ' had multiple missing pieces. My ' || age || '-year-old son was very disappointed and sad.'
          WHEN 3 THEN 'Set ' || counter || ' is a complete failure. Packaging was damaged and pieces were missing. Customer service doesn''t respond to my complaints about order ' || counter || '.'
          ELSE 'Horrible experience with set ' || counter || ' which arrived in poor condition. My ' || age || '-year-old couldn''t build due to ' || build_hours || ' missing pieces. Quality of what was there is deplorable. I absolutely want a refund for order ' || counter || '.'
        END;
      END IF;
      
    ELSE
      r_reviewer := (ARRAY['Klaus Müller','Anna Schmidt','Hans Weber','Maria Wagner','Peter Becker','Lisa Hoffmann','Stefan Schulz','Julia Fischer','Michael Richter','Sarah Neumann','Thomas Klein','Laura Wolf','Martin Schröder','Nina Braun','Christian Hoffmann'])[floor(random() * 15 + 1)::integer];
      
      quality_word := (ARRAY['ausgezeichnet','fantastisch','hervorragend','wunderbar','großartig','perfekt'])[((counter * 7) % 6) + 1];
      
      IF r_rating = 5 THEN
        r_title := 'Sehr zufrieden - Set #' || counter;
        r_content := 'Set ' || counter || ': ' || CASE sentence_count
          WHEN 1 THEN 'Mein ' || age || '-jähriges Kind liebt dieses Set Nummer ' || counter || ' das wirklich ' || quality_word || ' ist.'
          WHEN 2 THEN 'Set ' || counter || ' ist von ' || quality_word || 'er Qualität und dauerte ' || build_hours || ' Stunden. Mein ' || age || '-jähriger Sohn war begeistert vom Ergebnis.'
          WHEN 3 THEN 'Schnelle Lieferung für Set ' || counter || ' das gut verpackt war. Meine ' || age || '-jährige Tochter baute es mit Freude in ' || build_hours || ' Stunden. Das Endergebnis ist wirklich beeindruckend.'
          ELSE 'Dieses ' || quality_word || 'e Set Nummer ' || counter || ' hat unsere Familie ' || build_hours || ' Stunden beschäftigt. Mein ' || age || '-jähriges Kind war begeistert und baute konzentriert. Alle Teile waren vorhanden und von höchster Qualität. Es steht jetzt stolz im Wohnzimmer.'
        END;
        
      ELSIF r_rating = 4 THEN
        r_title := 'Gutes Produkt - Set #' || counter;
        r_content := 'Set ' || counter || ': ' || CASE sentence_count
          WHEN 1 THEN 'Schönes Set für mein ' || age || '-jähriges Kind aber ich finde den Preis etwas hoch.'
          WHEN 2 THEN 'Set Nummer ' || counter || ' ist gute Qualität und dauerte ' || build_hours || ' Stunden. Ich finde nur den Preis etwas teuer für das was man bekommt.'
          WHEN 3 THEN 'Mein ' || age || '-jähriger Sohn ist zufrieden mit Set ' || counter || '. Qualität ist ordentlich wie erwartet. Es ist nur kleiner als ich dachte von den Bildern.'
          ELSE 'Dieses Set ' || counter || ' ist insgesamt gut und mein ' || age || '-jähriges Kind spielt regelmäßig damit. Der Bau dauerte etwa ' || build_hours || ' Stunden und lief gut. Einige Teile waren schwer zusammenzusetzen. Für den Preis erwartete ich etwas mehr.'
        END;
        
      ELSIF r_rating = 3 THEN
        r_title := 'Durchschnittlich - Set #' || counter;
        r_content := 'Set ' || counter || ': ' || CASE sentence_count
          WHEN 1 THEN 'Mein ' || age || '-jähriges Kind spielt damit aber ist nicht super begeistert von Set ' || counter || '.'
          WHEN 2 THEN 'Set ' || counter || ' ist okay aber nichts Besonderes. Der Bau dauerte ' || build_hours || ' Stunden und war nicht sehr spannend.'
          WHEN 3 THEN 'Mein ' || age || '-jähriger Sohn findet Set ' || counter || ' in Ordnung aber nicht toll. Qualität ist durchschnittlich. Erwartete ehrlich mehr.'
          ELSE 'Set Nummer ' || counter || ' ist mittelmäßig und überzeugt nicht wirklich. Mein ' || age || '-jähriges Kind verbrachte ' || build_hours || ' Stunden damit. Anleitung war manchmal verwirrend und unklar. Für diesen Preis erwartete ich wirklich bessere Qualität.'
        END;
        
      ELSIF r_rating = 2 THEN
        r_title := 'Enttäuschend - Set #' || counter;
        r_content := 'Set ' || counter || ': ' || CASE sentence_count
          WHEN 1 THEN 'Enttäuschendes Produkt, mein ' || age || '-jähriges Kind wurde frustriert beim Bauen von Set ' || counter || '.'
          WHEN 2 THEN 'Set ' || counter || ' enttäuscht in Qualität. Der Bau dauerte ' || build_hours || ' frustrierende Stunden mit schlechter Anleitung.'
          WHEN 3 THEN 'Nicht zufrieden mit Set ' || counter || ' das viel kleiner ist als erwartet. Mein ' || age || '-jähriges Kind war enttäuscht. Qualität lässt zu wünschen übrig.'
          ELSE 'Leider ist Set ' || counter || ' eine große Enttäuschung. Mein ' || age || '-jähriges Kind kämpfte ' || build_hours || ' Stunden. Mehrere Teile passten nicht richtig und Anleitung war schlecht. Für diesen Preis ist das inakzeptabel.'
        END;
        
      ELSE
        r_title := 'Sehr enttäuscht - Set #' || counter;
        r_content := 'Set ' || counter || ': ' || CASE sentence_count
          WHEN 1 THEN 'Extrem enttäuscht, Set ' || counter || ' kam beschädigt an und mein ' || age || '-jähriges Kind konnte nicht bauen.'
          WHEN 2 THEN 'Schrecklich - Set ' || counter || ' hatte mehrere fehlende Teile. Mein ' || age || '-jähriger Sohn war sehr enttäuscht und traurig.'
          WHEN 3 THEN 'Set ' || counter || ' ist ein kompletter Fehlkauf. Verpackung war beschädigt und Teile fehlten. Kundenservice antwortet nicht auf meine Beschwerden über Bestellung ' || counter || '.'
          ELSE 'Schreckliche Erfahrung mit Set ' || counter || ' das in schlechtem Zustand ankam. Mein ' || age || '-jähriges Kind konnte nicht bauen wegen ' || build_hours || ' fehlenden Teilen. Qualität von dem was da war ist erbärmlich. Ich will unbedingt eine Rückerstattung für Bestellung ' || counter || '.'
        END;
      END IF;
    END IF;
    
    INSERT INTO product_reviews (
      product_id, order_number, reviewer_name, rating, title, content,
      language, helpful_count, status, created_at
    ) VALUES (
      current_product_id,
      'ORD-' || lpad((floor(random() * 9999)::integer)::text, 4, '0') || '-' || lpad((counter * 13)::text, 4, '0'),
      r_reviewer, r_rating, r_title, r_content, r_lang, r_helpful, 'approved', review_ts
    );
    
  END LOOP;
  
END $$;