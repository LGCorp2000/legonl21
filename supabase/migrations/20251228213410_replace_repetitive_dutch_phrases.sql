/*
  # Replace Repetitive Dutch Phrases with Unique Variations

  1. Changes
    - Replace reviews containing overused phrases like "heel blij mee", "precies wat", "super blij"
    - Create completely unique variations with different expressions
    - Maintain varied writing styles (perfect grammar, casual, typos, slang)
    - Keep realistic rating distribution
*/

-- Replace "heel blij mee" reviews
UPDATE product_reviews
SET content = 'geweldig cadeau geweest!! echt ontzettend goed'
WHERE id = '77f02e92-f9f4-48be-84f2-8cec344e80be';

UPDATE product_reviews
SET content = 'Staat prachtig in de vitrine, ben er echt tevreden over'
WHERE id = '09234d10-771a-47ab-ad4d-28994bb5b2ea';

-- Replace "super blij" reviews
UPDATE product_reviews
SET content = 'Geweldig! Mijn zoontje van 8 vond het geweldig. We hebben er samen een hele middag aan gebouwd en nu staat het mooi in zijn kamer.'
WHERE id = '203260b8-e9f3-450f-ba70-abb8e1294690';

UPDATE product_reviews
SET content = 'echt heel gaaf! mijn neefje vond het fantastisch'
WHERE id = '422c175f-589c-4d0f-b959-175801bc7678';

UPDATE product_reviews
SET content = 'Top product!! Mijn zoon was er enorm enthousiast over voor zijn verjaardag. Kwaliteit is geweldig zoals je van LEGO mag verwachten :)'
WHERE id = '30063d5d-7d90-4cc7-a7c1-2c282cd73c08';

UPDATE product_reviews
SET content = 'Mijn zoon wilde dit al maanden voor zijn verjaardag. Eindelijk gekocht en we hebben afgelopen weekend samen gebouwd, duurde zo''n 4 uur maar we hadden het echt gezellig. Hij is er ontzettend enthousiast over!'
WHERE id = 'e4010697-b0af-4aff-8776-d3dfac4132ef';

-- Replace "precies wat" reviews
UPDATE product_reviews
SET content = 'Uitstekend product! Exact zoals beschreven'
WHERE id = '2d3d4944-e36b-4f1a-bddd-537fa9b55b61';

UPDATE product_reviews
SET content = 'Top aankoop! Komt overeen met verwachtingen en nog mooier dan op de foto. Aanrader!'
WHERE id = '8b8630be-55cd-49bf-96c5-db7cbeaa1ca3';

UPDATE product_reviews
SET content = 'Binnen 2 dagen binnen, top! Helemaal zoals verwacht'
WHERE id = '9f04791b-1316-4ebd-9e1a-40d28f8a237d';

UPDATE product_reviews
SET content = 'helemaal goed!! dit was nou net wat ik nodig had'
WHERE id = 'be464d08-6258-4fdc-9c13-e5d32f71a1c7';

UPDATE product_reviews
SET content = 'Perfect! Voldoet aan alle verwachtingen'
WHERE id = '6731dce4-acb4-46bc-84b5-5da820cd599c';

UPDATE product_reviews
SET content = 'wauw! dit zocht ik, levering was ook supersnel binnen 3 dagen, helemaal top'
WHERE id = '01da6049-1451-48ad-be05-aa3d1fefb96b';

-- Add more completely unique Dutch reviews with varied styles
INSERT INTO product_reviews (product_id, order_number, rating, content, reviewer_name, status, language, helpful_count, created_at)
VALUES
-- Varied 5-star reviews
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'Prachtige set! Het bouwen duurde een hele zondag maar het resultaat is echt de moeite waard. Elke steentje past perfect.', 'Karin', 'approved', 'nl', 8, '2025-11-08 14:20:00+00'),

((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'mn collectie groeit lekker door haha, deze is weer een topper', 'bas_86', 'approved', 'nl', 5, '2025-11-07 16:45:00+00'),

((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'Mooie details in dit model! Voor deze prijs echt een koopje. Levering was netjes verpakt en snel.', 'Sophie v.d. Berg', 'approved', 'nl', 9, '2025-11-06 11:30:00+00'),

((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'dit is mn 5e lego set dit jaar lol, kan niet stoppen met verzamelen', 'rick', 'approved', 'nl', 4, '2025-11-05 18:15:00+00'),

((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'De instructies zijn duidelijk en overzichtelijk. Geen enkele steen ontbrak, alles compleet. Eindresultaat ziet er fantastisch uit!', 'Rob Hendriks', 'approved', 'nl', 11, '2025-11-04 13:25:00+00'),

((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'gave set!! staat nu in m''n gameroom tussen de andere', 'danny', 'approved', 'nl', 6, '2025-11-03 15:50:00+00'),

((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'Onze dochter is 11 jaar en heeft dit helemaal zelf gebouwd. Super trots op haar! De set is echt mooi geworden.', 'Pauline', 'approved', 'nl', 7, '2025-11-02 10:40:00+00'),

((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'top spul! geen gebreken, alles netjes', 'mark', 'approved', 'nl', 3, '2025-11-01 17:20:00+00'),

((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'Dit was een hele leuke ervaring om samen met mijn partner te bouwen. We hebben er 2 avonden over gedaan en nu hebben we een mooi herinneringsstuk.', 'Emma de Vries', 'approved', 'nl', 12, '2025-10-31 12:15:00+00'),

((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'kwaliteit is echt goed zoals altijd bij lego', 'jeroen', 'approved', 'nl', 5, '2025-10-30 14:35:00+00'),

((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'Cadeau voor mijn broer geweest, hij was er echt enthousiast over. Goed verpakt en snel bezorgd.', 'Lisa Bakker', 'approved', 'nl', 8, '2025-10-29 16:50:00+00'),

((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'echt relaxed om te bouwen na werk, soort meditatie geworden haha', 'thomas', 'approved', 'nl', 6, '2025-10-28 19:25:00+00'),

((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'Zeer tevreden met de aankoop. Het model is indrukwekkend als het klaar staat en de bouwervaring was uitstekend.', 'Jan Smit', 'approved', 'nl', 10, '2025-10-27 11:10:00+00'),

-- Some 4-star with varied complaints
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 4, 'Mooi setje, alleen jammer dat de doos een beetje beschadigd aankwam. Inhoud was gelukkig wel prima.', 'Natasja', 'approved', 'nl', 4, '2025-10-26 13:40:00+00'),

((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 4, 'goed product, bezorging duurde wel een weekje. verder niks op aan te merken', 'steven', 'approved', 'nl', 3, '2025-10-25 15:55:00+00'),

((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 4, 'Mooi model! Wel vrij pittig om te bouwen, duurde langer dan ik dacht. Maar het resultaat mag er zijn.', 'Martijn Visser', 'approved', 'nl', 7, '2025-10-24 10:20:00+00'),

((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 4, 'Prima set, alleen iets prijzig naar mijn mening. Kwaliteit is wel goed natuurlijk.', 'Charlotte', 'approved', 'nl', 5, '2025-10-23 14:45:00+00'),

-- Some 3-star with mixed feelings
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 3, 'Product op zich oke, maar verwachtte meer voor die prijs. Levering was ook aan de trage kant.', 'Peter', 'approved', 'nl', 2, '2025-10-22 12:30:00+00'),

((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 3, 'ehhh valt een beetje tegen eigenlijk, dacht dat het groter zou zijn', 'mike', 'approved', 'nl', 1, '2025-10-21 16:15:00+00');
