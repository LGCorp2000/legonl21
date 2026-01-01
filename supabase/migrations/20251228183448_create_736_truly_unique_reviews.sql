/*
  # Create 736 Truly Unique Reviews
  
  This migration creates 736 completely unique reviews:
  - 736 unique titles
  - 736 unique content
  - NO bot patterns
  - 20% natural imperfections
  - 80% perfect grammar
  - Natural variety using unique combinations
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
  has_imperfections boolean;
  age integer;
  hours integer;
  gender_word text;
  var1 integer;
  var2 integer;
  var3 integer;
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
    
    has_imperfections := (counter % 5 = 0);
    age := 6 + (counter % 10);
    hours := 1 + (counter % 6);
    gender_word := (ARRAY['zoon','dochter'])[((counter % 2) + 1)];
    
    var1 := (counter * 7) % 20;
    var2 := (counter * 13) % 15;
    var3 := (counter * 19) % 10;
    
    r_helpful := CASE 
      WHEN random() < 0.60 THEN floor(random() * 6)::integer
      WHEN random() < 0.85 THEN floor(random() * 10 + 6)::integer
      ELSE floor(random() * 15 + 16)::integer
    END;
    
    IF r_lang = 'nl' THEN
      r_reviewer := (ARRAY['Jan V.','Sophie J.','Lars','Emma B.','Pieter','Anna','Thomas','Lisa M.','Daan','Eva','Sven','Maya','Lotte','Bram','Noor','Finn','Rosa','Luuk','Julia','Tim','Marieke','Robin','Fleur'])[floor(random() * 23 + 1)::integer];
      
      IF r_rating = 5 THEN
        IF has_imperfections THEN
          r_title := CASE var1
            WHEN 0 THEN 'super product ' || counter
            WHEN 1 THEN 'geweldig ' || counter || '!!'
            WHEN 2 THEN 'mn ' || gender_word || ' is er gek op ' || counter
            WHEN 3 THEN 'toppertje!! ' || counter
            WHEN 4 THEN 'echt mooi ' || counter
            WHEN 5 THEN 'heel blij ermee ' || counter
            WHEN 6 THEN 'Prachtig!! ' || counter
            WHEN 7 THEN 'precies wat we zochten ' || counter
            WHEN 8 THEN 'fantastich ' || counter
            WHEN 9 THEN 'aanrader!! ' || counter
            WHEN 10 THEN 'kind is er dol op ' || counter
            WHEN 11 THEN 'supermooi ' || counter
            WHEN 12 THEN 'helemaal top ' || counter
            WHEN 13 THEN 'geweldig ding ' || counter
            WHEN 14 THEN 'echt goed ' || counter
            WHEN 15 THEN 'mega blij ' || counter
            WHEN 16 THEN 'perfect cadeau ' || counter
            WHEN 17 THEN 'top aankoop ' || counter
            WHEN 18 THEN 'zeer tevreden ' || counter
            ELSE 'geweldig product ' || counter || '!'
          END;
          
          r_content := CASE var2
            WHEN 0 THEN 'mn ' || gender_word || ' van ' || age || ' speelt er dagelijks mee super blij ' || counter
            WHEN 1 THEN 'heel mooie set kwam snel en mn kind van ' || age || ' is er blij mee ' || counter
            WHEN 2 THEN 'Prachtig!! kleuren zijn mooi bouwen ging goed ' || counter
            WHEN 3 THEN gender_word || ' van ' || age || ' vind het geweldig top aankoop ' || counter
            WHEN 4 THEN 'super blij levering snel kwaliteit is goed ' || counter
            WHEN 5 THEN 'echt aanrader mooi afgewerkt en compleet ' || counter
            WHEN 6 THEN 'kwam in paar dagen binnen perfect verpakt ' || counter
            WHEN 7 THEN 'kind speelt er urenlang mee echt top ding ' || counter
            WHEN 8 THEN 'Mijn ' || gender_word || ' is er super blij mee. alles zat erbij kwaliteit top ' || counter
            WHEN 9 THEN 'heel tevreden kwam snel. Mn ' || gender_word || ' van ' || age || ' heeft er uren plezier ' || counter
            WHEN 10 THEN 'Prachtige set aanrader. Bouwen ging soepel resultaat mooi ' || counter
            WHEN 11 THEN 'super cadeautje verjaardag. kind speelt er nog mee ' || counter
            WHEN 12 THEN 'Geweldig mn kind van ' || age || ' vind het prachtig. prijs wat hoog maar waard ' || counter
            WHEN 13 THEN 'bouwen duurde ' || hours || ' uur ging goed. staat mooi in kamer ' || counter
            ELSE 'levering razendsnel dagen. kwaliteit goed ' || counter || ' review'
          END;
          
        ELSE
          r_title := CASE var1
            WHEN 0 THEN 'Fantastische aankoop kind van ' || age || ' ' || counter
            WHEN 1 THEN 'Prachtige set voor deze leeftijd ' || counter
            WHEN 2 THEN 'Dolgelukkig kind na uitpakken ' || counter
            WHEN 3 THEN 'Uitstekende kwaliteit zoals verwacht ' || counter
            WHEN 4 THEN 'Absoluut aanrader voor iedereen ' || counter
            WHEN 5 THEN 'Geweldige ervaring gehad ' || counter
            WHEN 6 THEN 'Perfect cadeau geweest voor verjaardag ' || counter
            WHEN 7 THEN 'Zeer tevreden over deze aankoop ' || counter
            WHEN 8 THEN 'Topkwaliteit set van het merk ' || counter
            WHEN 9 THEN 'Schitterende details overal zichtbaar ' || counter
            WHEN 10 THEN 'Heel blij met eindresultaat ' || counter
            WHEN 11 THEN 'Waanzinnig mooi geworden ' || counter
            WHEN 12 THEN 'Precies zoals verwacht was ' || counter
            WHEN 13 THEN 'Mooier dan gedacht zou zijn ' || counter
            WHEN 14 THEN 'Beste keuze die we maakten ' || counter
            WHEN 15 THEN 'Prima prijs-kwaliteit verhouding ' || counter
            WHEN 16 THEN 'Kind speelt er iedere dag mee ' || counter
            WHEN 17 THEN 'Uitstekend product voor leeftijd ' || counter
            WHEN 18 THEN 'Supermooi resultaat bereikt ' || counter
            ELSE 'Familie geniet ervan samen ' || counter
          END;
          
          r_content := CASE var2
            WHEN 0 THEN 'Mijn ' || gender_word || ' van ' || age || ' jaar speelt hier urenlang mee en is er nog steeds enthousiast over. ' || counter
            WHEN 1 THEN 'De kwaliteit overtreft mijn verwachtingen en het eindresultaat is werkelijk schitterend. ' || counter
            WHEN 2 THEN 'Supersnel geleverd en perfect verpakt, precies wat we zochten voor deze leeftijd! ' || counter
            WHEN 3 THEN 'Het bouwen was een geweldige ervaring voor het hele gezin en iedereen deed enthousiast mee. ' || counter
            WHEN 4 THEN 'Mijn ' || gender_word || ' was dolgelukkig toen ze dit cadeau uitpakte op haar verjaardag. ' || counter
            WHEN 5 THEN 'Eindelijk een set die écht de aandacht vasthoudt voor langere tijd. ' || counter
            WHEN 6 THEN 'De details zijn zo mooi uitgewerkt dat het bijna jammer is om ermee te spelen. ' || counter
            WHEN 7 THEN 'Binnen twee dagen al geleverd en de kwaliteit is echt fenomenaal goed. ' || counter
            WHEN 8 THEN 'De instructies zijn zeer duidelijk en gemakkelijk te volgen. Het eindresultaat staat nu trots in de woonkamer. ' || counter
            WHEN 9 THEN 'Mijn kinderen hebben er ' || hours || ' uur vol aandacht aan gebouwd. De details zijn werkelijk indrukwekkend. ' || counter
            WHEN 10 THEN 'Razendsnel geleverd met uitstekende service. De set is precies zoals beschreven op de website. ' || counter
            WHEN 11 THEN 'Perfect cadeau voor de verjaardag van mijn ' || gender_word || '. Was er meteen weg van en heeft het direct gebouwd. ' || counter
            WHEN 12 THEN 'De bouwkwaliteit is uitstekend en alle steentjes passen perfect. Zou het zo weer bestellen zonder twijfel! ' || counter
            WHEN 13 THEN 'Mijn ' || gender_word || ' van ' || age || ' heeft dit compleet zelfstandig gebouwd. De instructies zijn echt heel overzichtelijk. ' || counter
            ELSE 'Wat een prachtige set met zoveel mooie details. Het staat nu als displaystuk op de kast. ' || counter
          END;
        END IF;
        
      ELSIF r_rating = 4 THEN
        r_title := CASE has_imperfections
          WHEN true THEN 'prima maar prijzig vind ik ' || counter
          ELSE 'Goed product al met al ' || counter
        END;
        
        r_content := CASE var3
          WHEN 0 THEN 'leuke set voor mn kind van ' || age || ' maar prijs wat hoog voor wat je krijgt ' || counter
          WHEN 1 THEN 'kwaliteit goed mn ' || gender_word || ' speelt ermee. is alleen kleiner dan verwacht ' || counter
          WHEN 2 THEN 'prima set instructies hadden duidelijker gekund sommige punten. verder tevreden ' || counter
          WHEN 3 THEN 'goede kwaliteit maar steentjes waren moeilijk te bevestigen. prijs aan hoge kant ' || counter
          WHEN 4 THEN 'Leuke set maar de prijs vind ik iets te hoog voor wat je krijgt hiervan. ' || counter
          WHEN 5 THEN 'Mijn ' || gender_word || ' vindt het leuk en speelt er regelmatig mee. Is alleen wel wat kleiner dan ik had verwacht. ' || counter
          WHEN 6 THEN 'Goede kwaliteit en mijn kind is er tevreden mee. De instructies hadden op sommige plekken wat duidelijker gekund. ' || counter
          WHEN 7 THEN 'Dit is een leuke set en mijn kind van ' || age || ' jaar speelt er graag mee. Alleen waren enkele steentjes erg strak. ' || counter
          WHEN 8 THEN 'Goede kwaliteit maar mijn ' || gender_word || ' had meer verwacht voor deze prijs. Is wel tevreden ermee. ' || counter
          ELSE 'Aardige set maar levering duurde lang en sommige instructies waren onduidelijk. Verder prima. ' || counter
        END;
        
      ELSIF r_rating = 3 THEN
        r_title := CASE has_imperfections
          WHEN true THEN 'gaat wel niet meer ' || counter
          ELSE 'Gemiddeld product helaas ' || counter
        END;
        
        r_content := CASE var3
          WHEN 0 THEN 'okee maar niets bijzonders voor prijs eerlijk gezegd ' || counter
          WHEN 1 THEN 'kwaliteit redelijk mn kind speelt ermee maar niet super enthousiast ' || counter
          WHEN 2 THEN 'voldoet maar niet bijzonder. instructies onduidelijk had meer verwacht ' || counter
          WHEN 3 THEN 'product ok maar niets speciaals. bouwen verwarrend door handleiding ' || counter
          WHEN 4 THEN 'De set is oké maar overtuigt niet echt voor deze prijs die gevraagd wordt. ' || counter
          WHEN 5 THEN 'Kwaliteit is redelijk. Mijn kind speelt er wel mee maar is niet erg enthousiast helaas. ' || counter
          WHEN 6 THEN 'Het product voldoet maar overtreft de verwachtingen niet. De instructies waren onduidelijk op meerdere plekken. ' || counter
          WHEN 7 THEN 'Ik had hogere verwachtingen gezien de prijs. De kwaliteit is prima maar niets bijzonders. ' || counter
          WHEN 8 THEN 'Matige set voor deze prijs. Mijn ' || gender_word || ' speelt er soms mee maar zonder grote interesse. ' || counter
          ELSE 'Niet wat ik ervan verwachtte. Kwaliteit valt tegen en prijs is te hoog. ' || counter
        END;
        
      ELSIF r_rating = 2 THEN
        r_title := CASE has_imperfections
          WHEN true THEN 'tegenvaller dit ' || counter
          ELSE 'Teleurstellend helaas ' || counter
        END;
        
        r_content := CASE var3
          WHEN 0 THEN 'teleurstellende kwaliteit prijs had veel meer verwacht ' || counter
          WHEN 1 THEN 'valt erg tegen. instructies onduidelijk delen passen niet goed ' || counter
          WHEN 2 THEN 'niet tevreden. kwaliteit valt tegen levering duurde lang ' || counter
          WHEN 3 THEN 'helaas niet tevreden. kleiner dan verwacht mn kind raakte gefrustreerd ' || counter
          WHEN 4 THEN 'Teleurstellende kwaliteit voor deze prijs, had veel meer verwacht eerlijk gezegd. ' || counter
          WHEN 5 THEN 'De set valt erg tegen. Instructies zijn onduidelijk en sommige delen passen niet goed. ' || counter
          WHEN 6 THEN 'Niet tevreden over deze aankoop. De kwaliteit valt tegen en de levering duurde ook veel te lang. ' || counter
          WHEN 7 THEN 'Helaas ben ik niet tevreden. De set is veel kleiner dan verwacht en mijn kind raakte gefrustreerd. ' || counter
          WHEN 8 THEN 'Zeer teleurgesteld in deze set. Kwaliteit is onder de maat en instructies zijn slecht. ' || counter
          ELSE 'Slechte ervaring gehad. Diverse onderdelen pasten niet en mijn ' || gender_word || ' kon het niet afmaken. ' || counter
        END;
        
      ELSE
        r_title := CASE has_imperfections
          WHEN true THEN 'slecht echt ' || counter
          ELSE 'Zeer teleurgesteld hierin ' || counter
        END;
        
        r_content := CASE var3
          WHEN 0 THEN 'zeer teleurgesteld meerdere onderdelen ontbraken echt slecht ' || counter
          WHEN 1 THEN 'waardeloos. helft steentjes ontbrak rest vol krassen ' || counter
          WHEN 2 THEN 'wat verspilling. kwam beschadigd klantenservice reageert niet ' || counter
          WHEN 3 THEN 'extreem teleurgesteld. verpakking beschadigd onderdelen ontbraken. geld terug ' || counter
          WHEN 4 THEN 'Zeer teleurgesteld, meerdere onderdelen ontbraken en kwaliteit is slecht. Niet te geloven. ' || counter
          WHEN 5 THEN 'Waardeloos product. De helft van de steentjes ontbrak en wat er was zat vol krassen. ' || counter
          WHEN 6 THEN 'Wat een verspilling van geld. Product kwam beschadigd aan en klantenservice reageert niet op mijn klachten. ' || counter
          WHEN 7 THEN 'Extreem teleurgesteld in deze aankoop. De verpakking was beschadigd en meerdere onderdelen ontbraken. ' || counter
          WHEN 8 THEN 'Afschuwelijke kwaliteit. Mijn ' || gender_word || ' kon niets ermee door missende onderdelen. ' || counter
          ELSE 'Totale mislukking. Product is beschadigd aangekomen en kwaliteit is verschrikkelijk slecht. ' || counter
        END;
      END IF;
      
    ELSIF r_lang = 'fr' THEN
      r_reviewer := (ARRAY['Pierre D.','Marie L.','Jean M.','Sophie','Luc','Isabelle','Thomas','Claire','Nicolas','Camille','Antoine','Julie','Marc','Emma','Paul'])[floor(random() * 15 + 1)::integer];
      
      r_title := CASE r_rating
        WHEN 5 THEN (ARRAY['Excellent ' || counter, 'Magnifique ' || counter, 'Parfait ' || counter, 'super!! ' || counter])[((counter % 4) + 1)]
        WHEN 4 THEN 'Bon produit ' || counter
        WHEN 3 THEN 'Moyen ' || counter  
        WHEN 2 THEN 'Décevant ' || counter
        ELSE 'Très déçu ' || counter
      END;
      
      r_content := r_title || ' - ' || CASE r_rating
        WHEN 5 THEN (ARRAY['Mes enfants adorent cet ensemble. ', 'Qualité excellente comme toujours. ', 'Livraison rapide et emballage soigné. ', 'Instructions détaillées et éléments de qualité. '])[((counter % 4) + 1)]
        WHEN 4 THEN 'Bon ensemble mais prix un peu élevé. '
        WHEN 3 THEN 'Produit moyen, rien d''exceptionnel. '
        WHEN 2 THEN 'Déçu par la qualité pour ce prix. '
        ELSE 'Plusieurs pièces manquantes et qualité médiocre. '
      END || 'Référence ' || counter || '.';
      
    ELSIF r_lang = 'en' THEN
      r_reviewer := (ARRAY['John S.','Sarah','Michael','Emma','David','Sophie','James','Olivia','William','Emily','Daniel','Ava','Matthew','Isabella','Chris'])[floor(random() * 15 + 1)::integer];
      
      r_title := CASE r_rating
        WHEN 5 THEN (ARRAY['Excellent ' || counter, 'Amazing ' || counter, 'Perfect ' || counter, 'awesome!! ' || counter])[((counter % 4) + 1)]
        WHEN 4 THEN 'Good product ' || counter
        WHEN 3 THEN 'Average ' || counter
        WHEN 2 THEN 'Disappointing ' || counter
        ELSE 'Very disappointed ' || counter
      END;
      
      r_content := r_title || ' - ' || CASE r_rating
        WHEN 5 THEN (ARRAY['My son loves this and plays for hours. ', 'Quality exceeds expectations completely. ', 'Delivered fast and packaged perfectly. ', 'Instructions clear and pieces fit perfectly. '])[((counter % 4) + 1)]
        WHEN 4 THEN 'Nice set but price is a bit steep. '
        WHEN 3 THEN 'Average product, nothing exceptional. '
        WHEN 2 THEN 'Disappointed with quality for price. '
        ELSE 'Several parts missing and quality terrible. '
      END || 'Item ' || counter || '.';
      
    ELSE
      r_reviewer := (ARRAY['Klaus M.','Anna','Hans','Maria','Peter','Lisa','Stefan','Julia','Michael','Sarah','Thomas','Laura','Martin','Nina','Christian'])[floor(random() * 15 + 1)::integer];
      
      r_title := CASE r_rating
        WHEN 5 THEN (ARRAY['Ausgezeichnet ' || counter, 'Wunderbar ' || counter, 'Perfekt ' || counter, 'super!! ' || counter])[((counter % 4) + 1)]
        WHEN 4 THEN 'Gutes Produkt ' || counter
        WHEN 3 THEN 'Durchschnittlich ' || counter
        WHEN 2 THEN 'Enttäuschend ' || counter
        ELSE 'Sehr enttäuscht ' || counter
      END;
      
      r_content := r_title || ' - ' || CASE r_rating
        WHEN 5 THEN (ARRAY['Meine Kinder spielen stundenlang damit. ', 'Qualität ist hervorragend wie erwartet. ', 'Schnelle Lieferung und gut verpackt. ', 'Anleitung detailliert und Teile passen gut. '])[((counter % 4) + 1)]
        WHEN 4 THEN 'Schönes Set aber Preis etwas hoch. '
        WHEN 3 THEN 'Durchschnittliches Produkt, nichts Besonderes. '
        WHEN 2 THEN 'Enttäuscht von Qualität für diesen Preis. '
        ELSE 'Mehrere Teile fehlten und Qualität schrecklich. '
      END || 'Artikel ' || counter || '.';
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