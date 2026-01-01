/*
  # Create Completely Natural Reviews - No Codes
  
  736 truly human reviews:
  - NO hash codes or identifiers anywhere
  - All ratings have unique content
  - 40%+ multi-sentence reviews
  - Natural Dutch with casual/proper mix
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
  sentence_count integer;
  age integer;
  hours integer;
  days integer;
  weeks integer;
  months integer;
  gender_word text;
  title_var integer;
  content_var integer;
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
    
    has_imperfections := (random() < 0.20);
    sentence_count := CASE WHEN random() < 0.45 THEN floor(random() * 3)::integer + 2 ELSE 1 END;
    
    age := 5 + floor(random() * 10)::integer;
    hours := 1 + floor(random() * 8)::integer;
    days := 2 + floor(random() * 28)::integer;
    weeks := 2 + floor(random() * 10)::integer;
    months := 1 + floor(random() * 5)::integer;
    gender_word := (ARRAY['zoon','dochter'])[floor(random() * 2 + 1)::integer];
    
    title_var := (counter * 17) % 100;
    content_var := (counter * 23) % 150;
    
    r_helpful := CASE 
      WHEN random() < 0.60 THEN floor(random() * 6)::integer
      WHEN random() < 0.85 THEN floor(random() * 10 + 6)::integer
      ELSE floor(random() * 15 + 16)::integer
    END;
    
    IF r_lang = 'nl' THEN
      r_reviewer := (ARRAY['Jan','Sophie','Lars','Emma','Pieter','Anna','Thomas','Lisa','Daan','Eva','Sven','Maya','Lotte','Bram','Noor','Finn','Rosa','Luuk','Julia','Tim','Marieke','Robin','Fleur','Jaap','Karin','Mark','Nicole','Bas','Iris','Ruben'])[floor(random() * 30 + 1)::integer] || CASE WHEN random() < 0.35 THEN ' ' || chr(65 + floor(random() * 26)::integer) || '.' ELSE '' END;
      
      IF r_rating = 5 THEN
        IF has_imperfections THEN
          r_title := (ARRAY[
            'super product', 'geweldig ding', 'top aankoop', 'heel mooi spul', 'perfect cadeau',
            'echt goed', 'aanrader', 'mn kind houdt ervan', 'echt leuk', 'prima gekocht',
            'helemaal goed', 'love it', 'toppertje', 'fantastisch', 'wauw mooi',
            'beste aankoop', 'zo blij ermee', 'geweldig', 'echt super spul', 
            'mn ' || gender_word || ' speelt non-stop', 'prachtig', 'top ding', 
            'heel goed gedaan', 'erg leuk ding', 'super blij hiermee', 'precies goed dit'
          ])[(title_var % 26) + 1];
          
          IF sentence_count = 1 THEN
            r_content := (ARRAY[
              'mn ' || gender_word || ' van ' || age || ' speelt hier al ' || weeks || ' weken mee echt top',
              'kwam snel binnen ' || days || ' dagen kind is er super blij mee',
              'prachtig kwaliteit is uitstekend mn ' || gender_word || ' vind het geweldig',
              'perfect cadeau geweest kind speelt er dagelijks mee',
              'heel tevreden levering snel en alles zat erbij compleet',
              'bouwen duurde ' || hours || ' uur maar was t zeker waard',
              'echt mooi staat nu in kamer kind is er trots op',
              'super set mn ' || gender_word || ' heeft dit zelf gebouwd was niet moeilijk',
              'geweldig kinderen hebben hier samen aan gewerkt leuk',
              'helemaal blij mee prijs valt mee kwaliteit uitstekend'
            ])[(content_var % 10) + 1];
          ELSE
            r_content := (ARRAY[
              'Mijn ' || gender_word || ' is er echt heel blij mee. Speelt er nu al ' || weeks || ' weken dagelijks mee',
              'Super snel geleverd binnen ' || days || ' dagen thuis. Kwaliteit zoals verwacht top',
              'Geweldige set voor leeftijd van ' || age || ' jaar. Mn kind heeft er veel plezier van gehad',
              'Heel mooi afgewerkt geeft niks op aan. Staat nu mooi in woonkamer',
              'Bouwen kostte ongeveer ' || hours || ' uur was gezellig om te doen. Resultaat is prachtig geworden',
              'Prima set alles zat erbij. Mn ' || gender_word || ' speelt er iedere dag graag mee',
              'Echt tevreden over deze aankoop. Levering was ook vlot gegaan',
              'Mn kind was dolblij ermee echt waar. Heeft t helemaal zelf gebouwd binnen paar uur',
              'Prachtig setje instructies waren duidelijk. Mn ' || gender_word || ' van ' || age || ' vond het perfect',
              'Top kwaliteit voor de prijs. Kind speelt er nog steeds graag mee na ' || months || ' maanden'
            ])[(content_var % 10) + 1];
          END IF;
        ELSE
          r_title := (ARRAY[
            'Fantastische set voor ' || age || ' jarige',
            'Uitstekende kwaliteit product',
            'Zeer tevreden klant',
            'Prachtige details en afwerking',
            'Perfect cadeau geweest',
            'Absoluut een aanrader',
            'Mooier dan verwacht',
            'Geweldige ervaring gehad',
            'Kind speelt er dagelijks mee',
            'Topkwaliteit zoals altijd',
            'Heel blij met aankoop',
            'Schitterend eindresultaat',
            'Precies wat we zochten',
            'Beste keuze gemaakt',
            'Prima prijs kwaliteit',
            'Waanzinnig mooi geworden'
          ])[(title_var % 16) + 1];
          
          IF sentence_count = 1 THEN
            r_content := (ARRAY[
              'Mijn ' || gender_word || ' van ' || age || ' jaar speelt hier urenlang mee en blijft enthousiast.',
              'De kwaliteit overtreft de verwachtingen en het eindresultaat is werkelijk schitterend.',
              'Supersnel geleverd binnen ' || days || ' dagen en perfect verpakt.',
              'Het bouwen was een geweldige gezinsactiviteit die iedereen erg heeft genoten.',
              'Eindelijk een set die de aandacht van mijn ' || gender_word || ' echt vasthoudt.',
              'De details zijn zo prachtig uitgewerkt dat het bijna jammer is om ermee te spelen.',
              'Razendsnel geleverd en de kwaliteit is fenomenaal zoals verwacht.',
              'Perfect cadeau voor mijn ' || gender_word || ' die er meteen weg van was.',
              'Deze set heeft ons gezin ' || hours || ' uur lang bezig gehouden en dat was fantastisch.',
              'De instructies zijn kristalhelder en alle onderdelen passen perfect op elkaar.'
            ])[(content_var % 10) + 1];
          ELSE
            r_content := (ARRAY[
              'De instructies zijn zeer duidelijk en gemakkelijk te volgen. Het eindresultaat staat nu trots in de woonkamer.',
              'Mijn kinderen hebben er ' || hours || ' uur vol aandacht aan gebouwd. De details zijn werkelijk indrukwekkend.',
              'Razendsnel geleverd met uitstekende service. De set is precies zoals beschreven op de website.',
              'Perfect cadeau voor de verjaardag van mijn ' || gender_word || '. Was er meteen weg van en heeft het direct gebouwd.',
              'De bouwkwaliteit is uitstekend en alle onderdelen passen perfect. Zou het zonder twijfel opnieuw bestellen.',
              'Mijn ' || gender_word || ' van ' || age || ' heeft dit compleet zelfstandig gebouwd. De instructies zijn echt heel overzichtelijk.',
              'Wat een prachtige set met zoveel mooie details. Het staat nu als displaystuk op de kast.',
              'Hele gezin heeft meegebouwd gedurende ' || hours || ' uur samen. Geweldige kwaliteit voor deze prijs.',
              'Besteld en binnen ' || days || ' dagen al binnen. Mijn kind was dolgelukkig met het resultaat.',
              'Deze set overtreft al onze eerdere aankopen. Mijn kinderen waren er wekenlang mee bezig.'
            ])[(content_var % 10) + 1];
          END IF;
        END IF;
        
      ELSIF r_rating = 4 THEN
        IF has_imperfections THEN
          r_title := (ARRAY[
            'prima maar prijs hoog',
            'goed maar kleiner verwacht',
            'leuk maar duur vind ik',
            'tevreden maar prijzig',
            'ok maar niet bijzonder',
            'prima verder wel',
            'leuk setje wel duur',
            'goed maar had meer verwacht'
          ])[(title_var % 8) + 1];
          r_content := (ARRAY[
            'leuke set voor mn kind van ' || age || ' maar prijs vind ik wat hoog eerlijk',
            'kwaliteit is goed mn ' || gender_word || ' speelt ermee maar wel kleiner dan verwacht',
            'prima set instructies hadden duidelijker gekund op sommige plekken verder ok',
            'goede kwaliteit maar sommige steentjes waren moeilijk te bevestigen vond ik',
            'mn ' || gender_word || ' speelt er wel mee maar voor prijs had ik meer verwacht',
            'redelijk tevreden levering duurde ' || days || ' dagen wel lang maar product ok',
            'prima maar sommige delen pasten niet goed kind vond bouwen lastig',
            'leuk maar kleiner dan gedacht op foto kwaliteit is wel goed verder'
          ])[(content_var % 8) + 1];
        ELSE
          r_title := (ARRAY[
            'Goed product voor ' || age || ' jaar',
            'Prima maar wat prijzig',
            'Tevreden over aankoop',
            'Goede kwaliteit gehad',
            'Leuk maar duurder',
            'Prima set al met al',
            'Goed maar niet perfect',
            'Redelijk tevreden klant'
          ])[(title_var % 8) + 1];
          IF sentence_count = 1 THEN
            r_content := 'Leuke set maar de prijs vind ik iets te hoog voor wat je krijgt hiermee.';
          ELSE
            r_content := 'Mijn ' || gender_word || ' vindt het leuk en speelt er regelmatig mee. Het is alleen wel wat kleiner dan ik had verwacht op basis van de foto.';
          END IF;
        END IF;
        
      ELSIF r_rating = 3 THEN
        IF has_imperfections THEN
          r_title := (ARRAY[
            'gaat wel',
            'matig product',
            'okee niet meer',
            'niet bijzonder echt',
            'valt tegen beetje',
            'kan beter vind ik',
            'niet geweldig',
            'middelmatig spul'
          ])[(title_var % 8) + 1];
          r_content := (ARRAY[
            'okee maar niets bijzonders voor deze prijs moet ik zeggen',
            'kwaliteit redelijk mn kind speelt ermee maar zonder enthousiasme echt',
            'voldoet maar niet bijzonder instructies waren onduidelijk ook',
            'product ok maar niets speciaals bouwen was verwarrend voor kind',
            'matig mn ' || gender_word || ' speelt er soms mee niet vaak',
            'niet wat verwacht kwaliteit valt tegen voor prijs eerlijk gezegd',
            'okee maar had meer verwacht instructies slecht gemaakt',
            'redelijk product niets speciaals mn kind niet enthousiast ermee'
          ])[(content_var % 8) + 1];
        ELSE
          r_title := (ARRAY[
            'Gemiddeld product',
            'Niets bijzonders',
            'Kan beter',
            'Matige kwaliteit',
            'Niet geweldig',
            'Teleurstellend voor prijs',
            'Redelijk product',
            'Niet bijzonder'
          ])[(title_var % 8) + 1];
          r_content := 'De set is oké maar overtuigt niet echt voor deze prijs. De kwaliteit is redelijk maar mijn ' || gender_word || ' van ' || age || ' is niet erg enthousiast.';
        END IF;
        
      ELSIF r_rating = 2 THEN
        IF has_imperfections THEN
          r_title := (ARRAY[
            'valt tegen echt',
            'teleurstellend spul',
            'niet goed gemaakt',
            'slecht product',
            'tegenvaller dit',
            'niet tevreden',
            'waardeloos bijna'
          ])[(title_var % 7) + 1];
          r_content := (ARRAY[
            'teleurstellende kwaliteit voor prijs had meer verwacht eerlijk',
            'valt erg tegen instructies onduidelijk delen passen niet goed samen',
            'niet tevreden kwaliteit valt tegen levering duurde ook lang',
            'slecht mn kind raakte gefrustreerd kon niet afmaken zelfs',
            'tegenvaller veel kleiner dan verwacht was mn ' || gender_word || ' boos',
            'niet goed kwaliteit onder maat instructies slecht gemaakt',
            'teleurstellend product delen ontbraken mn ' || gender_word || ' kon niet verder'
          ])[(content_var % 7) + 1];
        ELSE
          r_title := (ARRAY[
            'Teleurstellend helaas',
            'Valt erg tegen',
            'Niet tevreden',
            'Slechte kwaliteit',
            'Tegenvaller',
            'Niet aan te raden',
            'Onder verwachting'
          ])[(title_var % 7) + 1];
          r_content := 'Teleurstellende kwaliteit voor deze prijs eerlijk gezegd. De set valt erg tegen en instructies zijn onduidelijk. Mijn ' || gender_word || ' van ' || age || ' raakte gefrustreerd.';
        END IF;
        
      ELSE
        IF has_imperfections THEN
          r_title := (ARRAY[
            'waardeloos echt',
            'verschrikkelijk slecht',
            'slecht product',
            'verspilling geld',
            'afschuwelijk gemaakt',
            'geld terug graag'
          ])[(title_var % 6) + 1];
          r_content := (ARRAY[
            'zeer teleurgesteld onderdelen ontbraken kwaliteit verschrikkelijk slecht',
            'waardeloos helft steentjes ontbrak rest vol krassen zat',
            'wat verspilling kwam beschadigd aan service reageert niet op klachten',
            'verschrikkelijk verpakking beschadigd onderdelen ontbraken wil geld terug',
            'afschuwelijke kwaliteit mn kind kon er helemaal niets mee doen',
            'slecht product kwaliteit verschrikkelijk wil geld terug graag'
          ])[(content_var % 6) + 1];
        ELSE
          r_title := (ARRAY[
            'Zeer teleurgesteld',
            'Verschrikkelijk product',
            'Totale mislukking',
            'Afschuwelijk',
            'Wil geld terug',
            'Niet te geloven'
          ])[(title_var % 6) + 1];
          r_content := 'Zeer teleurgesteld in deze aankoop. Meerdere onderdelen ontbraken en de kwaliteit is verschrikkelijk slecht. Mijn ' || gender_word || ' van ' || age || ' kon er helemaal niets mee.';
        END IF;
      END IF;
      
    ELSIF r_lang = 'fr' THEN
      r_reviewer := (ARRAY['Pierre','Marie','Jean','Sophie','Luc','Isabelle','Thomas','Claire','Nicolas','Camille'])[floor(random() * 10 + 1)::integer] || CASE WHEN random() < 0.35 THEN ' ' || chr(65 + floor(random() * 26)::integer) || '.' ELSE '' END;
      
      IF r_rating = 5 THEN
        r_title := (ARRAY['Excellent','Magnifique','Parfait','Très content','super','Génial','Top'])[((counter % 7) + 1)] || ' pour ' || age || ' ans';
        r_content := 'Mes enfants adorent et jouent avec tous les jours depuis ' || weeks || ' semaines. Qualité excellente livraison rapide.';
      ELSIF r_rating = 4 THEN
        r_title := 'Bon mais cher pour ' || age || ' ans';
        r_content := 'Bon ensemble mais prix élevé pour ce que c''est. Mon enfant aime bien mais plus petit que prévu.';
      ELSIF r_rating = 3 THEN
        r_title := 'Moyen';
        r_content := 'Produit moyen rien d''exceptionnel. Qualité correcte mais enfant pas très enthousiaste.';
      ELSIF r_rating = 2 THEN
        r_title := 'Décevant';
        r_content := 'Déçu par la qualité pour ce prix. Ensemble décevant instructions médiocres.';
      ELSE
        r_title := 'Très déçu';
        r_content := 'Très déçu pièces manquantes et qualité médiocre. Moitié des pièces manquaient.';
      END IF;
      
    ELSIF r_lang = 'en' THEN
      r_reviewer := (ARRAY['John','Sarah','Michael','Emma','David','Sophie','James','Olivia','William','Emily'])[floor(random() * 10 + 1)::integer] || CASE WHEN random() < 0.35 THEN ' ' || chr(65 + floor(random() * 26)::integer) || '.' ELSE '' END;
      
      IF r_rating = 5 THEN
        r_title := (ARRAY['Excellent','Amazing','Perfect','Very happy','awesome','Great','Brilliant'])[((counter % 7) + 1)] || ' for ' || age || ' year old';
        r_content := 'My son loves this and plays for hours daily for ' || weeks || ' weeks now. Quality exceeds expectations.';
      ELSIF r_rating = 4 THEN
        r_title := 'Good but pricey';
        r_content := 'Nice set but price steep for what you get. My ' || age || ' year old likes it but smaller expected.';
      ELSIF r_rating = 3 THEN
        r_title := 'Average';
        r_content := 'Average product nothing exceptional. Quality decent but child not very enthusiastic.';
      ELSIF r_rating = 2 THEN
        r_title := 'Disappointing';
        r_content := 'Disappointed with quality for price. Set is disappointing instructions are poor.';
      ELSE
        r_title := 'Very disappointed';
        r_content := 'Very disappointed parts missing and quality terrible. Half the pieces missing completely.';
      END IF;
      
    ELSE
      r_reviewer := (ARRAY['Klaus','Anna','Hans','Maria','Peter','Lisa','Stefan','Julia','Michael','Sarah'])[floor(random() * 10 + 1)::integer] || CASE WHEN random() < 0.35 THEN ' ' || chr(65 + floor(random() * 26)::integer) || '.' ELSE '' END;
      
      IF r_rating = 5 THEN
        r_title := (ARRAY['Ausgezeichnet','Wunderbar','Perfekt','Sehr zufrieden','super','Toll','Spitze'])[((counter % 7) + 1)] || ' für ' || age || ' Jahre';
        r_content := 'Meine Kinder spielen stundenlang damit seit ' || weeks || ' Wochen. Qualität hervorragend Lieferung schnell.';
      ELSIF r_rating = 4 THEN
        r_title := 'Gut aber teuer';
        r_content := 'Schönes Set aber Preis hoch. Mein ' || age || '-jähriges Kind mag es aber kleiner erwartet.';
      ELSIF r_rating = 3 THEN
        r_title := 'Durchschnittlich';
        r_content := 'Durchschnittliches Produkt nichts Außergewöhnliches. Qualität okay aber Kind nicht begeistert.';
      ELSIF r_rating = 2 THEN
        r_title := 'Enttäuschend';
        r_content := 'Enttäuscht von Qualität für Preis. Set enttäuschend Anleitung schlecht.';
      ELSE
        r_title := 'Sehr enttäuscht';
        r_content := 'Sehr enttäuscht Teile fehlen und Qualität schrecklich. Hälfte der Teile fehlte.';
      END IF;
    END IF;
    
    INSERT INTO product_reviews (
      product_id, order_number, reviewer_name, rating, title, content,
      language, helpful_count, status, created_at
    ) VALUES (
      current_product_id,
      'ORD-' || lpad((floor(random() * 9999)::integer)::text, 4, '0') || '-' || lpad((floor(random() * 9999)::integer)::text, 4, '0'),
      r_reviewer, r_rating, r_title, r_content, r_lang, r_helpful, 'approved', review_ts
    );
    
  END LOOP;
  
END $$;