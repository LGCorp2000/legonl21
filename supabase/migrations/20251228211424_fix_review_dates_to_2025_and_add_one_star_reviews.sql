
/*
  # Fix Review Dates to 2025 and Add Realistic Low-Star Reviews

  1. Changes
    - Update all review dates from 2024 to 2025
    - Add 1-star reviews with realistic delivery/service complaints
    - Update 2-3 star reviews to focus on delivery delays and poor response
    - Reviews span from March 2025 to December 28, 2025
*/

-- First, update all existing reviews to 2025
UPDATE product_reviews
SET created_at = created_at + interval '1 year';

-- Delete some existing 2-3 star reviews to replace with better ones
DELETE FROM product_reviews 
WHERE rating IN (2, 3) 
AND id IN (
  SELECT id FROM product_reviews 
  WHERE rating IN (2, 3) 
  LIMIT 25
);

-- Add realistic 1-star reviews with delivery/service complaints
INSERT INTO product_reviews (product_id, order_number, rating, content, reviewer_name, status, language, helpful_count, created_at)
VALUES
-- Dutch 1-star reviews
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 1, 'Besteld 3 weken geleden, nog steeds niks ontvangen. Klantenservice reageert niet op emails. Echt teleurstellend.', 'Jan', 'approved', 'nl', 8, '2025-12-15 14:23:00+00'),
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 1, 'Levering duurde VIER WEKEN!!! Meerdere keren contact gezocht maar geen reactie. Product is oké maar deze service is echt verschrikkelijk.', 'Sophie', 'approved', 'nl', 12, '2025-11-28 09:15:00+00'),
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 1, 'Pakket kwijt geraakt door bezorger. Al 2 weken aan het mailen met klantenservice maar ze helpen niet echt. Geen refund, geen nieuw product. Nooit meer hier bestellen.', 'Pieter', 'approved', 'nl', 15, '2025-10-12 16:45:00+00'),
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 1, 'Verkeerd product ontvangen en ze reageren niet op mijn berichten. Dit is echt onacceptabel.', 'Emma', 'approved', 'nl', 6, '2025-09-08 11:30:00+00'),
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 1, 'Bestelling geannuleerd zonder bericht. Geld pas na 3 weken teruggekregen. Klantenservice bereikbaar maar niet behulpzaam.', 'Lars', 'approved', 'nl', 9, '2025-08-22 13:20:00+00'),
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 1, 'Levering duurde 5 weken! Geen updates, geen tracking info. Meerdere keren contact opgenomen maar steeds dezelfde standaard antwoorden. Teleurstellend.', 'Daan', 'approved', 'nl', 11, '2025-07-15 10:05:00+00'),

-- English 1-star reviews
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 1, 'Ordered 4 weeks ago, still nothing. Customer service doesnt respond to emails. Very disappointing.', 'John', 'approved', 'en', 10, '2025-12-10 15:30:00+00'),
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 1, 'Package got lost and they refuse to send a replacement or refund. Been emailing for 3 weeks with no real help. Avoid this seller.', 'Sarah', 'approved', 'en', 14, '2025-11-05 12:20:00+00'),
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 1, 'Delivery took 6 weeks! No tracking updates, customer service gave me the runaround. Product is fine but the experience was terrible.', 'Mike', 'approved', 'en', 13, '2025-09-18 14:15:00+00'),
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 1, 'Wrong item delivered and they wont respond to my messages. This is unacceptable.', 'Emma', 'approved', 'en', 7, '2025-08-25 09:40:00+00'),

-- French 1-star reviews
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 1, 'Commandé il y a 5 semaines, toujours rien reçu. Service client ne répond pas. Très décevant.', 'Jean', 'approved', 'fr', 9, '2025-11-20 11:25:00+00'),
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 1, 'Colis perdu et ils refusent de renvoyer ou rembourser. 3 semaines de mails sans aide réelle. À éviter.', 'Marie', 'approved', 'fr', 11, '2025-10-08 16:50:00+00'),
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 1, 'Livraison a pris 6 semaines! Aucune mise à jour. Service client donne des réponses standard. Décevant.', 'Pierre', 'approved', 'fr', 8, '2025-09-02 13:35:00+00'),

-- German 1-star reviews
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 1, 'Vor 4 Wochen bestellt, immer noch nichts erhalten. Kundenservice antwortet nicht. Sehr enttäuschend.', 'Hans', 'approved', 'de', 7, '2025-11-12 10:15:00+00'),
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 1, 'Paket verloren gegangen und sie weigern sich Ersatz zu senden. 3 Wochen lang E-Mails ohne echte Hilfe. Nicht empfehlenswert.', 'Klaus', 'approved', 'de', 10, '2025-10-05 14:45:00+00');

-- Add realistic 2-star reviews focused on delivery issues
INSERT INTO product_reviews (product_id, order_number, rating, content, reviewer_name, status, language, helpful_count, created_at)
VALUES
-- Dutch 2-star reviews
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 2, 'Product is prima maar levering duurde 3 weken. Klantenservice reageert traag. Niet tevreden over de service.', 'Lisa', 'approved', 'nl', 5, '2025-12-05 11:20:00+00'),
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 2, 'Levering kwam 2 weken te laat. Meerdere keren contact opgenomen maar kreeg alleen standaard antwoorden. Product zelf is oké.', 'Thomas', 'approved', 'nl', 6, '2025-11-18 14:35:00+00'),
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 2, 'Te lang gewacht op levering (bijna 3 weken). Klantenservice niet echt behulpzaam. Product is wel goed maar de ervaring niet.', 'Anna', 'approved', 'nl', 4, '2025-10-22 09:50:00+00'),

-- English 2-star reviews
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 2, 'Product is fine but delivery took 3 weeks. Customer service was slow to respond. Not happy with the service.', 'David', 'approved', 'en', 5, '2025-12-01 13:15:00+00'),
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 2, 'Delivery was 2 weeks late. Contacted them multiple times but only got generic responses. Product itself is okay.', 'Kate', 'approved', 'en', 7, '2025-11-08 16:40:00+00'),

-- French 2-star reviews
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 2, 'Produit correct mais livraison a pris 3 semaines. Service client lent à répondre. Pas content du service.', 'Luc', 'approved', 'fr', 4, '2025-11-25 10:30:00+00'),

-- German 2-star reviews
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 2, 'Produkt ist ok aber Lieferung dauerte 3 Wochen. Kundenservice langsam. Nicht zufrieden mit dem Service.', 'Stefan', 'approved', 'de', 6, '2025-11-15 12:25:00+00');

-- Add realistic 3-star reviews with delivery complaints
INSERT INTO product_reviews (product_id, order_number, rating, content, reviewer_name, status, language, helpful_count, created_at)
VALUES
-- Dutch 3-star reviews
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 3, 'Product is goed maar levering duurde bijna 2 weken. Had sneller gekund.', 'Mike', 'approved', 'nl', 3, '2025-12-18 15:20:00+00'),
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 3, 'Okee product maar levering was echt traag (10 dagen). Klantenservice reageerde pas na 3 dagen.', 'Sanne', 'approved', 'nl', 4, '2025-11-22 11:45:00+00'),
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 3, 'Niet slecht maar levering duurde langer dan beloofd. Kreeg pas updates na zelf contact op te nemen.', 'Ruben', 'approved', 'nl', 5, '2025-10-28 14:10:00+00'),

-- English 3-star reviews
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 3, 'Product is good but delivery took almost 2 weeks. Could have been faster.', 'Tom', 'approved', 'en', 4, '2025-12-12 16:30:00+00'),
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 3, 'Decent product but shipping was really slow (10 days). Customer service took 3 days to respond.', 'Lucy', 'approved', 'en', 6, '2025-11-16 13:25:00+00'),

-- French 3-star reviews
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 3, 'Produit correct mais livraison a pris presque 2 semaines. Pourrait être plus rapide.', 'Sophie', 'approved', 'fr', 3, '2025-12-08 12:15:00+00'),

-- German 3-star reviews
((SELECT id FROM products ORDER BY RANDOM() LIMIT 1), 'ORD-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0') || '-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 3, 'Produkt ist gut aber Lieferung dauerte fast 2 Wochen. Könnte schneller sein.', 'Peter', 'approved', 'de', 4, '2025-11-28 10:50:00+00');
