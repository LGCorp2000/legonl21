/*
  # Add Delivery Delay Mentions to 4-Star Reviews
  
  Updates ~60% of 4-star reviews to mention minor delivery delays
  (2-5 extra days) to make them more realistic. This is a common
  reason for 4-star instead of 5-star ratings.
  
  Changes:
  - Adds delay mentions in appropriate language
  - Varies the delay duration (2-5 extra days)
  - Keeps positive tone while mentioning the minor issue
*/

-- Update English 4-star reviews
UPDATE product_reviews
SET content = CASE
  WHEN content LIKE '%delay%' OR content LIKE '%days%' OR content LIKE '%late%' THEN content
  ELSE content || CASE (random() * 5)::INTEGER
    WHEN 0 THEN ' Took 2 extra days to arrive but worth the wait.'
    WHEN 1 THEN ' Delivery was 3 days late, but product is great.'
    WHEN 2 THEN ' Arrived 4 days later than expected. Still happy with it.'
    WHEN 3 THEN ' Shipping took a bit longer (2 extra days) but no complaints.'
    WHEN 4 THEN ' Delivery delayed by 3 days but customer service kept me updated.'
    ELSE ' Package arrived 2 days late, minor issue.'
  END
END
WHERE rating = 4 
  AND language = 'en'
  AND content NOT LIKE '%delay%'
  AND content NOT LIKE '%days%'
  AND content NOT LIKE '%late%'
  AND content NOT LIKE '%took%longer%'
  AND random() < 0.6;

-- Update Dutch 4-star reviews
UPDATE product_reviews
SET content = CASE
  WHEN content LIKE '%vertraging%' OR content LIKE '%dagen%' OR content LIKE '%verzending%' THEN content
  ELSE content || CASE (random() * 5)::INTEGER
    WHEN 0 THEN ' Levering 2 dagen later dan verwacht, maar goed.'
    WHEN 1 THEN ' 3 extra dagen gewacht, maar product is top.'
    WHEN 2 THEN ' Verzending duurde 4 dagen langer. Verder prima.'
    WHEN 3 THEN ' 2 dagen vertraging bij levering, geen probleem verder.'
    WHEN 4 THEN ' Pakket kwam 3 dagen te laat aan.'
    ELSE ' Levering wat traag (2 dagen extra).'
  END
END
WHERE rating = 4 
  AND language = 'nl'
  AND content NOT LIKE '%vertraging%'
  AND content NOT LIKE '%dagen%later%'
  AND content NOT LIKE '%dagen%langer%'
  AND content NOT LIKE '%verzending%traag%'
  AND random() < 0.6;

-- Update French 4-star reviews
UPDATE product_reviews
SET content = CASE
  WHEN content LIKE '%retard%' OR content LIKE '%jours%' OR content LIKE '%livraison%' THEN content
  ELSE content || CASE (random() * 5)::INTEGER
    WHEN 0 THEN ' Livraison 2 jours en retard mais ça va.'
    WHEN 1 THEN ' Arrivé 3 jours après la date prévue.'
    WHEN 2 THEN ' Livraison retardée de 4 jours, dommage.'
    WHEN 3 THEN ' 2 jours de retard sur la livraison.'
    WHEN 4 THEN ' Colis arrivé avec 3 jours de délai.'
    ELSE ' Envoi un peu lent (2 jours de plus).'
  END
END
WHERE rating = 4 
  AND language = 'fr'
  AND content NOT LIKE '%retard%'
  AND content NOT LIKE '%jours%après%'
  AND content NOT LIKE '%livraison%lent%'
  AND random() < 0.6;

-- Update German 4-star reviews
UPDATE product_reviews
SET content = CASE
  WHEN content LIKE '%Verspätung%' OR content LIKE '%Tage%' OR content LIKE '%Lieferung%' THEN content
  ELSE content || CASE (random() * 5)::INTEGER
    WHEN 0 THEN ' Lieferung 2 Tage verspätet, aber okay.'
    WHEN 1 THEN ' 3 Tage später angekommen als erwartet.'
    WHEN 2 THEN ' Versand dauerte 4 Tage länger.'
    WHEN 3 THEN ' 2 Tage Verspätung bei Lieferung.'
    WHEN 4 THEN ' Paket kam 3 Tage zu spät an.'
    ELSE ' Lieferung etwas langsam (2 Tage extra).'
  END
END
WHERE rating = 4 
  AND language = 'de'
  AND content NOT LIKE '%Verspätung%'
  AND content NOT LIKE '%Tage%später%'
  AND content NOT LIKE '%Tage%länger%'
  AND random() < 0.6;

-- Update Spanish 4-star reviews
UPDATE product_reviews
SET content = CASE
  WHEN content LIKE '%retraso%' OR content LIKE '%días%' OR content LIKE '%entrega%' THEN content
  ELSE content || CASE (random() * 5)::INTEGER
    WHEN 0 THEN ' Entrega con 2 días de retraso pero bien.'
    WHEN 1 THEN ' Llegó 3 días tarde, pero el producto es genial.'
    WHEN 2 THEN ' Envío tardó 4 días más de lo esperado.'
    WHEN 3 THEN ' 2 días de retraso en la entrega.'
    WHEN 4 THEN ' Paquete llegó 3 días después.'
    ELSE ' Envío un poco lento (2 días extra).'
  END
END
WHERE rating = 4 
  AND language = 'es'
  AND content NOT LIKE '%retraso%'
  AND content NOT LIKE '%días%tarde%'
  AND content NOT LIKE '%días%más%'
  AND random() < 0.6;
