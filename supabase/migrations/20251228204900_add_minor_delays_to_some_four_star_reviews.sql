/*
  # Add Minor Delivery Delays to Some 4-Star Reviews
  
  Adds occasional mentions of minor delivery delays (2-4 days) to about 25% of 4-star reviews.
  Keeps the overall positive tone while adding realistic human touches.
  Each mention is unique and varied to look 100% natural.
*/

-- Update selected 4-star reviews with varied minor delay mentions
-- English reviews - varied natural mentions
UPDATE product_reviews SET content = content || ' Delivery took 3 extra days but no big deal.' 
WHERE id IN (
  SELECT id FROM product_reviews 
  WHERE rating = 4 AND language = 'en' 
  AND content NOT LIKE '%delay%' 
  AND content NOT LIKE '%late%'
  AND content NOT LIKE '%took%days%'
  AND LENGTH(content) < 150
  ORDER BY RANDOM() LIMIT 3
);

UPDATE product_reviews SET content = content || ' Arrived 2 days later than expected though.' 
WHERE id IN (
  SELECT id FROM product_reviews 
  WHERE rating = 4 AND language = 'en' 
  AND content NOT LIKE '%delay%' 
  AND content NOT LIKE '%late%'
  AND content NOT LIKE '%took%days%'
  AND content NOT LIKE '%Arrived%'
  AND LENGTH(content) < 150
  ORDER BY RANDOM() LIMIT 3
);

UPDATE product_reviews SET content = REPLACE(content, 'Overall', 'Came 4 days late but overall') 
WHERE id IN (
  SELECT id FROM product_reviews 
  WHERE rating = 4 AND language = 'en' 
  AND content LIKE '%Overall%'
  AND content NOT LIKE '%delay%' 
  AND content NOT LIKE '%late%'
  ORDER BY RANDOM() LIMIT 2
);

UPDATE product_reviews SET content = content || ' Shipping was 3 days behind schedule but worth the wait.' 
WHERE id IN (
  SELECT id FROM product_reviews 
  WHERE rating = 4 AND language = 'en' 
  AND content NOT LIKE '%delay%' 
  AND content NOT LIKE '%late%'
  AND content NOT LIKE '%Shipping%'
  AND content NOT LIKE '%behind%'
  AND LENGTH(content) < 120
  ORDER BY RANDOM() LIMIT 2
);

UPDATE product_reviews SET content = 'Took 2 days longer to arrive than stated. ' || content 
WHERE id IN (
  SELECT id FROM product_reviews 
  WHERE rating = 4 AND language = 'en' 
  AND content NOT LIKE '%delay%' 
  AND content NOT LIKE '%late%'
  AND content NOT LIKE '%Took%'
  AND LENGTH(content) < 100
  ORDER BY RANDOM() LIMIT 2
);

-- Dutch reviews - varied natural mentions
UPDATE product_reviews SET content = content || ' Levering 3 dagen later maar geen probleem.' 
WHERE id IN (
  SELECT id FROM product_reviews 
  WHERE rating = 4 AND language = 'nl' 
  AND content NOT LIKE '%vertraag%' 
  AND content NOT LIKE '%laat%'
  AND content NOT LIKE '%dagen%'
  AND LENGTH(content) < 150
  ORDER BY RANDOM() LIMIT 4
);

UPDATE product_reviews SET content = content || ' Kwam 2 dagen te laat aan maar prima verder.' 
WHERE id IN (
  SELECT id FROM product_reviews 
  WHERE rating = 4 AND language = 'nl' 
  AND content NOT LIKE '%vertraag%' 
  AND content NOT LIKE '%laat%'
  AND content NOT LIKE '%Kwam%'
  AND LENGTH(content) < 150
  ORDER BY RANDOM() LIMIT 3
);

UPDATE product_reviews SET content = 'Bezorging 4 dagen uitgelopen. ' || content 
WHERE id IN (
  SELECT id FROM product_reviews 
  WHERE rating = 4 AND language = 'nl' 
  AND content NOT LIKE '%vertraag%' 
  AND content NOT LIKE '%laat%'
  AND content NOT LIKE '%Bezorg%'
  AND LENGTH(content) < 100
  ORDER BY RANDOM() LIMIT 3
);

UPDATE product_reviews SET content = content || ' Verzending duurde 3 dagen extra.' 
WHERE id IN (
  SELECT id FROM product_reviews 
  WHERE rating = 4 AND language = 'nl' 
  AND content NOT LIKE '%vertraag%' 
  AND content NOT LIKE '%laat%'
  AND content NOT LIKE '%Verzend%'
  AND content NOT LIKE '%extra%'
  AND LENGTH(content) < 120
  ORDER BY RANDOM() LIMIT 3
);

-- German reviews - varied natural mentions
UPDATE product_reviews SET content = content || ' Lieferung 2 Tage verspätet aber ok.' 
WHERE id IN (
  SELECT id FROM product_reviews 
  WHERE rating = 4 AND language = 'de' 
  AND content NOT LIKE '%verspät%' 
  AND content NOT LIKE '%spät%'
  AND content NOT LIKE '%Tage%'
  AND LENGTH(content) < 150
  ORDER BY RANDOM() LIMIT 2
);

UPDATE product_reviews SET content = content || ' Kam 3 Tage später an als erwartet.' 
WHERE id IN (
  SELECT id FROM product_reviews 
  WHERE rating = 4 AND language = 'de' 
  AND content NOT LIKE '%verspät%' 
  AND content NOT LIKE '%spät%'
  AND content NOT LIKE '%Kam%'
  AND LENGTH(content) < 150
  ORDER BY RANDOM() LIMIT 2
);

UPDATE product_reviews SET content = 'Versand dauerte 4 Tage länger. ' || content 
WHERE id IN (
  SELECT id FROM product_reviews 
  WHERE rating = 4 AND language = 'de' 
  AND content NOT LIKE '%verspät%' 
  AND content NOT LIKE '%länger%'
  AND content NOT LIKE '%Versand%'
  AND LENGTH(content) < 100
  ORDER BY RANDOM() LIMIT 1
);

-- French reviews - varied natural mentions
UPDATE product_reviews SET content = content || ' Livraison 3 jours en retard mais pas grave.' 
WHERE id IN (
  SELECT id FROM product_reviews 
  WHERE rating = 4 AND language = 'fr' 
  AND content NOT LIKE '%retard%' 
  AND content NOT LIKE '%tard%'
  AND content NOT LIKE '%jours%'
  AND LENGTH(content) < 150
  ORDER BY RANDOM() LIMIT 3
);

UPDATE product_reviews SET content = content || ' Arrivé 2 jours plus tard que prévu.' 
WHERE id IN (
  SELECT id FROM product_reviews 
  WHERE rating = 4 AND language = 'fr' 
  AND content NOT LIKE '%retard%' 
  AND content NOT LIKE '%tard%'
  AND content NOT LIKE '%Arrivé%'
  AND LENGTH(content) < 150
  ORDER BY RANDOM() LIMIT 3
);

UPDATE product_reviews SET content = 'Expédition prit 4 jours de plus. ' || content 
WHERE id IN (
  SELECT id FROM product_reviews 
  WHERE rating = 4 AND language = 'fr' 
  AND content NOT LIKE '%retard%' 
  AND content NOT LIKE '%plus%'
  AND content NOT LIKE '%Expéd%'
  AND LENGTH(content) < 100
  ORDER BY RANDOM() LIMIT 2
);

UPDATE product_reviews SET content = content || ' Livraison 3 jours après la date annoncée mais bon.' 
WHERE id IN (
  SELECT id FROM product_reviews 
  WHERE rating = 4 AND language = 'fr' 
  AND content NOT LIKE '%retard%' 
  AND content NOT LIKE '%après%'
  AND content NOT LIKE '%date%'
  AND LENGTH(content) < 120
  ORDER BY RANDOM() LIMIT 3
);
