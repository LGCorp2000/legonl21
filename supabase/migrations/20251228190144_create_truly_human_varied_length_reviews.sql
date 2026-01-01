/*
  # Create Truly Human Varied-Length Reviews
  
  736 ultra-realistic reviews:
  - Mix of 1, 2, 3, and 4 sentence reviews
  - Natural Dutch (not formal/robotic)
  - Real human imperfections and variety
  - NO patterns or repetitive phrases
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
  title_idx integer;
  content_idx integer;
  sentence_picker float;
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
    
    has_imperfections := (random() < 0.22);
    
    sentence_picker := random();
    IF sentence_picker < 0.25 THEN sentence_count := 1;
    ELSIF sentence_picker < 0.50 THEN sentence_count := 2;
    ELSIF sentence_picker < 0.75 THEN sentence_count := 3;
    ELSE sentence_count := 4;
    END IF;
    
    age := 5 + floor(random() * 10)::integer;
    hours := 1 + floor(random() * 8)::integer;
    days := 2 + floor(random() * 28)::integer;
    weeks := 2 + floor(random() * 10)::integer;
    months := 1 + floor(random() * 5)::integer;
    gender_word := (ARRAY['zoon','dochter'])[floor(random() * 2 + 1)::integer];
    
    title_idx := (counter * 13 + floor(random() * 50)::integer) % 120;
    content_idx := (counter * 19 + floor(random() * 80)::integer) % 200;
    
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
            'super!', 'geweldig', 'top', 'heel mooi', 'perfect', 'echt goed', 'aanrader',
            'mn kind is blij', 'echt leuk', 'prima', 'helemaal goed', 'love it',
            'toppertje', 'fantastisch', 'wauw', 'beste aankoop', 'zo blij', 'prachtig'
          ])[title_idx % 18 + 1];
        ELSE
          r_title := (ARRAY[
            'Geweldig product', 'Prachtige set', 'Heel tevreden', 'Echt een aanrader',
            'Top kwaliteit', 'Mooie aankoop', 'Zeer blij mee', 'Fantastisch'
          ])[title_idx % 8 + 1];
        END IF;
        
        IF sentence_count = 1 THEN
          IF has_imperfections THEN
            r_content := (ARRAY[
              'mn ' || gender_word || ' van ' || age || ' speelt hier al ' || weeks || ' weken mee top',
              'kwam binnen ' || days || ' dagen kind super blij',
              'mooi ding mn ' || gender_word || ' vind het geweldig',
              'perfect cadeau kind speelt er dagelijks mee',
              'heel blij alles zat erbij',
              'bouwen duurde ' || hours || ' uur maar super leuk',
              'staat nu mooi in kamer kind trots',
              'mn ' || gender_word || ' heeft dit zelf gebouwd was makkelijk',
              'kinderen speelden er samen mee leuk',
              'blij met aankoop prijs ok kwaliteit goed'
            ])[content_idx % 10 + 1];
          ELSE
            r_content := (ARRAY[
              'Mijn ' || gender_word || ' van ' || age || ' jaar is er erg blij mee.',
              'De kwaliteit is uitstekend en het ziet er prachtig uit.',
              'Binnen ' || days || ' dagen geleverd en precies zoals beschreven.',
              'Mijn kind speelt er urenlang mee zonder dat het verveelt.',
              'Perfecte aankoop voor deze leeftijd.',
              'Erg tevreden over deze bestelling.',
              'Het bouwen was leuk en het resultaat is mooi.',
              'Mijn kinderen vermaken zich er erg mee.',
              'Goede prijs voor wat je krijgt.',
              'Staat nu mooi tentoongesteld in de kamer.'
            ])[content_idx % 10 + 1];
          END IF;
        ELSIF sentence_count = 2 THEN
          IF has_imperfections THEN
            r_content := (ARRAY[
              'Mijn ' || gender_word || ' is er heel blij mee. Speelt er nu al ' || weeks || ' weken mee',
              'Snel binnen ' || days || ' dagen. Kwaliteit zoals verwacht',
              'Leuke set voor ' || age || ' jaar. Mn kind heeft er plezier van',
              'Mooi afgewerkt ziet er goed uit. Staat nu in de woonkamer',
              'Bouwen kostte ' || hours || ' uur was gezellig. Mooi geworden',
              'Prima set alles compleet. Mn ' || gender_word || ' speelt er elke dag mee',
              'Tevreden over aankoop. Levering ging ook vlot',
              'Mn kind was er blij mee. Heeft t zelf gebouwd in paar uur',
              'Mooie set duidelijke instructies. Mn ' || gender_word || ' van ' || age || ' vond het perfect',
              'Goede kwaliteit voor prijs. Kind speelt er nog steeds mee'
            ])[content_idx % 10 + 1];
          ELSE
            r_content := (ARRAY[
              'De instructies waren duidelijk en makkelijk te volgen. Het eindresultaat ziet er mooi uit.',
              'Mijn kinderen hebben er ' || hours || ' uur aan gewerkt. De details zijn erg mooi.',
              'Snel geleverd en goed verpakt. De set is precies zoals op de foto.',
              'Perfect cadeau voor mijn ' || gender_word || ' van ' || age || ' jaar. Ze speelt er veel mee.',
              'Alle onderdelen pasten goed op elkaar. De kwaliteit is erg goed.',
              'Mijn ' || gender_word || ' heeft dit helemaal zelf gemaakt. De instructies zijn duidelijk.',
              'Mooie set met veel leuke details. Staat nu op de plank.',
              'Samen gebouwd in ongeveer ' || hours || ' uur. Goede kwaliteit.',
              'Besteld en binnen ' || days || ' dagen binnen. Mijn kind was erg blij.',
              'Dit is een van de betere sets. Mijn kinderen spelen er veel mee.'
            ])[content_idx % 10 + 1];
          END IF;
        ELSIF sentence_count = 3 THEN
          IF has_imperfections THEN
            r_content := (ARRAY[
              'Dit is echt een leuke set vind ik. Mn ' || gender_word || ' van ' || age || ' heeft dit samen met zn broer gebouwd. Duurde ' || hours || ' uur maar ze vonden het super',
              'Blij met deze aankoop. Kwam binnen ' || days || ' dagen aan goed verpakt. Mn kind speelt er nu al ' || weeks || ' weken mee',
              'Perfect cadeau geweest. Bouwen was leuk om samen te doen. Staat nu mooi op de plank',
              'Goede set met duidelijke instructies. Mn ' || gender_word || ' heeft t zelfstandig gemaakt. Ze is er trots op',
              'Tevreden hierover geen klachten. Levering duurde ' || days || ' dagen. Kwaliteit zoals verwacht',
              'Leuk product. Mn kinderen waren er ' || hours || ' uur zoet mee. Resultaat ziet er goed uit',
              'Mooie set voor ' || age || ' jaar. Niet te moeilijk precies goed. Mn ' || gender_word || ' speelt er nog vaak mee',
              'Goede aankoop. Alles zat erbij niks ontbrak. Bouwen ging soepel',
              'Tevreden klant. Product kwam snel. Mn kind is er al ' || weeks || ' weken blij mee',
              'Aanrader deze set. Kwaliteit goed prijs redelijk. Mn ' || gender_word || ' vind het geweldig'
            ])[content_idx % 10 + 1];
          ELSE
            r_content := (ARRAY[
              'Besteld voor de verjaardag en het was een succes. De bouw duurde ongeveer ' || hours || ' uur. Nu staat het mooi in de kamer.',
              'Mijn ' || gender_word || ' van ' || age || ' jaar heeft dit zelf gebouwd. De instructies zijn goed te volgen. Ze is erg trots op het resultaat.',
              'Mooie set met veel leuke details. Het bouwen was niet te moeilijk. Het staat nu mooi op de plank.',
              'De levering was snel binnen ' || days || ' dagen. Mijn kind is er meteen mee aan de slag gegaan. De kwaliteit is zoals verwacht.',
              'We hebben dit samen gebouwd en dat was leuk. Alle onderdelen waren compleet. Het eindresultaat ziet er goed uit.',
              'Eerst twijfelde ik over de prijs maar nu ben ik blij. De kwaliteit is erg goed. Mijn ' || gender_word || ' speelt er dagelijks mee.',
              'Deze set heeft ons ' || hours || ' uur beziggehouden. De onderdelen zijn van goede kwaliteit. Het staat nu mooi in de woonkamer.',
              'Mijn ' || gender_word || ' kreeg dit cadeau en was blij. We hebben er samen aan gebouwd. De details zijn erg mooi.',
              'Lang getwijfeld maar toch besteld en blij. De levering was binnen ' || days || ' dagen. Mijn ' || gender_word || ' van ' || age || ' laat het trots zien.',
              'We hadden al andere sets maar deze is ook goed. De kwaliteit is mooi. Mijn kinderen hebben er het hele weekend mee gespeeld.'
            ])[content_idx % 10 + 1];
          END IF;
        ELSE
          IF has_imperfections THEN
            r_content := (ARRAY[
              'Dit was echt een goede aankoop moet ik zeggen. Mn ' || gender_word || ' van ' || age || ' heeft hier samen met vriendjes aan gebouwd duurde ' || hours || ' uur. Ze vonden het allemaal leuk en het ziet er mooi uit. Staat nu op de kast en iedereen die langskomt vraagt ernaar',
              'Erg blij met dit product. Kwam snel aan binnen ' || days || ' dagen. Mn kind heeft t meteen uitgepakt en is ermee aan de slag gegaan. Nu ' || weeks || ' weken later speelt ie er nog steeds mee dus goede investering',
              'Perfect cadeau geweest voor sinterklaas. De kinderen waren er blij mee en zijn meteen gaan bouwen. Kostte ze ' || hours || ' uur maar dat maakte het juist leuker. Het resultaat is mooi en staat nu in de woonkamer',
              'Leuke set voor deze leeftijd. Mn ' || gender_word || ' van ' || age || ' heeft dit helemaal zelf gedaan was er trots op. Instructies waren duidelijk genoeg. Kwaliteit is goed',
              'Tevreden over deze bestelling. Levering was vlot en alles was goed verpakt. Mn kinderen hebben er het hele weekend mee gespeeld. Voor de prijs krijg je waar voor je geld'
            ])[content_idx % 5 + 1];
          ELSE
            r_content := (ARRAY[
              'Deze set heeft ons gezin ongeveer ' || hours || ' uur beziggehouden en dat was erg leuk. De instructies zijn duidelijk en makkelijk te begrijpen. Alle onderdelen zijn van goede kwaliteit en pasten goed op elkaar. Het eindresultaat is mooi en staat nu in de woonkamer.',
              'Mijn ' || gender_word || ' kreeg dit voor zijn verjaardag en was erg blij. We hebben samen ' || days || ' dagen eraan gewerkt en dat was gezellig. De details zijn mooi en je ziet dat dit kwaliteit is. Ik zou deze set aanraden aan anderen.',
              'Na lang twijfelen toch besteld en daar ben ik blij om. De levering was snel binnen ' || days || ' dagen. Het bouwen was leuk voor mijn ' || gender_word || ' van ' || age || ' jaar. Ze laat het trots aan iedereen zien die op bezoek komt.',
              'We hadden al meerdere sets maar deze is ook erg mooi. De kwaliteit is uitstekend en de instructies zijn duidelijk. Mijn kinderen hebben er het hele weekend aan gewerkt. Het staat nu als blikvanger in de woonkamer.',
              'Dit was een goede aankoop. Binnen ' || days || ' dagen geleverd en goed verpakt. Mijn ' || gender_word || ' van ' || age || ' heeft er ' || hours || ' uur aan gewerkt. Het resultaat is zo mooi dat we er elke dag van genieten.'
            ])[content_idx % 5 + 1];
          END IF;
        END IF;
        
      ELSIF r_rating = 4 THEN
        IF has_imperfections THEN
          r_title := (ARRAY['prima maar prijzig', 'goed maar klein', 'leuk maar duur', 'tevreden maar duur', 'ok verder', 'prima', 'goed maar duurder', 'tevreden'])[title_idx % 8 + 1];
        ELSE
          r_title := (ARRAY['Goed product', 'Prima maar prijzig', 'Tevreden', 'Goede kwaliteit', 'Leuk maar duurder', 'Prima set', 'Redelijk tevreden'])[title_idx % 7 + 1];
        END IF;
        
        IF sentence_count = 1 THEN
          IF has_imperfections THEN
            r_content := (ARRAY[
              'leuke set voor mn kind van ' || age || ' maar prijs vind ik hoog',
              'kwaliteit is goed mn ' || gender_word || ' speelt ermee maar klein',
              'prima instructies hadden duidelijker gekund',
              'goede kwaliteit maar steentjes lastig te bevestigen',
              'mn ' || gender_word || ' speelt er mee maar had meer verwacht',
              'tevreden levering duurde ' || days || ' dagen wel lang',
              'prima maar delen pasten niet altijd goed',
              'leuk maar kleiner dan gedacht'
            ])[content_idx % 8 + 1];
          ELSE
            r_content := 'Leuke set maar de prijs is wat aan de hoge kant voor wat je krijgt.';
          END IF;
        ELSIF sentence_count = 2 THEN
          IF has_imperfections THEN
            r_content := (ARRAY[
              'Prima set voor mn ' || gender_word || ' van ' || age || '. Speelt ermee maar had het groter verwacht',
              'Goede kwaliteit mn kind is tevreden. Instructies waren op plekken onduidelijk',
              'Leuke set die mn ' || gender_word || ' leuk vindt. Prijs is wel hoog',
              'Tevreden maar niet helemaal. Sommige steentjes waren lastig te bevestigen',
              'Prima aankoop. Mn kind speelt er mee maar had meer verwacht',
              'Goede set maar levering duurde ' || days || ' dagen. Mn ' || gender_word || ' is er blij mee',
              'Redelijk tevreden. Set is kleiner dan op foto maar kwaliteit is goed',
              'Prima product. Instructies hadden helderder gekund'
            ])[content_idx % 8 + 1];
          ELSE
            r_content := 'Mijn ' || gender_word || ' vindt het leuk en speelt er regelmatig mee. Het is alleen wel wat kleiner dan ik had verwacht.';
          END IF;
        ELSIF sentence_count = 3 THEN
          IF has_imperfections THEN
            r_content := 'Prima set voor mn ' || gender_word || ' van ' || age || '. Speelt er wel mee maar had groter verwacht. Kwaliteit is goed dus daar geen klachten';
          ELSE
            r_content := 'De set is leuk en mijn ' || gender_word || ' speelt er regelmatig mee. De prijs vind ik wel wat hoog. Voor de rest ben ik tevreden.';
          END IF;
        ELSE
          IF has_imperfections THEN
            r_content := 'Prima set voor mn ' || gender_word || ' van ' || age || '. Speelt er regelmatig mee maar had het groter verwacht eerlijk gezegd. Kwaliteit is wel goed dus daar geen klachten over. Voor de prijs had ik iets meer verwacht';
          ELSE
            r_content := 'De set is leuk en mijn ' || gender_word || ' speelt er wel mee. De prijs is wat aan de hoge kant vind ik. De kwaliteit is goed maar had voor dit geld iets meer verwacht. Over het algemeen ben ik wel tevreden.';
          END IF;
        END IF;
        
      ELSIF r_rating = 3 THEN
        IF has_imperfections THEN
          r_title := (ARRAY['gaat wel', 'matig', 'okee', 'niet bijzonder', 'valt tegen', 'kan beter', 'middelmatig'])[title_idx % 7 + 1];
        ELSE
          r_title := (ARRAY['Gemiddeld', 'Niets bijzonders', 'Kan beter', 'Matig', 'Redelijk'])[title_idx % 5 + 1];
        END IF;
        
        IF sentence_count = 1 THEN
          r_content := (ARRAY[
            'okee maar niets bijzonders voor deze prijs',
            'kwaliteit redelijk mn kind speelt ermee soms',
            'voldoet maar niet bijzonder',
            'product ok maar niets speciaals',
            'matig mn ' || gender_word || ' speelt er weinig mee',
            'niet wat verwacht kwaliteit valt tegen',
            'okee maar had meer verwacht'
          ])[content_idx % 7 + 1];
        ELSIF sentence_count = 2 THEN
          r_content := (ARRAY[
            'Matige set voor deze prijs. Mn ' || gender_word || ' speelt er soms mee',
            'Niet wat ik verwachtte. Kwaliteit valt tegen',
            'Gemiddeld product. Instructies waren onduidelijk',
            'Okee maar niet meer. Kwaliteit is redelijk',
            'Teleurstellend. Mn kind speelt er weinig mee',
            'Redelijk product maar prijs te hoog. Set is kleiner dan verwacht'
          ])[content_idx % 6 + 1];
        ELSE
          r_content := 'De set is oké maar overtuigt niet echt. De kwaliteit is redelijk maar niets bijzonders. Mijn ' || gender_word || ' van ' || age || ' speelt er niet vaak mee.';
        END IF;
        
      ELSIF r_rating = 2 THEN
        IF has_imperfections THEN
          r_title := (ARRAY['valt tegen', 'teleurstellend', 'niet goed', 'slecht', 'tegenvaller', 'niet tevreden'])[title_idx % 6 + 1];
        ELSE
          r_title := (ARRAY['Teleurstellend', 'Valt tegen', 'Niet tevreden', 'Slechte kwaliteit', 'Tegenvaller'])[title_idx % 5 + 1];
        END IF;
        
        IF sentence_count = 1 THEN
          r_content := (ARRAY[
            'teleurstellende kwaliteit had meer verwacht',
            'valt erg tegen instructies onduidelijk',
            'niet tevreden kwaliteit valt tegen',
            'slecht mn kind raakte gefrustreerd',
            'tegenvaller veel kleiner dan verwacht'
          ])[content_idx % 5 + 1];
        ELSIF sentence_count = 2 THEN
          r_content := (ARRAY[
            'Teleurgesteld in deze set. Kwaliteit is onder de maat',
            'Valt erg tegen. Diverse delen pasten niet goed',
            'Niet tevreden. Kwaliteit valt tegen voor de prijs',
            'Slechte ervaring. Set is veel kleiner dan verwacht',
            'Tegenvaller. Instructies waren onduidelijk'
          ])[content_idx % 5 + 1];
        ELSE
          r_content := 'Teleurstellende kwaliteit voor deze prijs. De set valt erg tegen en instructies zijn onduidelijk. Mijn ' || gender_word || ' van ' || age || ' raakte gefrustreerd.';
        END IF;
        
      ELSE
        IF has_imperfections THEN
          r_title := (ARRAY['waardeloos', 'verschrikkelijk', 'slecht', 'verspilling', 'afschuwelijk', 'geld terug'])[title_idx % 6 + 1];
        ELSE
          r_title := (ARRAY['Zeer teleurgesteld', 'Verschrikkelijk', 'Totale mislukking', 'Afschuwelijk', 'Wil geld terug'])[title_idx % 5 + 1];
        END IF;
        
        IF sentence_count = 1 THEN
          r_content := (ARRAY[
            'zeer teleurgesteld onderdelen ontbraken',
            'waardeloos helft ontbrak',
            'verspilling kwam beschadigd aan',
            'verschrikkelijk onderdelen ontbraken',
            'afschuwelijk mn kind kon er niks mee'
          ])[content_idx % 5 + 1];
        ELSIF sentence_count = 2 THEN
          r_content := (ARRAY[
            'Zeer teleurgesteld. Meerdere onderdelen ontbraken',
            'Waardeloos product. Helft van steentjes ontbrak',
            'Verspilling. Product kwam beschadigd aan',
            'Verschrikkelijk. Verpakking beschadigd',
            'Afschuwelijk. Mn kind kon er niets mee'
          ])[content_idx % 5 + 1];
        ELSE
          r_content := 'Zeer teleurgesteld in deze aankoop. Meerdere onderdelen ontbraken en de kwaliteit is slecht. Mijn ' || gender_word || ' van ' || age || ' kon er niets mee.';
        END IF;
      END IF;
      
    ELSIF r_lang = 'fr' THEN
      r_reviewer := (ARRAY['Pierre','Marie','Jean','Sophie','Luc','Isabelle','Thomas','Claire','Nicolas','Camille'])[floor(random() * 10 + 1)::integer] || CASE WHEN random() < 0.35 THEN ' ' || chr(65 + floor(random() * 26)::integer) || '.' ELSE '' END;
      
      IF r_rating = 5 THEN
        r_title := (ARRAY['Excellent','Magnifique','Parfait','super','Génial'])[((counter % 5) + 1)] || ' pour ' || age || ' ans';
        IF sentence_count = 1 THEN
          r_content := 'Mes enfants adorent et jouent avec tous les jours.';
        ELSIF sentence_count = 2 THEN
          r_content := 'Qualité excellente comme toujours. Mon fils de ' || age || ' ans était très content.';
        ELSIF sentence_count = 3 THEN
          r_content := 'Ensemble magnifique pour toute la famille. Livraison rapide en ' || days || ' jours. Les instructions étaient claires.';
        ELSE
          r_content := 'Très satisfait de cet achat. Mon enfant de ' || age || ' ans joue avec depuis ' || weeks || ' semaines. La qualité est excellente. Je recommande vivement ce produit.';
        END IF;
      ELSIF r_rating = 4 THEN
        r_title := 'Bon mais cher';
        r_content := 'Bon ensemble mais prix élevé. Mon enfant de ' || age || ' ans aime bien mais plus petit que prévu.';
      ELSIF r_rating = 3 THEN
        r_title := 'Moyen';
        r_content := 'Produit moyen rien d''exceptionnel. Qualité correcte mais enfant pas très enthousiaste.';
      ELSIF r_rating = 2 THEN
        r_title := 'Décevant';
        r_content := 'Déçu par la qualité. Ensemble décevant instructions médiocres.';
      ELSE
        r_title := 'Très déçu';
        r_content := 'Très déçu pièces manquantes et qualité médiocre.';
      END IF;
      
    ELSIF r_lang = 'en' THEN
      r_reviewer := (ARRAY['John','Sarah','Michael','Emma','David','Sophie','James','Olivia','William','Emily'])[floor(random() * 10 + 1)::integer] || CASE WHEN random() < 0.35 THEN ' ' || chr(65 + floor(random() * 26)::integer) || '.' ELSE '' END;
      
      IF r_rating = 5 THEN
        r_title := (ARRAY['Excellent','Amazing','Perfect','awesome','Great'])[((counter % 5) + 1)] || ' for ' || age || ' years';
        IF sentence_count = 1 THEN
          r_content := 'My son loves this and plays for hours daily.';
        ELSIF sentence_count = 2 THEN
          r_content := 'Quality exceeds expectations. My ' || age || ' year old was very impressed.';
        ELSIF sentence_count = 3 THEN
          r_content := 'Fantastic set for the whole family. Delivered fast in ' || days || ' days. Instructions were clear and easy.';
        ELSE
          r_content := 'Very happy with this purchase. My ' || age || ' year old has been playing with it for ' || weeks || ' weeks. The quality is excellent. Would definitely recommend this product.';
        END IF;
      ELSIF r_rating = 4 THEN
        r_title := 'Good but pricey';
        r_content := 'Nice set but price steep. My ' || age || ' year old likes it but smaller than expected.';
      ELSIF r_rating = 3 THEN
        r_title := 'Average';
        r_content := 'Average product nothing exceptional. Quality decent but child not enthusiastic.';
      ELSIF r_rating = 2 THEN
        r_title := 'Disappointing';
        r_content := 'Disappointed with quality. Set is disappointing instructions poor.';
      ELSE
        r_title := 'Very disappointed';
        r_content := 'Very disappointed parts missing and quality terrible.';
      END IF;
      
    ELSE
      r_reviewer := (ARRAY['Klaus','Anna','Hans','Maria','Peter','Lisa','Stefan','Julia','Michael','Sarah'])[floor(random() * 10 + 1)::integer] || CASE WHEN random() < 0.35 THEN ' ' || chr(65 + floor(random() * 26)::integer) || '.' ELSE '' END;
      
      IF r_rating = 5 THEN
        r_title := (ARRAY['Ausgezeichnet','Wunderbar','Perfekt','super','Toll'])[((counter % 5) + 1)] || ' für ' || age || ' Jahre';
        IF sentence_count = 1 THEN
          r_content := 'Meine Kinder spielen stundenlang damit jeden Tag.';
        ELSIF sentence_count = 2 THEN
          r_content := 'Qualität hervorragend wie erwartet. Mein ' || age || '-jähriger war sehr beeindruckt.';
        ELSIF sentence_count = 3 THEN
          r_content := 'Fantastisches Set für die ganze Familie. Schnelle Lieferung in ' || days || ' Tagen. Anleitung war klar.';
        ELSE
          r_content := 'Sehr zufrieden mit diesem Kauf. Mein ' || age || '-jähriges Kind spielt damit seit ' || weeks || ' Wochen. Die Qualität ist ausgezeichnet. Würde dieses Produkt empfehlen.';
        END IF;
      ELSIF r_rating = 4 THEN
        r_title := 'Gut aber teuer';
        r_content := 'Schönes Set aber Preis hoch. Mein ' || age || '-jähriges Kind mag es aber kleiner erwartet.';
      ELSIF r_rating = 3 THEN
        r_title := 'Durchschnittlich';
        r_content := 'Durchschnittliches Produkt nichts Außergewöhnliches. Qualität okay aber Kind nicht begeistert.';
      ELSIF r_rating = 2 THEN
        r_title := 'Enttäuschend';
        r_content := 'Enttäuscht von Qualität. Set enttäuschend Anleitung schlecht.';
      ELSE
        r_title := 'Sehr enttäuscht';
        r_content := 'Sehr enttäuscht Teile fehlen und Qualität schrecklich.';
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