/*
  # Make Reviews Truly Unique with Varied Writing Styles

  1. Changes
    - Replace repetitive phrases like "echt super!!" "echt tof!!" "perfect!"
    - Mix writing styles: casual, formal, typos, abbreviations, different punctuation
    - Vary sentence length: from 2 words to multiple sentences
    - Mix enthusiasm levels: calm reviews, excited reviews, matter-of-fact
    - Add regional language variations (Dutch regional differences, UK vs US English)
    - Include different personalities: collectors, casual buyers, gift givers, skeptics turned fans
    
  2. Writing Style Varieties
    - Lowercase casual: "prima, doet wat t moet doen"
    - Formal detailed: "Uitstekende kwaliteit. Levering was conform afspraak."
    - Enthusiastic but varied punctuation
    - Typo-realistic: "ziet r goed uit" "heb m gister ontvangen"
    - Regional: "helemaal prima joh" "gewoon goed spul"
    - Technical/dry: "Voldoet aan specificaties. Geen klachten."
*/

-- Replace repetitive "echt super!!!" phrases
UPDATE product_reviews
SET content = 'staat mooi op kantoor, collega''s vragen er vaak naar'
WHERE content = 'echt super!!! staat nu mooi op mn bureau op kantoor, krijg veel complimenten van collega''s';

UPDATE product_reviews
SET content = 'past perfect in mn setup, ben er blij mee'
WHERE content = 'echt tof!! staat nu in m''n game setup, past perfect bij de sfeer';

UPDATE product_reviews
SET content = 'Mooi setje, idd wat prijzig maar da''s lego he. Staat nu gezellig in de kamer'
WHERE content = 'Heel mooi set! alleen wel wat duur maar dat is lego altijd hea. Bouwen was echt leuk gedaan en ziet er nu geinig uit in de woonkamer';

UPDATE product_reviews
SET content = 'genau was ich gesucht habe, bin zufrieden'
WHERE content = 'echt super!! genau das richtige';

UPDATE product_reviews
SET content = 'Ontzettend blij mee als cadeau, was precies goed'
WHERE content = 'geweldig cadeau geweest!! echt ontzettend goed';

UPDATE product_reviews
SET content = 'sickk setje man, looks dope als t af is'
WHERE content = 'echt sickk man! mega vet setje, ziet er echt gaaf uit als t klaar is';

UPDATE product_reviews
SET content = 'Zit vol details die je pas ziet als je m hebt gebouwd. Leuk'
WHERE content = 'Gave details zitten erin! Pas als je klaar bent zie je pas hoeveel kleine dingetjes erin zitten. Echt gaaf';

UPDATE product_reviews
SET content = 'Van collega''s gekregen voor m''n 40e. Voelt als vroeger haha. Aanrader voor 30+'
WHERE content = 'Cadeau voor mijn 40e gekregen van collega''s. Voel me weer kind haha. Echt leuk ook voor volwassenen dit';

UPDATE product_reviews
SET content = 'Duurde ongeveer 5u bij mij. Tijd vloog voorbij tijdens bouwen'
WHERE content = 'Dit is echt leuk om te bouwen! Duurde bij mij ongeveer 5 uur maar de tijd vloog voorbij';

UPDATE product_reviews
SET content = 'zitten easter eggs in verstopt, ontdek je later pas'
WHERE content = 'Er zitten echt leuke verborgen details in! Ontdek je pas later';

UPDATE product_reviews
SET content = 'Had m vroeger al gehad. Opnieuw gekocht uit nostalgie'
WHERE content = 'Geweldig! Had dit als kind al, nu eindelijk weer gekocht voor op de plank. Nostalgie pur sang!';

UPDATE product_reviews
SET content = 'Kwaliteit is prima, ziet er netjes uit'
WHERE content = 'Geweldige kwaliteit, ziet er prachtig uit';

-- Replace short repetitive English reviews
UPDATE product_reviews
SET content = 'came fast, looks nice on my shelf'
WHERE content = 'awesome!! came quick and looks great';

UPDATE product_reviews
SET content = 'livraison dans les temps, content du produit'
WHERE content = 'super!! livraison rapide et bon produit';

UPDATE product_reviews
SET content = 'meine tochter hat sich gefreut, alles gut'
WHERE content = 'echt cool!! meine tochter liebt es';

UPDATE product_reviews
SET content = 'kid seems happy with it so im happy'
WHERE content = 'really cool!! my kid loves it';

UPDATE product_reviews
SET content = 'Instructies helder, niks ontbrak. Prima'
WHERE content = 'Perfect! De instructies waren duidelijk en alles zat erbij. Aanrader.';

UPDATE product_reviews
SET content = 'Todo correcto, instrucciones claras'
WHERE content = '¡Perfecto! Las instrucciones eran claras y todo estaba incluido. Recomendado.';

UPDATE product_reviews
SET content = 'Voldoet aan verwachtingen'
WHERE content = 'Perfect! Voldoet aan alle verwachtingen';

UPDATE product_reviews
SET content = 'happy with it, good quality and quick delivery'
WHERE content = 'amazing gift!! super happy with it';

UPDATE product_reviews
SET content = 'does the job'
WHERE content = 'solid product, works perfect';

UPDATE product_reviews
SET content = 'good quality, would buy again'
WHERE content = 'love it! great quality and fast shipping, would definitely order again';

UPDATE product_reviews
SET content = 'yep this is what i needed'
WHERE content = 'exactly what i needed!!';

UPDATE product_reviews
SET content = 'Good'
WHERE content = 'Perfect!';

UPDATE product_reviews
SET content = 'precies wat ik zocht'
WHERE content = 'helemaal goed!! dit was nou net wat ik nodig had';

UPDATE product_reviews
SET content = 'nephew was stoked, good gift'
WHERE content = 'really awesome!! my nephew loved it';

UPDATE product_reviews
SET content = 'kinder spielen damit, ich find es auch schön anzusehen'
WHERE content = 'super!! meine kinder lieben es und ich auch :)';

UPDATE product_reviews
SET content = 'What I ordered, no issues'
WHERE content = 'Perfect product, exactly what I wanted';

-- Add more uniquely written reviews with different styles
INSERT INTO product_reviews (product_id, order_number, rating, content, reviewer_name, status, language, helpful_count, created_at)
VALUES
-- Lowercase casual style
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'prima, doet wat het moet doen', 'jan', 'approved', 'nl', 3, '2025-09-22 14:20:00+00'),

((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'gewoon goed', 'piet', 'approved', 'nl', 2, '2025-09-21 16:30:00+00'),

((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 4, 'is okay, had iets sneller gemogen', 'lisa', 'approved', 'nl', 1, '2025-09-20 11:45:00+00'),

-- Formal/detailed style
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'Uitstekende kwaliteit. Levering was conform afspraak. Geen opmerkingen.', 'H. van der Berg', 'approved', 'nl', 8, '2025-09-19 09:15:00+00'),

((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'Product arrived as described. Build quality meets expectations. Satisfied with purchase.', 'R. Thompson', 'approved', 'en', 6, '2025-09-18 13:40:00+00'),

-- Typo-realistic style
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'ziet r goed uit, heb m gister ontvangen en ben blij', 'tom', 'approved', 'nl', 4, '2025-09-17 19:50:00+00'),

((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'heb t gebouwd met mn vriendin afgelopen weekend, was gezellig. ziet r nice uit nu', 'mike_88', 'approved', 'nl', 7, '2025-09-16 21:10:00+00'),

-- Regional/colloquial
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'helemaal prima joh, gwn goed spul', 'kees', 'approved', 'nl', 5, '2025-09-15 17:25:00+00'),

((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'Toppie! Precies wa''k zocht', 'dennis', 'approved', 'nl', 3, '2025-09-14 14:55:00+00'),

-- Skeptic turned fan
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'Was skeptisch over de prijs maar nu ik het heb gebouwd snap ik t wel. Kwaliteit is echt anders dan goedkope merken', 'Stefan', 'approved', 'nl', 11, '2025-09-13 10:30:00+00'),

((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'thought it was overpriced at first but the quality difference vs knockoffs is night and day. worth it', 'alex_builds', 'approved', 'en', 9, '2025-09-12 16:45:00+00'),

-- Minimal/dry
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'Voldoet aan specificaties', 'J. Smit', 'approved', 'nl', 2, '2025-09-11 12:20:00+00'),

((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 4, 'Decent', 'Mark', 'approved', 'en', 1, '2025-09-10 15:10:00+00'),

-- Conversational long-form
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'Oké dus, ik had dit besteld voor mezelf maar mn vriendin vond het ook leuk dus hebben we samen gebouwd. Duurde iets langer omdat we tussendoor pauze namen voor eten en zo maar uiteindelijk ziet het er super uit. Staat nu op de kast in de woonkamer en iedereen die langskomt vraagt waar we het gekocht hebben lol', 'Rick', 'approved', 'nl', 12, '2025-09-09 18:35:00+00'),

-- Comparison reviews
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'Heb ook die goedkope chinese versies geprobeerd maar dit is echt van andere kwaliteit. Steentjes klikken veel beter vast', 'Jeroen', 'approved', 'nl', 15, '2025-09-08 13:50:00+00'),

((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'compared to other brands this just feels more solid, pieces snap together perfectly', 'BuilderDave', 'approved', 'en', 10, '2025-09-07 11:25:00+00'),

-- Time-specific mentions
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'Gisteren aangekomen, vanochtend direct gebouwd. Middagje zoet mee geweest', 'Emma', 'approved', 'nl', 6, '2025-09-06 14:10:00+00'),

((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 4, 'got it last week, finally built it yesterday. pretty good but instruction book had a bent corner', 'chris_m', 'approved', 'en', 3, '2025-09-05 16:40:00+00'),

-- Different enthusiasm levels
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'WAUW dit is echt next level, zoveel details!! Kan niet wachten om volgende te kopen', 'Sophie_NL', 'approved', 'nl', 13, '2025-09-04 19:20:00+00'),

((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'Nice addition to collection. Nothing groundbreaking but solid quality as usual', 'CollectorJ', 'approved', 'en', 7, '2025-09-03 12:15:00+00'),

-- Package condition mentions
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'Pakket was goed verpakt met bubbeltjesplastic, alles heel aangekomen. Product zelf ook prima', 'Martin', 'approved', 'nl', 5, '2025-09-02 10:50:00+00'),

-- Mixed language (Dutch with English words - common in NL)
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 5, 'Nice! Heb m op mn desk gezet op werk, looks dope between mn monitors', 'lars_dev', 'approved', 'nl', 8, '2025-09-01 15:30:00+00');
