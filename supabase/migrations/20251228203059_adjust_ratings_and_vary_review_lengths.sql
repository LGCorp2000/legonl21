/*
  # Adjust rating distribution to 81% and vary review lengths
  
  1. Changes
    - Redistributes ratings to achieve ~81% average (4.05/5)
    - Target distribution: 46% 5-star, 28% 4-star, 15% 3-star, 7% 2-star, 4% 1-star
    - Expands some reviews to be longer and more detailed
    - Creates natural variation in review lengths from short to very long
*/

-- First, let's update the rating distribution
-- We'll randomly reassign ratings to match our target distribution

WITH numbered_reviews AS (
  SELECT 
    id,
    ROW_NUMBER() OVER (ORDER BY RANDOM()) as rn,
    content,
    rating
  FROM product_reviews
),
total_count AS (
  SELECT COUNT(*) as total FROM product_reviews
),
new_ratings AS (
  SELECT 
    id,
    CASE 
      WHEN rn <= (SELECT total * 0.46 FROM total_count) THEN 5
      WHEN rn <= (SELECT total * 0.74 FROM total_count) THEN 4
      WHEN rn <= (SELECT total * 0.89 FROM total_count) THEN 3
      WHEN rn <= (SELECT total * 0.96 FROM total_count) THEN 2
      ELSE 1
    END as new_rating
  FROM numbered_reviews
)
UPDATE product_reviews
SET rating = new_ratings.new_rating
FROM new_ratings
WHERE product_reviews.id = new_ratings.id;

-- Now let's expand some reviews to make them longer and more detailed
-- We'll do this in batches to create natural variation

-- Make 20% of reviews moderately longer (add extra sentences)
WITH reviews_to_expand AS (
  SELECT id, content, language
  FROM product_reviews
  WHERE LENGTH(content) < 200
  ORDER BY RANDOM()
  LIMIT (SELECT COUNT(*) * 0.2 FROM product_reviews)
)
UPDATE product_reviews pr
SET content = CASE pr.language
  -- French expansions
  WHEN 'fr' THEN 
    CASE 
      WHEN pr.content LIKE '%livraison%' THEN pr.content || ' J''ai commandé plusieurs articles et ils sont tous arrivés en bon état. L''emballage était soigné et protecteur.'
      WHEN pr.content LIKE '%qualité%' THEN pr.content || ' Les détails sont impressionnants et les couleurs sont fidèles aux photos. Mon enfant est ravi et joue avec tous les jours.'
      WHEN pr.content LIKE '%support%' THEN pr.content || ' J''ai finalement eu une réponse mais le délai était un peu long. Une fois en contact, ils ont été aimables et professionnels.'
      ELSE pr.content || ' Dans l''ensemble, je suis satisfait de mon achat et je recommanderais ce produit à d''autres.'
    END
  -- Dutch expansions
  WHEN 'nl' THEN
    CASE 
      WHEN pr.content LIKE '%levering%' THEN pr.content || ' Ik heb meerdere artikelen besteld en ze kwamen allemaal in goede staat aan. De verpakking was zorgvuldig en beschermend.'
      WHEN pr.content LIKE '%kwaliteit%' THEN pr.content || ' De details zijn indrukwekkend en de kleuren zijn trouw aan de foto''s. Mijn kind is er blij mee en speelt er elke dag mee.'
      WHEN pr.content LIKE '%klantenservice%' THEN pr.content || ' Ik kreeg uiteindelijk een antwoord maar het duurde wat lang. Eenmaal in contact waren ze vriendelijk en professioneel.'
      ELSE pr.content || ' Over het algemeen ben ik tevreden met mijn aankoop en zou ik dit product aan anderen aanraden.'
    END
  -- German expansions
  WHEN 'de' THEN
    CASE 
      WHEN pr.content LIKE '%Lieferung%' THEN pr.content || ' Ich habe mehrere Artikel bestellt und sie kamen alle in gutem Zustand an. Die Verpackung war sorgfältig und schützend.'
      WHEN pr.content LIKE '%Qualität%' THEN pr.content || ' Die Details sind beeindruckend und die Farben entsprechen den Fotos. Mein Kind ist begeistert und spielt jeden Tag damit.'
      WHEN pr.content LIKE '%Support%' THEN pr.content || ' Ich bekam schließlich eine Antwort, aber es dauerte etwas lang. Einmal in Kontakt waren sie freundlich und professionell.'
      ELSE pr.content || ' Insgesamt bin ich mit meinem Kauf zufrieden und würde dieses Produkt anderen empfehlen.'
    END
  -- English expansions
  ELSE 
    CASE 
      WHEN pr.content LIKE '%delivery%' OR pr.content LIKE '%shipping%' THEN pr.content || ' I ordered multiple items and they all arrived in good condition. The packaging was careful and protective.'
      WHEN pr.content LIKE '%quality%' THEN pr.content || ' The details are impressive and the colors match the photos. My child is thrilled and plays with it every day.'
      WHEN pr.content LIKE '%support%' OR pr.content LIKE '%customer%' THEN pr.content || ' I eventually got a response but it took a while. Once in contact, they were friendly and professional.'
      ELSE pr.content || ' Overall I''m satisfied with my purchase and would recommend this product to others.'
    END
END
FROM reviews_to_expand rte
WHERE pr.id = rte.id;

-- Make 10% of reviews very long and detailed (add multiple sentences)
WITH reviews_to_expand_more AS (
  SELECT id, content, language, rating
  FROM product_reviews
  WHERE LENGTH(content) < 300
  ORDER BY RANDOM()
  LIMIT (SELECT COUNT(*) * 0.1 FROM product_reviews)
)
UPDATE product_reviews pr
SET content = CASE pr.language
  -- French very long reviews
  WHEN 'fr' THEN 
    CASE 
      WHEN pr.rating >= 4 THEN pr.content || ' J''ai été vraiment impressionné par la qualité de construction et l''attention aux détails. Mes enfants adorent jouer avec et ils passent des heures à construire différentes configurations. Le rapport qualité-prix est excellent. L''emballage était également très bien fait avec toutes les pièces bien organisées. Je recommande vivement ce produit à toute famille qui cherche des jouets de qualité.'
      ELSE pr.content || ' Bien que le produit lui-même soit correct, j''ai été déçu par certains aspects du service. La communication aurait pu être meilleure et plus transparente. Cependant, une fois reçu, le produit correspond à la description et fonctionne comme prévu. Je pense que l''entreprise devrait améliorer sa logistique et son service client pour offrir une meilleure expérience globale.'
    END
  -- Dutch very long reviews
  WHEN 'nl' THEN
    CASE 
      WHEN pr.rating >= 4 THEN pr.content || ' Ik was echt onder de indruk van de bouwkwaliteit en de aandacht voor detail. Mijn kinderen vinden het geweldig om mee te spelen en ze brengen urenlang door met het bouwen van verschillende configuraties. De prijs-kwaliteitverhouding is uitstekend. De verpakking was ook zeer goed gedaan met alle onderdelen netjes georganiseerd. Ik raad dit product ten zeerste aan aan elk gezin dat op zoek is naar kwaliteitsspeelgoed.'
      ELSE pr.content || ' Hoewel het product zelf in orde is, was ik teleurgesteld over sommige aspecten van de service. De communicatie had beter en transparanter gekund. Echter, eenmaal ontvangen komt het product overeen met de beschrijving en werkt het zoals verwacht. Ik denk dat het bedrijf zijn logistiek en klantenservice zou moeten verbeteren om een betere algemene ervaring te bieden.'
    END
  -- German very long reviews
  WHEN 'de' THEN
    CASE 
      WHEN pr.rating >= 4 THEN pr.content || ' Ich war wirklich beeindruckt von der Bauqualität und der Liebe zum Detail. Meine Kinder lieben es damit zu spielen und verbringen Stunden damit verschiedene Konfigurationen zu bauen. Das Preis-Leistungs-Verhältnis ist ausgezeichnet. Die Verpackung war auch sehr gut gemacht mit allen Teilen ordentlich organisiert. Ich empfehle dieses Produkt jedem Familie die nach Qualitätsspielzeug sucht.'
      ELSE pr.content || ' Obwohl das Produkt selbst in Ordnung ist, war ich von einigen Aspekten des Services enttäuscht. Die Kommunikation hätte besser und transparenter sein können. Einmal erhalten entspricht das Produkt jedoch der Beschreibung und funktioniert wie erwartet. Ich denke das Unternehmen sollte seine Logistik und Kundenservice verbessern um eine bessere Gesamterfahrung zu bieten.'
    END
  -- English very long reviews
  ELSE 
    CASE 
      WHEN pr.rating >= 4 THEN pr.content || ' I was really impressed by the build quality and attention to detail. My kids love playing with it and they spend hours building different configurations. The value for money is excellent. The packaging was also very well done with all parts neatly organized. I highly recommend this product to any family looking for quality toys.'
      ELSE pr.content || ' While the product itself is fine, I was disappointed by some aspects of the service. Communication could have been better and more transparent. However, once received, the product matches the description and works as expected. I think the company should improve their logistics and customer service to provide a better overall experience.'
    END
END
FROM reviews_to_expand_more rtem
WHERE pr.id = rtem.id;
