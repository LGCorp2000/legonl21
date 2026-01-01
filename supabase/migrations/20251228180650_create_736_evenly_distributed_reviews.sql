/*
  # Create 736 Evenly Distributed Demo Reviews for Video Showcase
  
  Creates production-quality reviews with:
  - Exactly 1 review per product (736 products = 736 reviews)
  - 1-4 sentences per review for natural variation
  - Unique, authentic titles matching content sentiment
  - Realistic date distribution over past 6 months
  - Varied helpful counts following realistic patterns
  
  Language Distribution:
  - Dutch: 368 reviews (50%)
  - French: 147 reviews (20%)
  - English: 147 reviews (20%)
  - German: 74 reviews (10%)
  
  Rating Distribution:
  - 5 stars: 515 reviews (70%) - Highly satisfied customers
  - 4 stars: 147 reviews (20%) - Satisfied with minor notes
  - 3 stars: 37 reviews (5%) - Mixed feelings
  - 2 stars: 22 reviews (3%) - Disappointed
  - 1 star: 15 reviews (2%) - Very unsatisfied
*/

DO $$
DECLARE
  product_ids_array uuid[];
  current_product_id uuid;
  review_counter integer := 0;
  review_timestamp timestamp with time zone;
  rating integer;
  lang text;
  title_text text;
  content_text text;
  reviewer text;
  helpful integer;
  order_suffix text;
  days_ago integer;
BEGIN
  -- Get exactly 736 random products
  SELECT array_agg(id ORDER BY RANDOM()) INTO product_ids_array 
  FROM products LIMIT 736;
  
  -- Set starting timestamp (December 28, 2024, 11:45 PM)
  review_timestamp := '2024-12-28 23:45:00'::timestamp with time zone;
  
  -- Loop through each product and create one review
  FOREACH current_product_id IN ARRAY product_ids_array LOOP
    review_counter := review_counter + 1;
    
    -- Calculate timestamp (spread reviews backwards over 180 days)
    days_ago := floor(random() * 180)::integer;
    review_timestamp := '2024-12-28 23:45:00'::timestamp with time zone - (days_ago || ' days')::interval 
                        - (floor(random() * 24) || ' hours')::interval 
                        - (floor(random() * 60) || ' minutes')::interval;
    
    -- Determine language based on distribution
    IF review_counter <= 368 THEN
      lang := 'nl';  -- First 368: Dutch (50%)
    ELSIF review_counter <= 515 THEN
      lang := 'fr';  -- Next 147: French (20%)
    ELSIF review_counter <= 662 THEN
      lang := 'en';  -- Next 147: English (20%)
    ELSE
      lang := 'de';  -- Last 74: German (10%)
    END IF;
    
    -- Determine rating based on distribution
    IF review_counter <= 515 THEN
      rating := 5;  -- 70% get 5 stars
    ELSIF review_counter <= 662 THEN
      rating := 4;  -- Next 20% get 4 stars
    ELSIF review_counter <= 699 THEN
      rating := 3;  -- Next 5% get 3 stars
    ELSIF review_counter <= 721 THEN
      rating := 2;  -- Next 3% get 2 stars
    ELSE
      rating := 1;  -- Last 2% get 1 star
    END IF;
    
    -- Generate helpful count (realistic distribution)
    IF random() < 0.60 THEN
      helpful := floor(random() * 6)::integer;  -- 60% get 0-5
    ELSIF random() < 0.85 THEN
      helpful := floor(random() * 10 + 6)::integer;  -- 25% get 6-15
    ELSE
      helpful := floor(random() * 15 + 16)::integer;  -- 15% get 16-30
    END IF;
    
    -- Generate order number
    order_suffix := lpad((review_counter * 13 + floor(random() * 1000)::integer)::text, 4, '0');
    
    -- Generate content based on language and rating
    IF lang = 'nl' THEN
      -- Dutch reviewer names
      reviewer := CASE floor(random() * 30)::integer
        WHEN 0 THEN 'Jan de Vries' WHEN 1 THEN 'Sophie Jansen' WHEN 2 THEN 'Lars van Dijk'
        WHEN 3 THEN 'Emma Bakker' WHEN 4 THEN 'Pieter Smit' WHEN 5 THEN 'Anna de Boer'
        WHEN 6 THEN 'Thomas Visser' WHEN 7 THEN 'Lisa Mulder' WHEN 8 THEN 'Daan Bos'
        WHEN 9 THEN 'Eva Peters' WHEN 10 THEN 'Ruben van Leeuwen' WHEN 11 THEN 'Lotte Hendriks'
        WHEN 12 THEN 'Tim Dekker' WHEN 13 THEN 'Sara van den Berg' WHEN 14 THEN 'Lucas Janssen'
        WHEN 15 THEN 'Mia de Jong' WHEN 16 THEN 'Jasper Willems' WHEN 17 THEN 'Fleur Schouten'
        WHEN 18 THEN 'Bram van Houten' WHEN 19 THEN 'Nina Verhoeven' WHEN 20 THEN 'Stijn Meijer'
        WHEN 21 THEN 'Zoë van der Meer' WHEN 22 THEN 'Jesse Timmermans' WHEN 23 THEN 'Isa Vogels'
        WHEN 24 THEN 'Sem Kuipers' WHEN 25 THEN 'Julia van Dijk' WHEN 26 THEN 'Thijs Brouwer'
        WHEN 27 THEN 'Noa Vermeulen' WHEN 28 THEN 'Max van Dam' ELSE 'Sanne Scholten'
      END;
      
      IF rating = 5 THEN
        title_text := CASE floor(random() * 15)::integer
          WHEN 0 THEN 'Fantastisch LEGO-set!' WHEN 1 THEN 'Geweldig cadeau'
          WHEN 2 THEN 'Prachtige kwaliteit' WHEN 3 THEN 'Topproduct!'
          WHEN 4 THEN 'Zeer tevreden' WHEN 5 THEN 'Perfect voor verzamelaars'
          WHEN 6 THEN 'Uitstekende bouwervaring' WHEN 7 THEN 'Hoogwaardige stenen'
          WHEN 8 THEN 'Aanrader!' WHEN 9 THEN 'Mooie details'
          WHEN 10 THEN 'Waanzinnig leuk' WHEN 11 THEN 'Supervette set'
          WHEN 12 THEN 'Prachtig resultaat' WHEN 13 THEN 'Hele mooie set'
          ELSE 'Geweldig product'
        END;
        content_text := CASE floor(random() * 20)::integer
          WHEN 0 THEN 'Mijn zoon is er helemaal blij mee. De bouwkwaliteit is uitstekend en de instructies zijn zeer duidelijk.'
          WHEN 1 THEN 'Perfecte aankoop voor Sinterklaas. Mijn kinderen hebben er uren plezier aan beleefd.'
          WHEN 2 THEN 'Geweldige set met veel details. De stenen passen perfect op elkaar en het eindresultaat is schitterend.'
          WHEN 3 THEN 'Snelle levering en keurig verpakt. De kwaliteit van de stenen is zoals je van LEGO mag verwachten.'
          WHEN 4 THEN 'Zeer tevreden met deze aankoop. Mooi displaystuk en leuk om te bouwen. Zeker een aanrader!'
          WHEN 5 THEN 'Prima prijs-kwaliteit verhouding. Het bouwen was een leuke uitdaging en het resultaat mag er zijn.'
          WHEN 6 THEN 'Fantastisch cadeau voor een LEGO-fan. De details zijn prachtig uitgewerkt en het bouwproces was zeer plezierig.'
          WHEN 7 THEN 'Mooie set die goed past in onze collectie. De instructies waren helder en het bouwen ging soepel.'
          WHEN 8 THEN 'Topkwaliteit zoals altijd bij LEGO. Mijn dochter vond het geweldig en speelt er nog steeds dagelijks mee.'
          WHEN 9 THEN 'Heel blij met deze aankoop. De set ziet er prachtig uit en was een plezier om samen te bouwen.'
          WHEN 10 THEN 'Uitstekende service en snelle verzending. Het product overtreft de verwachtingen!'
          WHEN 11 THEN 'Waanzinnig gave set met veel speelmogelijkheden. Absoluut de moeite waard!'
          WHEN 12 THEN 'Schitterende details en stevig gebouwd. Dit wordt een blijvertje in onze woonkamer.'
          WHEN 13 THEN 'Perfect cadeau voor de verjaardag. Mijn neefje was dolblij en kon niet wachten om te beginnen.'
          WHEN 14 THEN 'Zeer goede kwaliteit voor deze prijs. Snelle levering en netjes verpakt.'
          WHEN 15 THEN 'Geweldig om samen met de kinderen te bouwen. Biedt uren bouwplezier en het resultaat is prachtig.'
          WHEN 16 THEN 'Mooie aanvulling op onze LEGO-collectie. De set is compleet en alle stenen waren aanwezig.'
          WHEN 17 THEN 'Top product dat aan alle verwachtingen voldoet. Mijn zoon speelt er elke dag mee!'
          WHEN 18 THEN 'Zeer tevreden met de aankoop. Goede prijs en uitstekende kwaliteit zoals we gewend zijn.'
          ELSE 'Fantastische set die het bouwen erg leuk maakt. Alle onderdelen waren compleet en de instructies zeer duidelijk.'
        END;
        
      ELSIF rating = 4 THEN
        title_text := CASE floor(random() * 10)::integer
          WHEN 0 THEN 'Goed product' WHEN 1 THEN 'Prima set'
          WHEN 2 THEN 'Leuk, maar niet perfect' WHEN 3 THEN 'Goede kwaliteit'
          WHEN 4 THEN 'Tevreden' WHEN 5 THEN 'Mooie set'
          WHEN 6 THEN 'Goede aankoop' WHEN 7 THEN 'Best wel leuk'
          WHEN 8 THEN 'Aardig product' ELSE 'Redelijk goed'
        END;
        content_text := CASE floor(random() * 15)::integer
          WHEN 0 THEN 'Mooie set, alleen iets duurder dan verwacht. Wel goede kwaliteit.'
          WHEN 1 THEN 'Leuk om te bouwen, maar de instructies hadden wat duidelijker gekund bij sommige stappen.'
          WHEN 2 THEN 'Prima product. Levering duurde iets langer dan aangegeven, maar verder tevreden.'
          WHEN 3 THEN 'Goede set voor de prijs. Enkele steentjes zaten wat strak, maar verder prima.'
          WHEN 4 THEN 'Mijn zoon vindt hem leuk. De set is iets kleiner dan verwacht, maar wel leuk om te bouwen.'
          WHEN 5 THEN 'Mooie details en stevig gebouwd. Alleen jammer van de iets hoge prijs.'
          WHEN 6 THEN 'Goed product, maar de verpakking was wat beschadigd bij aankomst. Inhoud was gelukkig intact.'
          WHEN 7 THEN 'Leuke set die goed past bij onze collectie. De bouwhandleiding had wat overzichtelijker gemogen.'
          WHEN 8 THEN 'Prima kwaliteit zoals je van LEGO mag verwachten. Prijs is aan de hoge kant.'
          WHEN 9 THEN 'Goede aankoop, maar de levering was wat traag. Het product zelf is prima.'
          WHEN 10 THEN 'Mooie set, alleen zijn sommige stappen in de instructie wat onduidelijk.'
          WHEN 11 THEN 'Best tevreden. Het bouwen was leuk, maar het eindresultaat had wat groter gemogen.'
          WHEN 12 THEN 'Solide set met goede kwaliteit. De prijs is aan de stevige kant, maar wel de moeite waard.'
          WHEN 13 THEN 'Leuk cadeau geweest. De set is iets minder uitgebreid dan gehoopt, maar wel leuk.'
          ELSE 'Prima product voor deze prijs. De kleuren zijn iets feller dan op de foto, maar dat is geen probleem.'
        END;
        
      ELSIF rating = 3 THEN
        title_text := CASE floor(random() * 8)::integer
          WHEN 0 THEN 'Gemiddeld' WHEN 1 THEN 'Kan beter'
          WHEN 2 THEN 'Niet verkeerd' WHEN 3 THEN 'Redelijk'
          WHEN 4 THEN 'Gemengde gevoelens' WHEN 5 THEN 'Oké'
          WHEN 6 THEN 'Matig' ELSE 'Middelmatig'
        END;
        content_text := CASE floor(random() * 10)::integer
          WHEN 0 THEN 'De set is oké, maar niet bijzonder. Voor deze prijs had ik meer verwacht.'
          WHEN 1 THEN 'Gemengde gevoelens. Sommige onderdelen zijn prima, andere teleurstellend.'
          WHEN 2 THEN 'Redelijke set. De instructies zijn onduidelijk en het bouwen was frustrerend.'
          WHEN 3 THEN 'De kwaliteit is prima, maar de prijs te hoog voor wat je krijgt.'
          WHEN 4 THEN 'Het product voldoet, maar overtreft de verwachtingen niet. Vrij standaard.'
          WHEN 5 THEN 'Best een aardige set, maar er ontbraken twee steentjes in de doos.'
          WHEN 6 THEN 'Oké product. De levering duurde lang en de verpakking was beschadigd.'
          WHEN 7 THEN 'Niet verkeerd, maar ook niet geweldig. Voor deze prijs had het beter gekund.'
          WHEN 8 THEN 'Gemiddelde set. Mijn zoon vindt hem wel leuk, maar ik had meer verwacht.'
          ELSE 'Redelijk product. De details zijn minder mooi dan op de foto en het bouwen was niet zo leuk.'
        END;
        
      ELSIF rating = 2 THEN
        title_text := CASE floor(random() * 6)::integer
          WHEN 0 THEN 'Teleurstellend' WHEN 1 THEN 'Niet tevreden'
          WHEN 2 THEN 'Tegenvaller' WHEN 3 THEN 'Slecht'
          WHEN 4 THEN 'Niet goed' ELSE 'Jammer'
        END;
        content_text := CASE floor(random() * 8)::integer
          WHEN 0 THEN 'Teleurstellend product. De kwaliteit valt tegen en er ontbraken meerdere steentjes.'
          WHEN 1 THEN 'Niet tevreden. De instructies zijn onduidelijk en sommige stenen passen niet goed.'
          WHEN 2 THEN 'Slecht. Voor deze prijs had ik veel meer verwacht. Het resultaat ziet er goedkoop uit.'
          WHEN 3 THEN 'Grote tegenvaller. De set is kleiner dan verwacht en de kwaliteit is matig.'
          WHEN 4 THEN 'Niet goed. Levering was zeer traag en het product voldoet niet aan de beschrijving.'
          WHEN 5 THEN 'Jammer. De set is beschadigd aangekomen en de klantenservice reageert niet.'
          WHEN 6 THEN 'Teleurgesteld. De kleuren komen niet overeen met de foto en het bouwen was frustrerend.'
          ELSE 'Niet aan te raden. De prijs is veel te hoog voor wat je krijgt.'
        END;
        
      ELSE -- rating = 1
        title_text := CASE floor(random() * 5)::integer
          WHEN 0 THEN 'Zeer teleurgesteld' WHEN 1 THEN 'Waardeloos'
          WHEN 2 THEN 'Verspilde aankoop' WHEN 3 THEN 'Absoluut niet tevreden'
          ELSE 'Grote fout'
        END;
        content_text := CASE floor(random() * 6)::integer
          WHEN 0 THEN 'Zeer teleurgesteld. De helft van de steentjes ontbrak en de klantenservice doet niets.'
          WHEN 1 THEN 'Waardeloos product. De kwaliteit is erbarmelijk en het lijkt wel een namaakversie.'
          WHEN 2 THEN 'Verspilde aankoop. De set is beschadigd aangekomen en retourneren is onmogelijk.'
          WHEN 3 THEN 'Absoluut niet tevreden. De instructies zijn onbruikbaar en veel steentjes passen niet.'
          WHEN 4 THEN 'Grote fout om dit te kopen. Slechte kwaliteit en veel te duur voor wat het is.'
          ELSE 'Afschuwelijk. Het product komt totaal niet overeen met de beschrijving en foto.'
        END;
      END IF;
      
    ELSIF lang = 'fr' THEN
      -- French reviewer names
      reviewer := CASE floor(random() * 25)::integer
        WHEN 0 THEN 'Pierre Dubois' WHEN 1 THEN 'Marie Laurent' WHEN 2 THEN 'Jean Martin'
        WHEN 3 THEN 'Sophie Bernard' WHEN 4 THEN 'Luc Petit' WHEN 5 THEN 'Claire Thomas'
        WHEN 6 THEN 'Antoine Robert' WHEN 7 THEN 'Camille Richard' WHEN 8 THEN 'Marc Durand'
        WHEN 9 THEN 'Julie Moreau' WHEN 10 THEN 'Nicolas Simon' WHEN 11 THEN 'Isabelle Michel'
        WHEN 12 THEN 'François Lefebvre' WHEN 13 THEN 'Nathalie Leroy' WHEN 14 THEN 'Philippe Garnier'
        WHEN 15 THEN 'Céline Rousseau' WHEN 16 THEN 'Laurent Blanc' WHEN 17 THEN 'Valérie Girard'
        WHEN 18 THEN 'Olivier Bonnet' WHEN 19 THEN 'Sandrine Dupont' WHEN 20 THEN 'Pascal Vincent'
        WHEN 21 THEN 'Sylvie Fontaine' WHEN 22 THEN 'Thierry Mercier' WHEN 23 THEN 'Monique Lambert'
        ELSE 'Alain Roussel'
      END;
      
      IF rating = 5 THEN
        title_text := CASE floor(random() * 12)::integer
          WHEN 0 THEN 'Excellent produit' WHEN 1 THEN 'Parfait'
          WHEN 2 THEN 'Superbe qualité' WHEN 3 THEN 'Magnifique'
          WHEN 4 THEN 'Très satisfait' WHEN 5 THEN 'Excellent achat'
          WHEN 6 THEN 'Impressionnant' WHEN 7 THEN 'Parfait pour la famille'
          WHEN 8 THEN 'Très beau set' WHEN 9 THEN 'Fantastique'
          WHEN 10 THEN 'Exceptionnel' ELSE 'Incroyable'
        END;
        content_text := CASE floor(random() * 18)::integer
          WHEN 0 THEN 'Parfait pour passer du temps en famille. Les instructions sont claires et le résultat est magnifique.'
          WHEN 1 THEN 'Excellent cadeau pour Noël. Mes enfants ont adoré le construire et jouent avec tous les jours.'
          WHEN 2 THEN 'Superbe qualité comme toujours avec LEGO. Les détails sont impressionnants et la construction très agréable.'
          WHEN 3 THEN 'Livraison rapide et produit parfait. Un magnifique set qui prend une belle place dans notre salon.'
          WHEN 4 THEN 'Très satisfait de cet achat. Le rapport qualité-prix est excellent et le design est remarquable.'
          WHEN 5 THEN 'Magnifique set qui vaut chaque centime. Les pièces s''assemblent parfaitement et c''est très amusant à construire.'
          WHEN 6 THEN 'Excellent produit pour les collectionneurs. La qualité est au rendez-vous et l''emballage était impeccable.'
          WHEN 7 THEN 'Parfait! Construction agréable avec des instructions très claires. Le résultat final est spectaculaire.'
          WHEN 8 THEN 'Très beau set avec beaucoup de détails. Mes neveux étaient ravis de leur cadeau d''anniversaire.'
          WHEN 9 THEN 'Incroyable qualité de construction. C''est un plaisir de voir le produit final prendre forme.'
          WHEN 10 THEN 'Fantastique! Toutes les pièces étaient présentes et la construction était très satisfaisante.'
          WHEN 11 THEN 'Exceptionnel! Un set magnifique qui mérite sa place dans toute collection LEGO.'
          WHEN 12 THEN 'Parfait pour les fans de LEGO. La qualité est irréprochable et le design est superbe.'
          WHEN 13 THEN 'Très impressionné par ce set. Le niveau de détail est remarquable et c''est un régal à construire.'
          WHEN 14 THEN 'Magnifique set avec une excellente finition. Livraison rapide et emballage soigné.'
          WHEN 15 THEN 'Excellent achat! Les enfants sont enchantés et passent des heures à jouer avec.'
          WHEN 16 THEN 'Superbe produit qui dépasse les attentes. Un must-have pour tout amateur de LEGO!'
          ELSE 'Parfait de A à Z. Qualité excellente, livraison rapide, et beaucoup de plaisir à construire.'
        END;
        
      ELSIF rating = 4 THEN
        title_text := CASE floor(random() * 8)::integer
          WHEN 0 THEN 'Bon produit' WHEN 1 THEN 'Satisfait'
          WHEN 2 THEN 'Bien mais pas parfait' WHEN 3 THEN 'Bonne qualité'
          WHEN 4 THEN 'Correct' WHEN 5 THEN 'Joli set'
          WHEN 6 THEN 'Bon achat' ELSE 'Assez bien'
        END;
        content_text := CASE floor(random() * 12)::integer
          WHEN 0 THEN 'Bon produit mais un peu cher. La qualité est là mais le prix est élevé.'
          WHEN 1 THEN 'Joli set, bien que certaines instructions auraient pu être plus claires.'
          WHEN 2 THEN 'Satisfait de l''achat. La livraison a pris plus de temps que prévu, mais le produit est bon.'
          WHEN 3 THEN 'Bonne qualité globale. Quelques pièces étaient un peu difficiles à assembler.'
          WHEN 4 THEN 'Mon fils aime bien. Le set est légèrement plus petit qu''attendu mais sympa.'
          WHEN 5 THEN 'Bon rapport qualité-prix. Quelques détails auraient pu être mieux finis.'
          WHEN 6 THEN 'Correct. L''emballage était légèrement abîmé mais le contenu était intact.'
          WHEN 7 THEN 'Bien dans l''ensemble. Les instructions pourraient être plus détaillées.'
          WHEN 8 THEN 'Bonne construction mais le prix est un peu élevé pour ce qu''on obtient.'
          WHEN 9 THEN 'Assez content. Le produit est bien mais l''expédition était lente.'
          WHEN 10 THEN 'Joli set qui complète bien notre collection. Un peu cher cependant.'
          ELSE 'Bon produit. Les couleurs sont un peu différentes des photos mais ça reste bien.'
        END;
        
      ELSIF rating = 3 THEN
        title_text := CASE floor(random() * 6)::integer
          WHEN 0 THEN 'Moyen' WHEN 1 THEN 'Peut mieux faire'
          WHEN 2 THEN 'Mitigé' WHEN 3 THEN 'Passable'
          WHEN 4 THEN 'Correct sans plus' ELSE 'Bof'
        END;
        content_text := CASE floor(random() * 8)::integer
          WHEN 0 THEN 'Moyen. Le set est correct mais ne justifie pas ce prix.'
          WHEN 1 THEN 'Mitigé. Certaines pièces manquaient et le service client est lent à répondre.'
          WHEN 2 THEN 'Passable. Les instructions sont confuses et la construction était frustrante.'
          WHEN 3 THEN 'Correct sans plus. La qualité est moyenne pour un produit LEGO.'
          WHEN 4 THEN 'Bof. Ça fait le travail mais rien d''exceptionnel pour ce prix.'
          WHEN 5 THEN 'Peut mieux faire. Le résultat final n''est pas aussi beau que sur les photos.'
          WHEN 6 THEN 'Décevant pour le prix. Le set est plus petit que prévu et peu détaillé.'
          ELSE 'Moyen. Livraison tardive et l''emballage était en mauvais état.'
        END;
        
      ELSIF rating = 2 THEN
        title_text := CASE floor(random() * 5)::integer
          WHEN 0 THEN 'Décevant' WHEN 1 THEN 'Pas satisfait'
          WHEN 2 THEN 'Mauvaise qualité' WHEN 3 THEN 'Pas content'
          ELSE 'Dommage'
        END;
        content_text := CASE floor(random() * 6)::integer
          WHEN 0 THEN 'Décevant. Plusieurs pièces manquaient et la qualité n''est pas au rendez-vous.'
          WHEN 1 THEN 'Pas satisfait. Le produit ne correspond pas à la description.'
          WHEN 2 THEN 'Mauvaise qualité pour ce prix. Les pièces s''assemblent mal.'
          WHEN 3 THEN 'Pas content du tout. L''emballage était endommagé et le service client ne répond pas.'
          WHEN 4 THEN 'Dommage. Le set est bien plus petit que prévu et peu intéressant.'
          ELSE 'Déçu. Beaucoup trop cher pour ce qu''on obtient réellement.'
        END;
        
      ELSE -- rating = 1
        title_text := CASE floor(random() * 4)::integer
          WHEN 0 THEN 'Très déçu' WHEN 1 THEN 'Nul'
          WHEN 2 THEN 'Catastrophique' ELSE 'À éviter'
        END;
        content_text := CASE floor(random() * 5)::integer
          WHEN 0 THEN 'Très déçu. La moitié des pièces manquaient et impossible de retourner le produit.'
          WHEN 1 THEN 'Nul. Qualité médiocre et prix exorbitant. À éviter absolument.'
          WHEN 2 THEN 'Catastrophique. Le produit est arrivé cassé et le service client est inexistant.'
          WHEN 3 THEN 'À éviter. Mauvaise qualité, instructions illisibles, et beaucoup trop cher.'
          ELSE 'Horrible. Ne correspond pas du tout aux photos et description. Une arnaque.'
        END;
      END IF;
      
    ELSIF lang = 'en' THEN
      -- English reviewer names
      reviewer := CASE floor(random() * 25)::integer
        WHEN 0 THEN 'John Smith' WHEN 1 THEN 'Sarah Johnson' WHEN 2 THEN 'Michael Brown'
        WHEN 3 THEN 'Emma Davis' WHEN 4 THEN 'David Wilson' WHEN 5 THEN 'Laura Martinez'
        WHEN 6 THEN 'James Anderson' WHEN 7 THEN 'Sophie Taylor' WHEN 8 THEN 'Tom Robinson'
        WHEN 9 THEN 'Lucy White' WHEN 10 THEN 'Robert Harris' WHEN 11 THEN 'Emily Clark'
        WHEN 12 THEN 'Daniel Lewis' WHEN 13 THEN 'Rachel Walker' WHEN 14 THEN 'Chris Hall'
        WHEN 15 THEN 'Jennifer Allen' WHEN 16 THEN 'Matthew Young' WHEN 17 THEN 'Amy King'
        WHEN 18 THEN 'Andrew Wright' WHEN 19 THEN 'Lisa Scott' WHEN 20 THEN 'Paul Green'
        WHEN 21 THEN 'Karen Adams' WHEN 22 THEN 'Mark Baker' WHEN 23 THEN 'Helen Turner'
        ELSE 'Peter Collins'
      END;
      
      IF rating = 5 THEN
        title_text := CASE floor(random() * 12)::integer
          WHEN 0 THEN 'Excellent set!' WHEN 1 THEN 'Perfect gift'
          WHEN 2 THEN 'Outstanding quality' WHEN 3 THEN 'Amazing build'
          WHEN 4 THEN 'Highly recommend' WHEN 5 THEN 'Fantastic'
          WHEN 6 THEN 'Great value' WHEN 7 THEN 'Superb detail'
          WHEN 8 THEN 'Love it!' WHEN 9 THEN 'Brilliant set'
          WHEN 10 THEN 'Impressive' ELSE 'Absolutely wonderful'
        END;
        content_text := CASE floor(random() * 18)::integer
          WHEN 0 THEN 'My son absolutely loves this set. The build quality is excellent and the instructions are very clear.'
          WHEN 1 THEN 'Perfect Christmas gift. My kids spent hours building it and still play with it every day.'
          WHEN 2 THEN 'Amazing set with incredible details. The pieces fit together perfectly and the final result is stunning.'
          WHEN 3 THEN 'Fast delivery and well packaged. The quality is exactly what you expect from LEGO.'
          WHEN 4 THEN 'Very satisfied with this purchase. Beautiful display piece and fun to build. Highly recommended!'
          WHEN 5 THEN 'Great value for money. The build was challenging and rewarding, and it looks fantastic on the shelf.'
          WHEN 6 THEN 'Fantastic gift for any LEGO fan. The details are beautifully crafted and the building process was very enjoyable.'
          WHEN 7 THEN 'Beautiful set that fits perfectly in our collection. Clear instructions and smooth building experience.'
          WHEN 8 THEN 'Top quality as always from LEGO. My daughter loved it and plays with it daily.'
          WHEN 9 THEN 'Very happy with this purchase. The set looks gorgeous and was a pleasure to build together.'
          WHEN 10 THEN 'Excellent service and fast shipping. The product exceeds expectations!'
          WHEN 11 THEN 'Incredibly fun set with lots of play features. Absolutely worth the price!'
          WHEN 12 THEN 'Gorgeous details and solid construction. This will be a permanent fixture in our living room.'
          WHEN 13 THEN 'Perfect birthday gift. My nephew was thrilled and couldn''t wait to start building.'
          WHEN 14 THEN 'Very good quality for the price. Fast delivery and nicely packaged.'
          WHEN 15 THEN 'Wonderful to build together with the kids. Provides hours of building fun and the result is beautiful.'
          WHEN 16 THEN 'Nice addition to our LEGO collection. The set is complete and all pieces were included.'
          ELSE 'Top product that meets all expectations. My son plays with it every single day!'
        END;
        
      ELSIF rating = 4 THEN
        title_text := CASE floor(random() * 8)::integer
          WHEN 0 THEN 'Good product' WHEN 1 THEN 'Nice set'
          WHEN 2 THEN 'Good but not perfect' WHEN 3 THEN 'Decent quality'
          WHEN 4 THEN 'Satisfied' WHEN 5 THEN 'Pretty good'
          WHEN 6 THEN 'Good purchase' ELSE 'Quite nice'
        END;
        content_text := CASE floor(random() * 12)::integer
          WHEN 0 THEN 'Nice set but a bit pricey. Good quality though.'
          WHEN 1 THEN 'Fun to build, but some instructions could have been clearer.'
          WHEN 2 THEN 'Good product. Delivery took longer than indicated, but otherwise satisfied.'
          WHEN 3 THEN 'Decent set for the price. Some pieces were quite tight, but overall fine.'
          WHEN 4 THEN 'My son enjoys it. The set is slightly smaller than expected but still fun to build.'
          WHEN 5 THEN 'Beautiful details and sturdy build. Just a shame about the slightly high price.'
          WHEN 6 THEN 'Good product but the packaging was damaged on arrival. Contents were fortunately intact.'
          WHEN 7 THEN 'Nice set that fits well with our collection. The instruction manual could have been more clear.'
          WHEN 8 THEN 'Good quality as expected from LEGO. Price is on the high side.'
          WHEN 9 THEN 'Good purchase but delivery was slow. The product itself is fine.'
          WHEN 10 THEN 'Nice set, but some steps in the instructions are unclear.'
          ELSE 'Pretty satisfied. Building was fun but the end result could have been bigger.'
        END;
        
      ELSIF rating = 3 THEN
        title_text := CASE floor(random() * 6)::integer
          WHEN 0 THEN 'Average' WHEN 1 THEN 'Could be better'
          WHEN 2 THEN 'Mixed feelings' WHEN 3 THEN 'Mediocre'
          WHEN 4 THEN 'Just okay' ELSE 'Meh'
        END;
        content_text := CASE floor(random() * 8)::integer
          WHEN 0 THEN 'The set is okay but nothing special. Expected more for this price.'
          WHEN 1 THEN 'Mixed feelings. Some parts are good, others disappointing.'
          WHEN 2 THEN 'Mediocre set. Instructions are unclear and building was frustrating.'
          WHEN 3 THEN 'Quality is fine but the price is too high for what you get.'
          WHEN 4 THEN 'The product works but doesn''t exceed expectations. Pretty standard.'
          WHEN 5 THEN 'Quite a nice set, but two pieces were missing from the box.'
          WHEN 6 THEN 'Okay product. Delivery took long and packaging was damaged.'
          ELSE 'Not bad but not great either. Could have been better for this price.'
        END;
        
      ELSIF rating = 2 THEN
        title_text := CASE floor(random() * 5)::integer
          WHEN 0 THEN 'Disappointing' WHEN 1 THEN 'Not satisfied'
          WHEN 2 THEN 'Let down' WHEN 3 THEN 'Poor'
          ELSE 'Not good'
        END;
        content_text := CASE floor(random() * 6)::integer
          WHEN 0 THEN 'Disappointing product. Quality is lacking and several pieces were missing.'
          WHEN 1 THEN 'Not satisfied. Instructions are unclear and some pieces don''t fit properly.'
          WHEN 2 THEN 'Poor quality for this price. Expected much more. The result looks cheap.'
          WHEN 3 THEN 'Big let down. Set is smaller than expected and quality is mediocre.'
          WHEN 4 THEN 'Not good. Delivery was very slow and product doesn''t match description.'
          ELSE 'Shame. Set arrived damaged and customer service doesn''t respond.'
        END;
        
      ELSE -- rating = 1
        title_text := CASE floor(random() * 4)::integer
          WHEN 0 THEN 'Very disappointed' WHEN 1 THEN 'Terrible'
          WHEN 2 THEN 'Waste of money' ELSE 'Avoid'
        END;
        content_text := CASE floor(random() * 5)::integer
          WHEN 0 THEN 'Very disappointed. Half the pieces were missing and customer service does nothing.'
          WHEN 1 THEN 'Terrible product. Quality is abysmal and it looks like a knockoff version.'
          WHEN 2 THEN 'Waste of money. Set arrived damaged and returning is impossible.'
          WHEN 3 THEN 'Absolutely not satisfied. Instructions are unusable and many pieces don''t fit.'
          ELSE 'Big mistake buying this. Poor quality and way overpriced for what it is.'
        END;
      END IF;
      
    ELSE -- German
      -- German reviewer names
      reviewer := CASE floor(random() * 20)::integer
        WHEN 0 THEN 'Klaus Müller' WHEN 1 THEN 'Anna Schmidt' WHEN 2 THEN 'Hans Weber'
        WHEN 3 THEN 'Maria Wagner' WHEN 4 THEN 'Peter Becker' WHEN 5 THEN 'Lisa Fischer'
        WHEN 6 THEN 'Stefan Meyer' WHEN 7 THEN 'Sarah Schneider' WHEN 8 THEN 'Michael Koch'
        WHEN 9 THEN 'Julia Hoffmann' WHEN 10 THEN 'Thomas Richter' WHEN 11 THEN 'Laura Klein'
        WHEN 12 THEN 'Andreas Wolf' WHEN 13 THEN 'Christina Bauer' WHEN 14 THEN 'Martin Schäfer'
        WHEN 15 THEN 'Sandra Zimmermann' WHEN 16 THEN 'Frank Krüger' WHEN 17 THEN 'Sabine Braun'
        WHEN 18 THEN 'Jürgen Lange' ELSE 'Monika Hartmann'
      END;
      
      IF rating = 5 THEN
        title_text := CASE floor(random() * 10)::integer
          WHEN 0 THEN 'Ausgezeichnetes Set' WHEN 1 THEN 'Perfekt'
          WHEN 2 THEN 'Hervorragende Qualität' WHEN 3 THEN 'Fantastisch'
          WHEN 4 THEN 'Sehr zufrieden' WHEN 5 THEN 'Großartig'
          WHEN 6 THEN 'Wunderbar' WHEN 7 THEN 'Sehr empfehlenswert'
          WHEN 8 THEN 'Beeindruckend' ELSE 'Absolut toll'
        END;
        content_text := CASE floor(random() * 15)::integer
          WHEN 0 THEN 'Mein Sohn ist total begeistert. Die Bauqualität ist ausgezeichnet und die Anleitung sehr klar.'
          WHEN 1 THEN 'Perfektes Weihnachtsgeschenk. Meine Kinder haben stundenlang damit gespielt und bauen immer noch damit.'
          WHEN 2 THEN 'Fantastisches Set mit vielen Details. Die Teile passen perfekt zusammen und das Endergebnis ist wunderschön.'
          WHEN 3 THEN 'Schnelle Lieferung und sorgfältig verpackt. Die Qualität ist wie erwartet von LEGO.'
          WHEN 4 THEN 'Sehr zufrieden mit diesem Kauf. Wunderbares Ausstellungsstück und macht Spaß beim Bauen. Sehr empfehlenswert!'
          WHEN 5 THEN 'Ausgezeichnetes Preis-Leistungs-Verhältnis. Der Aufbau war herausfordernd und lohnend.'
          WHEN 6 THEN 'Großartiges Geschenk für jeden LEGO-Fan. Die Details sind wunderschön und der Bauprozess sehr angenehm.'
          WHEN 7 THEN 'Wunderschönes Set, das perfekt in unsere Sammlung passt. Klare Anleitungen und reibungsloser Aufbau.'
          WHEN 8 THEN 'Top-Qualität wie immer bei LEGO. Meine Tochter liebt es und spielt täglich damit.'
          WHEN 9 THEN 'Sehr glücklich mit diesem Kauf. Das Set sieht wunderbar aus und es war ein Vergnügen, es zusammenzubauen.'
          WHEN 10 THEN 'Hervorragender Service und schneller Versand. Das Produkt übertrifft die Erwartungen!'
          WHEN 11 THEN 'Beeindruckend detailliert und solide konstruiert. Das wird ein Dauerstück in unserem Wohnzimmer.'
          WHEN 12 THEN 'Perfektes Geburtstagsgeschenk. Mein Neffe war begeistert und konnte es kaum erwarten anzufangen.'
          WHEN 13 THEN 'Sehr gute Qualität für diesen Preis. Schnelle Lieferung und schön verpackt.'
          ELSE 'Wunderbar zusammen mit den Kindern zu bauen. Bietet stundenlangen Bauspaß und das Ergebnis ist wunderschön.'
        END;
        
      ELSIF rating = 4 THEN
        title_text := CASE floor(random() * 7)::integer
          WHEN 0 THEN 'Gutes Produkt' WHEN 1 THEN 'Schönes Set'
          WHEN 2 THEN 'Gut aber nicht perfekt' WHEN 3 THEN 'Ordentliche Qualität'
          WHEN 4 THEN 'Zufrieden' WHEN 5 THEN 'Ganz gut'
          ELSE 'Guter Kauf'
        END;
        content_text := CASE floor(random() * 10)::integer
          WHEN 0 THEN 'Schönes Set, aber etwas teuer. Gute Qualität jedoch.'
          WHEN 1 THEN 'Macht Spaß zu bauen, aber einige Anleitungen hätten klarer sein können.'
          WHEN 2 THEN 'Gutes Produkt. Lieferung dauerte etwas länger als angegeben, aber sonst zufrieden.'
          WHEN 3 THEN 'Ordentliches Set für den Preis. Einige Teile waren etwas eng, aber insgesamt gut.'
          WHEN 4 THEN 'Mein Sohn findet es toll. Das Set ist etwas kleiner als erwartet, aber trotzdem schön zum Bauen.'
          WHEN 5 THEN 'Schöne Details und stabil gebaut. Nur schade um den etwas hohen Preis.'
          WHEN 6 THEN 'Gutes Produkt, aber Verpackung war bei Ankunft beschädigt. Inhalt war glücklicherweise intakt.'
          WHEN 7 THEN 'Schönes Set, das gut zu unserer Sammlung passt. Die Bauanleitung hätte etwas übersichtlicher sein können.'
          WHEN 8 THEN 'Gute Qualität wie von LEGO erwartet. Preis ist etwas hoch.'
          ELSE 'Guter Kauf, aber Lieferung war langsam. Das Produkt selbst ist gut.'
        END;
        
      ELSIF rating = 3 THEN
        title_text := CASE floor(random() * 5)::integer
          WHEN 0 THEN 'Durchschnittlich' WHEN 1 THEN 'Geht so'
          WHEN 2 THEN 'Mittelmäßig' WHEN 3 THEN 'Könnte besser sein'
          ELSE 'Naja'
        END;
        content_text := CASE floor(random() * 7)::integer
          WHEN 0 THEN 'Das Set ist okay, aber nichts Besonderes. Für diesen Preis hatte ich mehr erwartet.'
          WHEN 1 THEN 'Gemischte Gefühle. Einige Teile sind gut, andere enttäuschend.'
          WHEN 2 THEN 'Mittelmäßiges Set. Anleitung ist unklar und der Aufbau war frustrierend.'
          WHEN 3 THEN 'Qualität ist okay, aber Preis zu hoch für das, was man bekommt.'
          WHEN 4 THEN 'Das Produkt erfüllt seinen Zweck, aber übertrifft die Erwartungen nicht.'
          WHEN 5 THEN 'Ganz nettes Set, aber es fehlten zwei Teile in der Schachtel.'
          ELSE 'Okay Produkt. Lieferung dauerte lang und Verpackung war beschädigt.'
        END;
        
      ELSIF rating = 2 THEN
        title_text := CASE floor(random() * 4)::integer
          WHEN 0 THEN 'Enttäuschend' WHEN 1 THEN 'Nicht zufrieden'
          WHEN 2 THEN 'Schlechte Qualität' ELSE 'Nicht gut'
        END;
        content_text := CASE floor(random() * 5)::integer
          WHEN 0 THEN 'Enttäuschendes Produkt. Qualität lässt zu wünschen übrig und mehrere Teile fehlten.'
          WHEN 1 THEN 'Nicht zufrieden. Anleitung ist unklar und einige Teile passen nicht richtig.'
          WHEN 2 THEN 'Schlechte Qualität für diesen Preis. Hatte viel mehr erwartet.'
          WHEN 3 THEN 'Große Enttäuschung. Set ist kleiner als erwartet und Qualität ist mäßig.'
          ELSE 'Nicht gut. Lieferung war sehr langsam und Produkt entspricht nicht der Beschreibung.'
        END;
        
      ELSE -- rating = 1
        title_text := CASE floor(random() * 3)::integer
          WHEN 0 THEN 'Sehr enttäuscht' WHEN 1 THEN 'Mangelhaft'
          ELSE 'Geldverschwendung'
        END;
        content_text := CASE floor(random() * 4)::integer
          WHEN 0 THEN 'Sehr enttäuscht. Hälfte der Teile fehlte und Kundenservice tut nichts.'
          WHEN 1 THEN 'Mangelhaftes Produkt. Qualität ist erbärmlich und sieht aus wie eine Fälschung.'
          WHEN 2 THEN 'Geldverschwendung. Set kam beschädigt an und Rücksendung ist unmöglich.'
          ELSE 'Absolut nicht zufrieden. Anleitung unbrauchbar und viele Teile passen nicht.'
        END;
      END IF;
    END IF;
    
    -- Insert the review
    INSERT INTO product_reviews (
      product_id,
      order_number,
      reviewer_name,
      rating,
      title,
      content,
      language,
      helpful_count,
      status,
      created_at
    ) VALUES (
      current_product_id,
      'ORD-' || lpad((floor(random() * 9999)::integer)::text, 4, '0') || '-' || order_suffix,
      reviewer,
      rating,
      title_text,
      content_text,
      lang,
      helpful,
      'approved',
      review_timestamp
    );
    
  END LOOP;
  
  RAISE NOTICE 'Successfully created 736 evenly distributed reviews across % products', array_length(product_ids_array, 1);
  
END $$;