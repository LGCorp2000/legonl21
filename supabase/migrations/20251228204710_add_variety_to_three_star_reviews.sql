/*
  # Add Natural Variety to 3-Star Reviews
  
  Makes 3-star reviews more varied and human-like by:
  - Using unique content for each review
  - Varying complaint types (delayed delivery, slow support, average quality)
  - Adding natural language variations
  - Making each review sound authentic and different
*/

-- Create a temporary function to assign varied content
DO $$
DECLARE
  review_record RECORD;
  counter INT := 0;
  content_options TEXT[];
BEGIN
  -- Define varied content options for each language
  FOR review_record IN 
    SELECT id, language, created_at 
    FROM product_reviews 
    WHERE rating = 3 
    ORDER BY created_at
  LOOP
    counter := counter + 1;
    
    IF review_record.language = 'en' THEN
      content_options := ARRAY[
        'Its okay, nothing special. Delivery was a bit delayed. Service could be faster.',
        'Decent product but shipping took longer than stated. Support was slow to respond. Average.',
        'Product is fine but delivery was delayed by a week. Expected better service for the price.',
        'Acceptable quality, nothing amazing. Shipping slower than expected. Customer service could improve.',
        'Its alright. Delivery took a while. Support responses were slow. Neither great nor terrible.',
        'Product is ok but delivery was delayed. Service wasnt particularly fast either. Just average.',
        'Decent set, delivery could have been faster. Customer service took time to respond. Its ok.',
        'Quality is acceptable. Shipping was slower than advertised. Support needs to be quicker.',
        'Not bad but not great either. Delivery delayed by a week. Service could definitely improve.',
        'Product is fine. Shipping took longer than expected. Support was slow. Middle of the road.',
        'Pretty average overall. Waited longer than I should have for delivery. Support took days to reply.',
        'Set is decent but delivery service needs work. Took over a week late. Customer service mediocre.',
        'Nothing wrong with it but nothing special. Shipping delay was annoying. Support slow but responsive.',
        'Product meets expectations barely. Delivery was late by several days. Service could be more efficient.',
        'Fair quality for the price. Delivery timing was off. Support answered but took their time.',
        'Its fine I guess. Expected it sooner though. Customer service wasnt very quick to help.',
        'Acceptable but could be better. Shipping took longer than promised. Support needs improvement.'
      ];
    ELSIF review_record.language = 'nl' THEN
      content_options := ARRAY[
        'Prima maar levering duurde langer dan verwacht. Service reageert langzaam. Gemiddeld.',
        'Product is oké, verzending was vertraagd. Support heeft tijd nodig. Redelijk.',
        'Acceptabele kwaliteit. Levering duurde een week langer. Service kan sneller.',
        'Het is ok. Bezorging iets vertraagd. Klantenservice traag met reageren. Gemiddeld.',
        'Product prima maar verzending duurde te lang. Support moet sneller. Redelijk tevreden.',
        'Kwaliteit acceptabel. Levering vertraagd. Service antwoordt traag. Niet geweldig, niet slecht.',
        'Goed genoeg. Bezorging had sneller gekund. Klantenservice reageert langzaam. Ok.',
        'Niks mis mee maar ook niet bijzonder. Verzending vertraagd. Support kan beter.',
        'Product is prima. Levering duurde langer dan aangegeven. Service traag. Gemiddeld.',
        'Acceptabel. Bezorging vertraagd. Klantenservice reageert langzaam. Kan beter voor de prijs.',
        'Best aardig maar levering duurde lang. Support antwoordde uiteindelijk wel. Middelmatig.',
        'Kwaliteit is ok, niets speciaals. Verzendtijd teleurstellend. Service reageert traag.',
        'Voldoet aan verwachtingen maar levering te laat. Support moet sneller reageren.',
        'Product ok maar bezorging duurde te lang. Service kan efficiënter. Redelijk.',
        'Niet slecht maar had sneller verwacht. Klantenservice nam tijd voor reactie. Gemiddeld.',
        'Acceptabele set. Levering later dan beloofd. Support heeft verbetering nodig.',
        'Het is wel goed maar verzending vertraagd. Service reageert langzaam. Kan beter.'
      ];
    ELSIF review_record.language = 'de' THEN
      content_options := ARRAY[
        'Lieferung etwas verzögert aber Produkt ok. Service könnte schneller sein. Durchschnittlich.',
        'Ganz ok, nichts besonderes. Versand war 10 Tage verspätet. Für den Preis erwartet man mehr.',
        'Produkt ist in Ordnung aber Lieferzeit zu lang. Support antwortet langsam. Mittelmäßig.',
        'Akzeptabel aber nichts außergewöhnliches. Versand dauerte länger als angegeben. Geht so.',
        'Qualität ok, Lieferung verzögert. Service braucht Zeit zum Antworten. Durchschnitt.',
        'Ist ganz ok. Versand war langsam, Support auch. Für den Preis könnte es besser sein.',
        'Produkt in Ordnung, Lieferung etwas spät. Kundenservice reagiert langsam. Mittelmäßige Erfahrung.',
        'Nicht schlecht aber auch nicht toll. Lieferung kam zu spät. Service könnte besser sein.',
        'Erfüllt Erwartungen knapp. Versand verspätet. Support braucht Zeit. Durchschnittlich.',
        'Ganz passabel. Lieferung dauerte länger. Kundenservice reagiert träge. Mittelmäßig.',
        'Qualität akzeptabel aber Versand zu langsam. Service muss schneller werden.',
        'Produkt ok, nichts besonderes. Lieferung verzögert. Support langsam aber hilfreich.',
        'Es geht. Versand war nicht pünktlich. Kundenservice könnte effizienter sein.'
      ];
    ELSIF review_record.language = 'fr' THEN
      content_options := ARRAY[
        'Correct sans plus. Livraison un peu retardée. Service pourrait être plus rapide.',
        'Produit acceptable, livraison plus lente que prévu. Support met du temps à répondre. Moyen.',
        'Ça va, rien dexceptionnel. Expédition retardée dune semaine. Service client pourrait saméliorer.',
        'Qualité correcte mais livraison trop longue. Support lent à répondre. Dans la moyenne.',
        'Acceptable. Livraison a pris du temps. Réponses du service lentes. Ni bon ni mauvais.',
        'Produit ok mais expédition retardée. Service pas très rapide non plus. Passable.',
        'Bien mais livraison pourrait être plus rapide. Service client met du temps. Correct.',
        'Qualité acceptable. Livraison plus lente quannoncé. Support doit être plus réactif.',
        'Pas mal mais pas génial. Livraison retardée. Service à améliorer. Dans la moyenne.',
        'Produit correct. Expédition plus longue que prévu. Support lent. Moyen.',
        'Rien de spécial. Délai de livraison décevant. Service client pourrait être plus rapide.',
        'Qualité convenable mais livraison tardive. Support met du temps pour répondre. Moyen.',
        'Cest passable. Expédition trop lente. Service client doit améliorer temps de réponse.',
        'Produit acceptable mais délai livraison problématique. Support lent. Dans la moyenne.',
        'Correct sans plus. Livraison en retard. Service pourrait être plus efficace.',
        'Bien mais attendu mieux. Livraison retardée. Support pas très rapide. Moyen.',
        'Qualité ok, livraison lente. Service client lent à réagir. Acceptable.'
      ];
    ELSE
      -- Spanish or other languages
      content_options := ARRAY[
        'Está bien pero nada especial. Entrega retrasada. Servicio podría ser más rápido.',
        'Producto aceptable, envío más lento de lo esperado. Soporte tarda en responder. Regular.',
        'Calidad correcta pero entrega tardó mucho. Soporte lento. En la media.',
        'Aceptable. Entrega demoró. Respuestas del servicio lentas. Ni bueno ni malo.',
        'Producto ok pero envío retrasado. Servicio no muy rápido tampoco. Pasable.',
        'Bien pero entrega podría ser más rápida. Servicio al cliente tarda. Correcto.',
        'Calidad aceptable. Envío más lento de lo anunciado. Soporte debe ser más rápido.',
        'No está mal pero no es genial. Entrega retrasada. Servicio a mejorar. En la media.',
        'Producto correcto. Envío más largo de lo previsto. Soporte lento. Regular.'
      ];
    END IF;
    
    -- Assign content based on counter modulo array length
    UPDATE product_reviews 
    SET content = content_options[(counter % array_length(content_options, 1)) + 1]
    WHERE id = review_record.id;
  END LOOP;
END $$;
