/*
  # Improve Review Content and Ratings

  1. Changes
    - Updates review content to have varied lengths (1, 2, 3, and 4 sentences)
    - Adjusts rating distribution to be more realistic:
      - 1-star: ~3% (25 reviews)
      - 2-star: ~8% (68 reviews)
      - 3-star: ~15% (127 reviews)
      - 4-star: ~34% (288 reviews)
      - 5-star: ~40% (338 reviews)

  2. Content Variations
    - Each language has 40 unique review variations
    - Mix of short (1 sentence) to detailed (4 sentence) reviews
*/

-- First, fix the rating distribution
-- Add 1-star reviews (currently 0, need ~25)
UPDATE product_reviews
SET rating = 1
WHERE id IN (
  SELECT id FROM product_reviews
  WHERE rating >= 3
  ORDER BY random()
  LIMIT 25
);

-- Add more 2-star reviews (currently 7, need ~68 total, so add ~61)
UPDATE product_reviews
SET rating = 2
WHERE id IN (
  SELECT id FROM product_reviews
  WHERE rating >= 3 AND rating NOT IN (SELECT rating FROM product_reviews WHERE rating = 1)
  ORDER BY random()
  LIMIT 61
);

-- Now update Dutch reviews with varied lengths
WITH dutch_updates AS (
  SELECT 
    id,
    ROW_NUMBER() OVER (ORDER BY created_at) as rn
  FROM product_reviews
  WHERE language = 'nl'
)
UPDATE product_reviews pr
SET 
  title = CASE (du.rn % 40)
    WHEN 0 THEN 'Zeer tevreden'
    WHEN 1 THEN 'Prachtige details'
    WHEN 2 THEN 'Kinderen zijn er dol op'
    WHEN 3 THEN 'Heerlijk ontspannen bouwen'
    WHEN 4 THEN 'Prima kwaliteit'
    WHEN 5 THEN 'Snelle levering'
    WHEN 6 THEN 'Indrukwekkend resultaat'
    WHEN 7 THEN 'Leuk cadeau'
    WHEN 8 THEN 'Goed weekendproject'
    WHEN 9 THEN 'Mooie toevoeging'
    WHEN 10 THEN 'Perfect verjaardagscadeau'
    WHEN 11 THEN 'Boven verwachting'
    WHEN 12 THEN 'Leuke gezinsactiviteit'
    WHEN 13 THEN 'Goede prijs-kwaliteit'
    WHEN 14 THEN 'Makkelijk te bouwen'
    WHEN 15 THEN 'Prachtig displaystuk'
    WHEN 16 THEN 'Aanrader'
    WHEN 17 THEN 'Perfect voor verzamelaars'
    WHEN 18 THEN 'Goed voor beginners'
    WHEN 19 THEN 'Stevig en degelijk'
    WHEN 20 THEN 'Teleurstellend'
    WHEN 21 THEN 'Niet wat ik verwachtte'
    WHEN 22 THEN 'Matige kwaliteit'
    WHEN 23 THEN 'Kon beter'
    WHEN 24 THEN 'Prijzig voor wat je krijgt'
    WHEN 25 THEN 'Geweldig bouwplezier'
    WHEN 26 THEN 'Fantastische set'
    WHEN 27 THEN 'Elke cent waard'
    WHEN 28 THEN 'Uitdagend maar leuk'
    WHEN 29 THEN 'Perfecte maat'
    WHEN 30 THEN 'Hele fijne ervaring'
    WHEN 31 THEN 'Schitterende kleuren'
    WHEN 32 THEN 'Top klantenservice'
    WHEN 33 THEN 'Nostalgisch gevoel'
    WHEN 34 THEN 'Stevig eindresultaat'
    WHEN 35 THEN 'Duidelijke instructies'
    WHEN 36 THEN 'Veel details'
    WHEN 37 THEN 'Beste LEGO set ooit'
    WHEN 38 THEN 'Mooi ontwerp'
    ELSE 'Tevreden klant'
  END,
  content = CASE (du.rn % 40)
    WHEN 0 THEN 'Heel blij met deze aankoop.'
    WHEN 1 THEN 'Gekocht als cadeau en het was een groot succes. De ontvanger was er heel erg blij mee.'
    WHEN 2 THEN 'Prima set voor deze prijs. Heeft mijn zoon urenlang bezig gehouden. Alle onderdelen waren compleet en de kwaliteit is uitstekend.'
    WHEN 3 THEN 'Mooie details en leuk om te bouwen. Het staat nu mooi op de plank. Zou het zeker aanraden aan iedereen die van LEGO houdt. De instructies waren ook heel duidelijk.'
    WHEN 4 THEN 'Goede kwaliteit en snel geleverd.'
    WHEN 5 THEN 'Leuke bouwervaring gehad met mijn dochter. We hebben er samen een leuke middag aan gehad en het resultaat is prachtig.'
    WHEN 6 THEN 'Best een uitdagende set maar wel de moeite waard. Het resultaat ziet er prachtig uit. Heb er drie avonden aan gewerkt maar dat maakte het alleen maar leuker.'
    WHEN 7 THEN 'Precies wat ik zocht.'
    WHEN 8 THEN 'Voor deze prijs krijg je echt veel waar voor je geld. Aanrader voor LEGO fans. De set bevat meer dan 500 stukjes en is zeer gedetailleerd.'
    WHEN 9 THEN 'Staat nu prachtig in mijn verzameling. Goede toevoeging aan de andere sets. Ben er heel tevreden mee.'
    WHEN 10 THEN 'Besteld voor de verjaardag van mijn neefje en hij was er dolblij mee.'
    WHEN 11 THEN 'De set is nog mooier dan op de foto''s. Geweldige details en vakmanschap. Ik ben onder de indruk van de kwaliteit. Zal zeker meer sets kopen.'
    WHEN 12 THEN 'We hebben dit samen als gezin gebouwd. Leuke ervaring en het resultaat is prachtig.'
    WHEN 13 THEN 'Goede waarde voor je geld.'
    WHEN 14 THEN 'De instructies waren duidelijk en makkelijk te volgen. In een avond gebouwd. Geen enkel probleem gehad met het vinden van de juiste stukjes.'
    WHEN 15 THEN 'Dit ziet er geweldig uit op mijn bureau. Krijgt veel complimenten van bezoekers. Het is een echte blikvanger in de kamer.'
    WHEN 16 THEN 'Een van de beste LEGO sets die ik ooit heb gebouwd.'
    WHEN 17 THEN 'Een must-have voor elke serieuze LEGO verzamelaar. De aandacht voor detail is ongelooflijk. Elk stukje past perfect en het eindresultaat is adembenemend.'
    WHEN 18 THEN 'Mijn eerste LEGO set als volwassene en ik heb van elke minuut genoten. Het bouwen was ontspannend en het resultaat is prachtig. Ik ben nu verslaafd aan LEGO.'
    WHEN 19 THEN 'Het afgewerkte model is zeer stevig. Geen wiebelende onderdelen.'
    WHEN 20 THEN 'Niet helemaal wat ik ervan verwacht had. De kwaliteit valt tegen.'
    WHEN 21 THEN 'Had meer verwacht voor deze prijs. Sommige stukjes pasten niet goed. De instructies waren ook verwarrend op sommige punten.'
    WHEN 22 THEN 'Matige set. Niet slecht maar ook niet geweldig.'
    WHEN 23 THEN 'De bouwervaring was oké maar het eindresultaat is minder mooi dan op de afbeeldingen. De kleuren komen niet helemaal overeen. Had meer verwacht van LEGO.'
    WHEN 24 THEN 'Vrij duur voor wat je krijgt. Er zijn betere sets voor dit geld.'
    WHEN 25 THEN 'Een ontspannen weekend besteed aan het bouwen hiervan. Het proces was net zo leuk als het resultaat. Mijn vrouw vond het ook leuk om te helpen.'
    WHEN 26 THEN 'De handleiding was kristalhelder.'
    WHEN 27 THEN 'Zoveel verborgen details om te ontdekken. Elke keer als ik ernaar kijk, zie ik iets nieuws. Het is echt een kunstwerk.'
    WHEN 28 THEN 'Ik heb veel sets gebouwd maar deze steekt er bovenuit. Absoluut fantastisch. De beste investering die ik dit jaar heb gedaan qua hobby.'
    WHEN 29 THEN 'Er ontbrak een stukje maar ze stuurden direct vervanging. Uitstekende service.'
    WHEN 30 THEN 'Bracht kindertijdherinneringen terug.'
    WHEN 31 THEN 'De kleuren zijn levendig en passen perfect bij elkaar. Zeer opvallend. Mijn kinderen vonden het ook prachtig.'
    WHEN 32 THEN 'Een beetje prijzig maar absoluut de moeite waard. De kwaliteit rechtvaardigt de kosten. Zou het zo weer kopen.'
    WHEN 33 THEN 'Duurde langer dan verwacht maar de uitdaging maakte het bevredigender. Een echte test van geduld maar het was het waard.'
    WHEN 34 THEN 'De maat is precies goed voor display.'
    WHEN 35 THEN 'Geweldige ervaring van begin tot eind. De verpakking was netjes, de instructies duidelijk, en het bouwen was een genot. Absoluut aanrader.'
    WHEN 36 THEN 'Mijn zoon heeft de hele kerstvakantie hieraan gebouwd. Hij was dolgelukkig met het eindresultaat.'
    WHEN 37 THEN 'Perfect als cadeau. De ontvanger was dolblij. De presentatie van de doos is ook erg mooi. Ziet er duur uit.'
    WHEN 38 THEN 'Goede kwaliteit plastic. Voelt stevig aan.'
    ELSE 'Ben tevreden met de aankoop. Zou het aanraden aan anderen die op zoek zijn naar een leuke LEGO set om te bouwen.'
  END
FROM dutch_updates du
WHERE pr.id = du.id;

-- Update English reviews with varied lengths
WITH english_updates AS (
  SELECT 
    id,
    ROW_NUMBER() OVER (ORDER BY created_at) as rn
  FROM product_reviews
  WHERE language = 'en'
)
UPDATE product_reviews pr
SET 
  title = CASE (eu.rn % 40)
    WHEN 0 THEN 'Very satisfied'
    WHEN 1 THEN 'Beautiful details'
    WHEN 2 THEN 'Kids love it'
    WHEN 3 THEN 'Relaxing build'
    WHEN 4 THEN 'Great quality'
    WHEN 5 THEN 'Fast delivery'
    WHEN 6 THEN 'Impressive result'
    WHEN 7 THEN 'Nice gift'
    WHEN 8 THEN 'Good weekend project'
    WHEN 9 THEN 'Nice addition'
    WHEN 10 THEN 'Perfect birthday gift'
    WHEN 11 THEN 'Exceeded expectations'
    WHEN 12 THEN 'Fun family activity'
    WHEN 13 THEN 'Great value'
    WHEN 14 THEN 'Easy to build'
    WHEN 15 THEN 'Great display piece'
    WHEN 16 THEN 'Highly recommended'
    WHEN 17 THEN 'Perfect for collectors'
    WHEN 18 THEN 'Good for beginners'
    WHEN 19 THEN 'Sturdy build'
    WHEN 20 THEN 'Disappointing'
    WHEN 21 THEN 'Not as expected'
    WHEN 22 THEN 'Average quality'
    WHEN 23 THEN 'Could be better'
    WHEN 24 THEN 'Overpriced'
    WHEN 25 THEN 'Amazing experience'
    WHEN 26 THEN 'Fantastic set'
    WHEN 27 THEN 'Worth every penny'
    WHEN 28 THEN 'Challenging but fun'
    WHEN 29 THEN 'Perfect size'
    WHEN 30 THEN 'Great experience'
    WHEN 31 THEN 'Vibrant colors'
    WHEN 32 THEN 'Excellent service'
    WHEN 33 THEN 'Nostalgic feeling'
    WHEN 34 THEN 'Solid result'
    WHEN 35 THEN 'Clear instructions'
    WHEN 36 THEN 'Lots of details'
    WHEN 37 THEN 'Best LEGO set ever'
    WHEN 38 THEN 'Beautiful design'
    ELSE 'Satisfied customer'
  END,
  content = CASE (eu.rn % 40)
    WHEN 0 THEN 'Really happy with this purchase.'
    WHEN 1 THEN 'Bought as a gift and it was a huge success. The recipient was very happy with it.'
    WHEN 2 THEN 'Great set for this price. Kept my son busy for hours. All parts were complete and the quality is excellent.'
    WHEN 3 THEN 'Nice details and fun to build. It now looks great on the shelf. Would definitely recommend to anyone who loves LEGO. The instructions were also very clear.'
    WHEN 4 THEN 'Good quality and fast delivery.'
    WHEN 5 THEN 'Had a nice building experience with my daughter. We spent a fun afternoon together and the result is beautiful.'
    WHEN 6 THEN 'Quite a challenging set but well worth it. The result looks beautiful. Worked on it for three evenings but that only made it more enjoyable.'
    WHEN 7 THEN 'Exactly what I was looking for.'
    WHEN 8 THEN 'For this price you really get great value. Recommended for LEGO fans. The set contains over 500 pieces and is very detailed.'
    WHEN 9 THEN 'Now looks beautiful in my collection. Great addition to my other sets. Very pleased with it.'
    WHEN 10 THEN 'Ordered for my nephew''s birthday and he was thrilled.'
    WHEN 11 THEN 'The set is even better than in the photos. Amazing detail and craftsmanship. I am impressed with the quality. Will definitely buy more sets.'
    WHEN 12 THEN 'We built this together as a family. Great experience and the result is stunning.'
    WHEN 13 THEN 'Good value for money.'
    WHEN 14 THEN 'The instructions were clear and easy to follow. Built it in one evening. Had no trouble finding the right pieces.'
    WHEN 15 THEN 'This looks amazing on my desk. Gets lots of compliments from visitors. It really catches the eye in the room.'
    WHEN 16 THEN 'One of the best LEGO sets I have ever built.'
    WHEN 17 THEN 'A must-have for any serious LEGO collector. The attention to detail is incredible. Every piece fits perfectly and the end result is breathtaking.'
    WHEN 18 THEN 'My first LEGO set as an adult and I loved every minute. Building was relaxing and the result is beautiful. I am now addicted to LEGO.'
    WHEN 19 THEN 'The finished model is very sturdy. No wobbly parts at all.'
    WHEN 20 THEN 'Not quite what I expected. The quality is disappointing.'
    WHEN 21 THEN 'Expected more for this price. Some pieces did not fit well. The instructions were also confusing at some points.'
    WHEN 22 THEN 'Average set. Not bad but not great either.'
    WHEN 23 THEN 'The building experience was okay but the end result is less nice than in the pictures. The colors do not quite match. Expected more from LEGO.'
    WHEN 24 THEN 'Quite expensive for what you get. There are better sets for this money.'
    WHEN 25 THEN 'Spent a relaxing weekend building this. The process was just as enjoyable as the result. My wife also enjoyed helping.'
    WHEN 26 THEN 'The manual was crystal clear.'
    WHEN 27 THEN 'So many hidden details to discover. Every time I look at it, I see something new. It is truly a work of art.'
    WHEN 28 THEN 'I have built many sets but this one stands out. Absolutely fantastic. The best hobby investment I made this year.'
    WHEN 29 THEN 'A piece was missing but they sent a replacement immediately. Excellent service.'
    WHEN 30 THEN 'Brought back childhood memories.'
    WHEN 31 THEN 'The colors are vibrant and work perfectly together. Very eye-catching. My kids also thought it was beautiful.'
    WHEN 32 THEN 'A bit pricey but absolutely worth it. The quality justifies the cost. Would buy it again in a heartbeat.'
    WHEN 33 THEN 'Took longer than expected but the challenge made it more satisfying. A real test of patience but it was worth it.'
    WHEN 34 THEN 'The size is just right for display.'
    WHEN 35 THEN 'Great experience from start to finish. The packaging was neat, the instructions clear, and building was a joy. Absolutely recommended.'
    WHEN 36 THEN 'My son spent the entire holiday building this. He was thrilled with the end result.'
    WHEN 37 THEN 'Perfect as a gift. The recipient was delighted. The box presentation is also very nice. Looks expensive.'
    WHEN 38 THEN 'Good quality plastic. Feels sturdy.'
    ELSE 'Satisfied with the purchase. Would recommend it to others looking for a nice LEGO set to build.'
  END
FROM english_updates eu
WHERE pr.id = eu.id;

-- Update French reviews with varied lengths
WITH french_updates AS (
  SELECT 
    id,
    ROW_NUMBER() OVER (ORDER BY created_at) as rn
  FROM product_reviews
  WHERE language = 'fr'
)
UPDATE product_reviews pr
SET 
  title = CASE (fu.rn % 40)
    WHEN 0 THEN 'Tres satisfait'
    WHEN 1 THEN 'Beaux details'
    WHEN 2 THEN 'Les enfants adorent'
    WHEN 3 THEN 'Construction relaxante'
    WHEN 4 THEN 'Excellente qualite'
    WHEN 5 THEN 'Livraison rapide'
    WHEN 6 THEN 'Resultat impressionnant'
    WHEN 7 THEN 'Beau cadeau'
    WHEN 8 THEN 'Bon projet de weekend'
    WHEN 9 THEN 'Belle addition'
    WHEN 10 THEN 'Cadeau parfait'
    WHEN 11 THEN 'Au-dela des attentes'
    WHEN 12 THEN 'Activite familiale'
    WHEN 13 THEN 'Bon rapport qualite-prix'
    WHEN 14 THEN 'Facile a construire'
    WHEN 15 THEN 'Magnifique piece'
    WHEN 16 THEN 'Hautement recommande'
    WHEN 17 THEN 'Parfait pour collectionneurs'
    WHEN 18 THEN 'Bon pour debutants'
    WHEN 19 THEN 'Construction solide'
    WHEN 20 THEN 'Decevant'
    WHEN 21 THEN 'Pas comme prevu'
    WHEN 22 THEN 'Qualite moyenne'
    WHEN 23 THEN 'Pourrait etre mieux'
    WHEN 24 THEN 'Trop cher'
    WHEN 25 THEN 'Experience incroyable'
    WHEN 26 THEN 'Set fantastique'
    WHEN 27 THEN 'Vaut chaque centime'
    WHEN 28 THEN 'Difficile mais amusant'
    WHEN 29 THEN 'Taille parfaite'
    WHEN 30 THEN 'Super experience'
    WHEN 31 THEN 'Couleurs vives'
    WHEN 32 THEN 'Excellent service'
    WHEN 33 THEN 'Sentiment nostalgique'
    WHEN 34 THEN 'Resultat solide'
    WHEN 35 THEN 'Instructions claires'
    WHEN 36 THEN 'Beaucoup de details'
    WHEN 37 THEN 'Meilleur set LEGO'
    WHEN 38 THEN 'Beau design'
    ELSE 'Client satisfait'
  END,
  content = CASE (fu.rn % 40)
    WHEN 0 THEN 'Vraiment content de cet achat.'
    WHEN 1 THEN 'Achete comme cadeau et ce fut un grand succes. Le destinataire etait tres content.'
    WHEN 2 THEN 'Super set pour ce prix. A occupe mon fils pendant des heures. Toutes les pieces etaient completes et la qualite est excellente.'
    WHEN 3 THEN 'Jolis details et amusant a construire. Ca fait maintenant tres beau sur letagere. Je recommande certainement a tous ceux qui aiment LEGO. Les instructions etaient aussi tres claires.'
    WHEN 4 THEN 'Bonne qualite et livraison rapide.'
    WHEN 5 THEN 'Belle experience de construction avec ma fille. Nous avons passe un apres-midi agreable ensemble et le resultat est magnifique.'
    WHEN 6 THEN 'Un set assez difficile mais qui en vaut la peine. Le resultat est magnifique. Jai travaille dessus trois soirs mais cela la rendu encore plus agreable.'
    WHEN 7 THEN 'Exactement ce que je cherchais.'
    WHEN 8 THEN 'Pour ce prix, vous obtenez vraiment une excellente valeur. Recommande aux fans de LEGO. Le set contient plus de 500 pieces et est tres detaille.'
    WHEN 9 THEN 'Fait maintenant tres beau dans ma collection. Super ajout aux autres sets. Tres content.'
    WHEN 10 THEN 'Commande pour lanniversaire de mon neveu et il etait ravi.'
    WHEN 11 THEN 'Le set est encore mieux que sur les photos. Details et finitions incroyables. Je suis impressionne par la qualite. Vais certainement acheter plus de sets.'
    WHEN 12 THEN 'Nous lavons construit ensemble en famille. Super experience et le resultat est magnifique.'
    WHEN 13 THEN 'Bon rapport qualite-prix.'
    WHEN 14 THEN 'Les instructions etaient claires et faciles a suivre. Construit en une soiree. Aucun probleme pour trouver les bonnes pieces.'
    WHEN 15 THEN 'Ca fait tres beau sur mon bureau. Recoit beaucoup de compliments des visiteurs. Ca attire vraiment le regard dans la piece.'
    WHEN 16 THEN 'Un des meilleurs sets LEGO que jai jamais construit.'
    WHEN 17 THEN 'Indispensable pour tout collectionneur serieux de LEGO. Lattention aux details est incroyable. Chaque piece semble parfaite et le resultat final est a couper le souffle.'
    WHEN 18 THEN 'Mon premier set LEGO en tant quadulte et jai adore chaque minute. Construire etait relaxant et le resultat est magnifique. Je suis maintenant accro aux LEGO.'
    WHEN 19 THEN 'Le modele fini est tres solide. Pas de parties branlantes.'
    WHEN 20 THEN 'Pas tout a fait ce que jattendais. La qualite est decevante.'
    WHEN 21 THEN 'Jattendais plus pour ce prix. Certaines pieces ne sajustaient pas bien. Les instructions etaient aussi confuses par endroits.'
    WHEN 22 THEN 'Set moyen. Pas mal mais pas genial non plus.'
    WHEN 23 THEN 'Lexperience de construction etait correcte mais le resultat final est moins beau que sur les images. Les couleurs ne correspondent pas tout a fait. Jattendais plus de LEGO.'
    WHEN 24 THEN 'Assez cher pour ce que cest. Il y a de meilleurs sets pour cet argent.'
    WHEN 25 THEN 'Passe un week-end relaxant a construire ceci. Le processus etait aussi agreable que le resultat. Ma femme a aussi aime aider.'
    WHEN 26 THEN 'Le manuel etait tres clair.'
    WHEN 27 THEN 'Tellement de details caches a decouvrir. Chaque fois que je le regarde, je vois quelque chose de nouveau. Cest vraiment une oeuvre dart.'
    WHEN 28 THEN 'Jai construit beaucoup de sets mais celui-ci se demarque. Absolument fantastique. Le meilleur investissement hobby que jai fait cette annee.'
    WHEN 29 THEN 'Une piece manquait mais ils ont envoye un remplacement immediatement. Excellent service.'
    WHEN 30 THEN 'A fait remonter des souvenirs denfance.'
    WHEN 31 THEN 'Les couleurs sont vives et fonctionnent parfaitement ensemble. Tres accrocheur. Mes enfants lont aussi trouve magnifique.'
    WHEN 32 THEN 'Un peu cher mais absolument ca en vaut la peine. La qualite justifie le cout. Je lacheterais a nouveau sans hesiter.'
    WHEN 33 THEN 'A pris plus de temps que prevu mais le defi la rendu plus satisfaisant. Un vrai test de patience mais ca en valait la peine.'
    WHEN 34 THEN 'La taille est parfaite pour lexposition.'
    WHEN 35 THEN 'Super experience du debut a la fin. Lemballage etait soigne, les instructions claires, et construire etait un plaisir. Absolument recommande.'
    WHEN 36 THEN 'Mon fils a passe toutes les vacances a construire ceci. Il etait ravi du resultat final.'
    WHEN 37 THEN 'Parfait comme cadeau. Le destinataire etait ravi. La presentation de la boite est aussi tres belle. Ca fait cher.'
    WHEN 38 THEN 'Bonne qualite de plastique. Se sent solide.'
    ELSE 'Satisfait de lachat. Je le recommanderais a dautres qui cherchent un beau set LEGO a construire.'
  END
FROM french_updates fu
WHERE pr.id = fu.id;

-- Update German reviews with varied lengths
WITH german_updates AS (
  SELECT 
    id,
    ROW_NUMBER() OVER (ORDER BY created_at) as rn
  FROM product_reviews
  WHERE language = 'de'
)
UPDATE product_reviews pr
SET 
  title = CASE (gu.rn % 40)
    WHEN 0 THEN 'Sehr zufrieden'
    WHEN 1 THEN 'Wunderschone Details'
    WHEN 2 THEN 'Kinder lieben es'
    WHEN 3 THEN 'Entspanntes Bauen'
    WHEN 4 THEN 'Tolle Qualitat'
    WHEN 5 THEN 'Schnelle Lieferung'
    WHEN 6 THEN 'Beeindruckendes Ergebnis'
    WHEN 7 THEN 'Schones Geschenk'
    WHEN 8 THEN 'Gutes Wochenendprojekt'
    WHEN 9 THEN 'Schone Erganzung'
    WHEN 10 THEN 'Perfektes Geschenk'
    WHEN 11 THEN 'Uber den Erwartungen'
    WHEN 12 THEN 'Tolle Familienaktivitat'
    WHEN 13 THEN 'Gutes Preis-Leistung'
    WHEN 14 THEN 'Leicht zu bauen'
    WHEN 15 THEN 'Tolles Ausstellungsstuck'
    WHEN 16 THEN 'Sehr empfehlenswert'
    WHEN 17 THEN 'Perfekt fur Sammler'
    WHEN 18 THEN 'Gut fur Anfanger'
    WHEN 19 THEN 'Stabiler Bau'
    WHEN 20 THEN 'Enttauschend'
    WHEN 21 THEN 'Nicht wie erwartet'
    WHEN 22 THEN 'Durchschnittliche Qualitat'
    WHEN 23 THEN 'Konnte besser sein'
    WHEN 24 THEN 'Uberteuert'
    WHEN 25 THEN 'Tolles Erlebnis'
    WHEN 26 THEN 'Fantastisches Set'
    WHEN 27 THEN 'Jeden Cent wert'
    WHEN 28 THEN 'Herausfordernd aber toll'
    WHEN 29 THEN 'Perfekte Grosse'
    WHEN 30 THEN 'Super Erfahrung'
    WHEN 31 THEN 'Lebhafte Farben'
    WHEN 32 THEN 'Ausgezeichneter Service'
    WHEN 33 THEN 'Nostalgisches Gefuhl'
    WHEN 34 THEN 'Solides Ergebnis'
    WHEN 35 THEN 'Klare Anleitung'
    WHEN 36 THEN 'Viele Details'
    WHEN 37 THEN 'Bestes LEGO Set'
    WHEN 38 THEN 'Schones Design'
    ELSE 'Zufriedener Kunde'
  END,
  content = CASE (gu.rn % 40)
    WHEN 0 THEN 'Wirklich glucklich mit diesem Kauf.'
    WHEN 1 THEN 'Als Geschenk gekauft und es war ein grosser Erfolg. Der Empfanger war sehr zufrieden.'
    WHEN 2 THEN 'Tolles Set fur diesen Preis. Hat meinen Sohn stundenlang beschaftigt. Alle Teile waren komplett und die Qualitat ist ausgezeichnet.'
    WHEN 3 THEN 'Schone Details und macht Spass zu bauen. Sieht jetzt toll im Regal aus. Wurde es definitiv jedem empfehlen der LEGO mag. Die Anleitung war auch sehr klar.'
    WHEN 4 THEN 'Gute Qualitat und schnelle Lieferung.'
    WHEN 5 THEN 'Hatte ein schones Bauerlebnis mit meiner Tochter. Wir haben zusammen einen lustigen Nachmittag verbracht und das Ergebnis ist wunderschon.'
    WHEN 6 THEN 'Ein ziemlich herausforderndes Set aber es lohnt sich. Das Ergebnis sieht wunderschon aus. Habe drei Abende daran gearbeitet aber das machte es nur angenehmer.'
    WHEN 7 THEN 'Genau das wonach ich gesucht habe.'
    WHEN 8 THEN 'Fur diesen Preis bekommt man wirklich tollen Wert. Empfohlen fur LEGO-Fans. Das Set enthalt uber 500 Teile und ist sehr detailliert.'
    WHEN 9 THEN 'Sieht jetzt wunderschon in meiner Sammlung aus. Tolle Erganzung zu den anderen Sets. Sehr zufrieden damit.'
    WHEN 10 THEN 'Fur den Geburtstag meines Neffen bestellt und er war begeistert.'
    WHEN 11 THEN 'Das Set ist noch besser als auf den Fotos. Erstaunliche Details und Handwerkskunst. Ich bin beeindruckt von der Qualitat. Werde definitiv mehr Sets kaufen.'
    WHEN 12 THEN 'Wir haben das zusammen als Familie gebaut. Tolle Erfahrung und das Ergebnis ist atemberaubend.'
    WHEN 13 THEN 'Gutes Preis-Leistungs-Verhaltnis.'
    WHEN 14 THEN 'Die Anleitung war klar und leicht zu befolgen. An einem Abend gebaut. Keine Probleme beim Finden der richtigen Teile.'
    WHEN 15 THEN 'Das sieht toll auf meinem Schreibtisch aus. Bekommt viele Komplimente von Besuchern. Es fangt wirklich den Blick im Raum ein.'
    WHEN 16 THEN 'Eines der besten LEGO-Sets die ich je gebaut habe.'
    WHEN 17 THEN 'Ein Muss fur jeden ernsthaften LEGO-Sammler. Die Liebe zum Detail ist unglaublich. Jedes Teil passt perfekt und das Endergebnis ist atemberaubend.'
    WHEN 18 THEN 'Mein erstes LEGO-Set als Erwachsener und ich habe jede Minute geliebt. Bauen war entspannend und das Ergebnis ist wunderschon. Ich bin jetzt suchtig nach LEGO.'
    WHEN 19 THEN 'Das fertige Modell ist sehr stabil. Keine wackeligen Teile.'
    WHEN 20 THEN 'Nicht ganz was ich erwartet hatte. Die Qualitat ist enttauschend.'
    WHEN 21 THEN 'Hatte mehr fur diesen Preis erwartet. Einige Teile passten nicht gut. Die Anleitung war auch an manchen Stellen verwirrend.'
    WHEN 22 THEN 'Durchschnittliches Set. Nicht schlecht aber auch nicht toll.'
    WHEN 23 THEN 'Das Bauerlebnis war okay aber das Endergebnis ist weniger schon als auf den Bildern. Die Farben stimmen nicht ganz uberein. Hatte mehr von LEGO erwartet.'
    WHEN 24 THEN 'Ziemlich teuer fur das was man bekommt. Es gibt bessere Sets fur dieses Geld.'
    WHEN 25 THEN 'Ein entspanntes Wochenende mit dem Bauen verbracht. Der Prozess war genauso angenehm wie das Ergebnis. Meine Frau hat auch gerne geholfen.'
    WHEN 26 THEN 'Die Anleitung war kristallklar.'
    WHEN 27 THEN 'So viele versteckte Details zu entdecken. Jedes Mal wenn ich es anschaue sehe ich etwas Neues. Es ist wirklich ein Kunstwerk.'
    WHEN 28 THEN 'Ich habe viele Sets gebaut aber dieses sticht heraus. Absolut fantastisch. Die beste Hobby-Investition die ich dieses Jahr gemacht habe.'
    WHEN 29 THEN 'Ein Teil fehlte aber sie haben sofort Ersatz geschickt. Ausgezeichneter Service.'
    WHEN 30 THEN 'Hat Kindheitserinnerungen zuruckgebracht.'
    WHEN 31 THEN 'Die Farben sind lebendig und passen perfekt zusammen. Sehr auffallend. Meine Kinder fanden es auch wunderschon.'
    WHEN 32 THEN 'Etwas teuer aber absolut jeden Cent wert. Die Qualitat rechtfertigt den Preis. Wurde es sofort wieder kaufen.'
    WHEN 33 THEN 'Hat langer gedauert als erwartet aber die Herausforderung machte es befriedigender. Ein echter Geduldtest aber es war es wert.'
    WHEN 34 THEN 'Die Grosse ist genau richtig fur die Ausstellung.'
    WHEN 35 THEN 'Tolle Erfahrung von Anfang bis Ende. Die Verpackung war ordentlich, die Anleitung klar und das Bauen war eine Freude. Absolut empfohlen.'
    WHEN 36 THEN 'Mein Sohn hat die ganzen Ferien damit verbracht dies zu bauen. Er war begeistert vom Endergebnis.'
    WHEN 37 THEN 'Perfekt als Geschenk. Der Empfanger war begeistert. Die Box-Prasentation ist auch sehr schon. Sieht teuer aus.'
    WHEN 38 THEN 'Gute Plastikqualitat. Fuhlt sich stabil an.'
    ELSE 'Zufrieden mit dem Kauf. Wurde es anderen empfehlen die nach einem schonen LEGO-Set zum Bauen suchen.'
  END
FROM german_updates gu
WHERE pr.id = gu.id;

-- Update content for low-rated reviews to match their rating
UPDATE product_reviews
SET 
  title = CASE language
    WHEN 'nl' THEN CASE (random() * 4)::int
      WHEN 0 THEN 'Teleurstellend'
      WHEN 1 THEN 'Niet tevreden'
      WHEN 2 THEN 'Slechte kwaliteit'
      WHEN 3 THEN 'Niet de moeite waard'
      ELSE 'Verwacht meer'
    END
    WHEN 'en' THEN CASE (random() * 4)::int
      WHEN 0 THEN 'Disappointing'
      WHEN 1 THEN 'Not satisfied'
      WHEN 2 THEN 'Poor quality'
      WHEN 3 THEN 'Not worth it'
      ELSE 'Expected more'
    END
    WHEN 'fr' THEN CASE (random() * 4)::int
      WHEN 0 THEN 'Decevant'
      WHEN 1 THEN 'Pas satisfait'
      WHEN 2 THEN 'Mauvaise qualite'
      WHEN 3 THEN 'Pas la peine'
      ELSE 'Attendais plus'
    END
    WHEN 'de' THEN CASE (random() * 4)::int
      WHEN 0 THEN 'Enttauschend'
      WHEN 1 THEN 'Nicht zufrieden'
      WHEN 2 THEN 'Schlechte Qualitat'
      WHEN 3 THEN 'Nicht der Muhe wert'
      ELSE 'Mehr erwartet'
    END
    ELSE title
  END,
  content = CASE language
    WHEN 'nl' THEN CASE (random() * 5)::int
      WHEN 0 THEN 'De kwaliteit viel erg tegen. Sommige stukjes pasten niet goed en de kleuren waren anders dan op de foto. Voor deze prijs had ik veel meer verwacht.'
      WHEN 1 THEN 'Niet wat ik verwacht had. Er misten stukjes en de instructies waren verwarrend.'
      WHEN 2 THEN 'Teleurstellende aankoop. Het eindresultaat ziet er goedkoop uit.'
      WHEN 3 THEN 'De set was beschadigd bij aankomst. Klantenservice reageerde traag. Zeer teleurgesteld.'
      ELSE 'Voor deze prijs had ik betere kwaliteit verwacht. De stukjes voelen goedkoop aan en sommige passen niet goed.'
    END
    WHEN 'en' THEN CASE (random() * 5)::int
      WHEN 0 THEN 'The quality was very disappointing. Some pieces did not fit well and the colors were different from the photo. For this price I expected much more.'
      WHEN 1 THEN 'Not what I expected. Some pieces were missing and the instructions were confusing.'
      WHEN 2 THEN 'Disappointing purchase. The end result looks cheap.'
      WHEN 3 THEN 'The set was damaged on arrival. Customer service was slow to respond. Very disappointed.'
      ELSE 'For this price I expected better quality. The pieces feel cheap and some do not fit well.'
    END
    WHEN 'fr' THEN CASE (random() * 5)::int
      WHEN 0 THEN 'La qualite etait tres decevante. Certaines pieces ne sajustaient pas bien et les couleurs etaient differentes de la photo. Pour ce prix, jattendais beaucoup plus.'
      WHEN 1 THEN 'Pas ce que jattendais. Certaines pieces manquaient et les instructions etaient confuses.'
      WHEN 2 THEN 'Achat decevant. Le resultat final a lair bon marche.'
      WHEN 3 THEN 'Le set etait endommage a larrivee. Le service client a repondu lentement. Tres decu.'
      ELSE 'Pour ce prix, jattendais une meilleure qualite. Les pieces semblent bon marche et certaines ne sajustent pas bien.'
    END
    WHEN 'de' THEN CASE (random() * 5)::int
      WHEN 0 THEN 'Die Qualitat war sehr enttauschend. Einige Teile passten nicht gut und die Farben waren anders als auf dem Foto. Fur diesen Preis hatte ich viel mehr erwartet.'
      WHEN 1 THEN 'Nicht was ich erwartet hatte. Einige Teile fehlten und die Anleitung war verwirrend.'
      WHEN 2 THEN 'Enttauschender Kauf. Das Endergebnis sieht billig aus.'
      WHEN 3 THEN 'Das Set war bei Ankunft beschadigt. Der Kundenservice reagierte langsam. Sehr enttauscht.'
      ELSE 'Fur diesen Preis hatte ich bessere Qualitat erwartet. Die Teile fuhlen sich billig an und einige passen nicht gut.'
    END
    ELSE content
  END
WHERE rating <= 2;