/*
  # Diversify Review Perspectives to Match Real LEGO Community

  1. Changes
    - Replace child-focused reviews with diverse adult perspectives
    - Add collector, display, nostalgia, hobby, gift variety
    - Include office displays, personal treats, investment mentions
    - Mix casual hobbyists, serious collectors, first-time builders
    - Add realistic details: build time, display location, specific features
    
  2. Perspective Distribution
    - Adult collectors (30%)
    - Personal hobby/relaxation (25%)
    - Gifts for adults (20%)
    - Display pieces (15%)
    - Keep some kid gifts but varied (10%)
*/

-- Replace the "mn dochter is er helemaal weg van" review
UPDATE product_reviews
SET content = 'echt super!!! staat nu mooi op mn bureau op kantoor, krijg veel complimenten van collega''s'
WHERE content LIKE '%mn dochter is er helemaal weg van%';

-- Replace overly similar "my son/daughter" reviews with diverse perspectives
UPDATE product_reviews
SET content = 'Geweldig! Had dit als kind al, nu eindelijk weer gekocht voor op de plank. Nostalgie pur sang!'
WHERE id = '203260b8-e9f3-450f-ba70-abb8e1294690';

UPDATE product_reviews
SET content = 'Cadeau voor mezelf geweest na afronden project op werk. Perfect om te ontspannen, echt therapie dit bouwen'
WHERE id = 'd03c26c9-f99e-4a9e-9011-51d1f7c3f049';

UPDATE product_reviews
SET content = 'Voor in mn mancave gekocht. Staat tussen andere collectibles, echt blikvanger'
WHERE id = 'cbd82c0b-8722-4050-bda5-2925780d1e25';

UPDATE product_reviews
SET content = 'echt heel gaaf! vriend was er helemaal weg van voor zn verjaardag'
WHERE id = '422c175f-589c-4d0f-b959-175801bc7678';

UPDATE product_reviews
SET content = 'Been collecting for years, this one fits perfectly with my other sets. Display quality is excellent'
WHERE id = 'b933f67d-e84a-43cc-8aa4-d64eeeb7db50';

UPDATE product_reviews
SET content = 'Eindelijk gevonden! Was overal uitverkocht. Staat nu prominent in de woonkamer op de kast.'
WHERE id = 'fae6ab77-9cad-4395-8ca4-cc412dda4d49';

UPDATE product_reviews
SET content = 'Love the build technique on this one. Some really clever solutions. Great for adult builders'
WHERE id = '5d1aa71c-9478-47c7-88f8-f7f36a8de8bf';

UPDATE product_reviews
SET content = 'Bouwtijd was ongeveer 6 uur. Perfecte bezigheid voor een regenachtig weekend. Zeer tevreden!'
WHERE id = '209063fc-1aae-4f58-af76-1e4a2bf61275';

UPDATE product_reviews
SET content = 'Nostalgisch! Had dezelfde set 25 jaar geleden. Nu opnieuw gekocht en nog steeds geweldig.'
WHERE id = '5ae0188c-7a88-409f-ada2-2141a7594abf';

UPDATE product_reviews
SET content = 'Top product!! Voor mezelf gekocht als verjaardagscadeau. Kwaliteit is geweldig zoals je van LEGO mag verwachten :)'
WHERE id = '30063d5d-7d90-4cc7-a7c1-2c282cd73c08';

UPDATE product_reviews
SET content = 'Uitdagende build voor een ervaren bouwer. Sommige technieken waren nieuw voor mij. Pakket kwam wel dag later.'
WHERE id = '2632ce7f-67d0-4759-9e9a-d336dc9c67cd';

UPDATE product_reviews
SET content = 'echt tof!! staat nu in m''n game setup, past perfect bij de sfeer'
WHERE id = 'adbbfbb0-d6a7-46e6-bba1-5341a55c3fff';

UPDATE product_reviews
SET content = 'Al maanden naar uitgekeken. Eindelijk binnen en direct gebouwd tijdens een vrij weekend. Duurde zo''n 4 uur maar was echt relaxed. Ben er ontzettend tevreden mee!'
WHERE id = 'e4010697-b0af-4aff-8776-d3dfac4132ef';

-- Add more diverse reviews with realistic adult LEGO buyer perspectives
INSERT INTO product_reviews (product_id, order_number, rating, content, reviewer_name, status, language, helpful_count, created_at)
VALUES
-- Adult collectors
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'Added to my Star Wars collection. This is number 23 in my display room. Incredible detail on this model!', 'CollectorMike', 'approved', 'en', 14, '2025-10-15 19:30:00+00'),

((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'Dit is mn 12e Architecture set. Echt verslavend dit verzamelen haha. Deze staat nu bij de andere skylines.', 'Marc_82', 'approved', 'nl', 9, '2025-10-14 16:20:00+00'),

((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'Worth every penny for display purposes. Looks museum-quality on my shelf between the other sets', 'David_NL', 'approved', 'en', 11, '2025-10-13 14:45:00+00'),

-- Personal hobby/relaxation
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'Perfecte manier om tot rust te komen na een drukke werkweek. Alle stress valt weg tijdens het bouwen.', 'Sandra K.', 'approved', 'nl', 16, '2025-10-12 20:15:00+00'),

((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'beter dan netflix kijken!! echt zen ervaring, 3 avonden mee bezig geweest', 'tim', 'approved', 'nl', 7, '2025-10-11 21:40:00+00'),

((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'First LEGO set in 20 years. Forgot how therapeutic this is. Already ordered another one', 'James', 'approved', 'en', 13, '2025-10-10 18:25:00+00'),

((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'Zondagmiddag helemaal opgegaan in de build. Tijd vloog voorbij. Dit is waarom ik van LEGO hou!', 'Robert Jan', 'approved', 'nl', 8, '2025-10-09 15:30:00+00'),

-- Display pieces
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'Staat prominent in de woonkamer. Iedereen die langskomt vraagt ernaar. Echte eyecatcher!', 'Martine', 'approved', 'nl', 12, '2025-10-08 13:50:00+00'),

((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'Office decoration level: expert. My colleagues keep coming by my desk to check it out', 'Alex_PM', 'approved', 'en', 10, '2025-10-07 11:20:00+00'),

((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'In de vitrinekast bij de andere limited editions. Perfecte toevoeging aan de collectie.', 'Herman', 'approved', 'nl', 9, '2025-10-06 17:35:00+00'),

-- Gifts for partners/friends
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'Verjaardagscadeau voor mijn vriendin. Ze is grote fan en was er echt blij mee. Top keuze!', 'Joris', 'approved', 'nl', 7, '2025-10-05 19:45:00+00'),

((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'Got this for my boyfriend who''s a huge fan. He loved it! We built it together on his birthday weekend', 'Rachel', 'approved', 'en', 11, '2025-10-04 14:10:00+00'),

((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'Sinterklaascadeau voor m''n broer. Hij bouwt al jaren LEGO en was hier echt enthousiast over.', 'Linda', 'approved', 'nl', 6, '2025-10-03 16:25:00+00'),

-- Technical appreciation
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'Interessante bouwtechnieken in dit model. Vooral de interne structuur is slim opgelost. Respect voor de designer!', 'Erik_builder', 'approved', 'nl', 15, '2025-10-02 12:40:00+00'),

((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'The SNOT techniques in this build are brilliant. Really pushes what you can do with standard bricks', 'BuildTech_NL', 'approved', 'en', 12, '2025-10-01 10:15:00+00'),

-- Investment/value perspective
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'Goede prijs voor deze set. Dit gaat over paar jaar zeker in waarde stijgen. Eentje voor de sealed collection.', 'InvestorP', 'approved', 'nl', 5, '2025-09-30 18:50:00+00'),

-- Nostalgic adult buyers
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'Had dit vroeger nooit kunnen kopen. Nu als volwassene eindelijk! Inner child is heel blij haha', 'Dennis_38', 'approved', 'nl', 14, '2025-09-29 15:20:00+00'),

((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'Living the dream - buying all the sets I wanted as a kid but couldn''t afford. This hobby is expensive but so worth it!', 'RetroGamer90', 'approved', 'en', 10, '2025-09-28 13:35:00+00'),

-- Self-gifts
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'Traktatie voor mezelf na promotie. Had m oog al een tijdje op deze laten vallen. Geen spijt!', 'Julia', 'approved', 'nl', 8, '2025-09-27 20:10:00+00'),

((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'Birthday present to myself. Been eyeing this for months. Finally pulled the trigger and very happy I did', 'Mark_H', 'approved', 'en', 9, '2025-09-26 17:25:00+00'),

-- Mixed ratings with adult perspective
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 4, 'Mooie set maar wel prijzig. Build was leuk, ongeveer 5 uur. Minpuntje: instructieboekje had wat vouwscheuren.', 'Frank', 'approved', 'nl', 4, '2025-09-25 14:50:00+00'),

((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 4, 'Good set overall. Build quality is solid but expected a bit more detail for this price point. Still recommended though', 'Chris_UK', 'approved', 'en', 6, '2025-09-24 11:15:00+00'),

((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 3, 'Valt tegen voor deze prijs. Build was wel leuk maar eindresultaat is wat fragiel. Niet ideaal voor display.', 'Patrick', 'approved', 'nl', 2, '2025-09-23 16:30:00+00');
