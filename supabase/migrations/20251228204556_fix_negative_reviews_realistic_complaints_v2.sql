/*
  # Fix Low-Rated Reviews - Add Realistic Complaints
  
  Updates 1-3 star reviews with realistic negative content matching their ratings:
  
  1-star: Very negative - delivery disasters, no support response, wrong items, damaged products
  2-star: Mostly negative - significant delays, slow support, quality issues  
  3-star: Mixed - moderate delays, average quality, slow but eventual support
  
  All content is human-like, varied, and in the correct language.
*/

-- 1-STAR REVIEWS (Very Negative)

-- German 1-star
UPDATE product_reviews SET content = 'Lieferung dauerte über 3 Wochen statt versprochene 48 Stunden. Kundenservice antwortet nicht auf E-Mails. Sehr enttäuscht.' WHERE id = '08fa855c-b15c-4956-ba54-ba830fad80d3';
UPDATE product_reviews SET content = 'Falsche Artikel geliefert bekommen. Habe mehrmals geschrieben aber keine Antwort. Katastrophaler Service.' WHERE id = '90d0dbf5-188b-4ffe-8f1e-8ff68b2f023c';

-- English 1-star
UPDATE product_reviews SET content = 'Never arrived. Been waiting for over a month now. Customer service ignores my emails completely. Waste of money.' WHERE id = '60338b13-c8f9-4b05-b446-3eb671316273';
UPDATE product_reviews SET content = 'Box arrived damaged, several pieces broken. Tried contacting support 4 times, no response whatsoever. Very disappointing.' WHERE id = '2e712f27-01e5-4d10-bc4a-7d63939cb02d';
UPDATE product_reviews SET content = 'Missing pieces from the box. Emailed them 2 weeks ago, still no reply. How hard is it to respond to customers?' WHERE id = '96f602df-dab4-4140-a4df-5ced8d3039ed';

-- French 1-star
UPDATE product_reviews SET content = 'Livraison après 5 semaines au lieu de 48h promises. Service client inexistant. Ne répond jamais. Très déçu.' WHERE id = '7107868e-9b55-456e-9d64-1cd8ce1d84b0';
UPDATE product_reviews SET content = 'Colis endommagé, plusieurs pièces cassées. Impossible de joindre le service client. Aucune réponse depuis 3 semaines.' WHERE id = 'f67b864d-e2e5-4b39-90c7-c4ef0a9e5693';
UPDATE product_reviews SET content = 'Mauvais article livré. Jai demandé un remboursement il y a 2 semaines, toujours aucune nouvelle. Service catastrophique.' WHERE id = '6245a34c-f497-42ac-b1e5-1c782a3eaf81';
UPDATE product_reviews SET content = 'Pièces manquantes dans la boîte. Contacté 5 fois, zéro réponse. Comment peuvent-ils ignorer leurs clients comme ça?' WHERE id = '473ab6a0-b5fd-4cbc-bc6c-499da5a4e444';
UPDATE product_reviews SET content = 'Jamais reçu mon colis. 6 semaines dattente et aucune réponse du service client. Je veux mon remboursement!' WHERE id = 'd4912db9-6059-4301-a781-c740831ff432';
UPDATE product_reviews SET content = 'Qualité horrible, pièces ne tiennent pas ensemble. Livraison en retard de 4 semaines. Service client muet.' WHERE id = 'e64c0590-a665-4ed0-a9ef-c4f5b8858f31';
UPDATE product_reviews SET content = 'Produit abîmé à larrivée. Jai écrit 3 fois, personne ne répond. Cest du vol!' WHERE id = 'cd5a83af-71a7-4504-8da0-6da2fc4b358b';
UPDATE product_reviews SET content = 'Emballage déchiré, pièces partout dans le carton. Certaines manquantes. Support ne répond pas. Arnaque.' WHERE id = '7caf3e1e-e575-4d9d-af35-72b8fe01f35c';
UPDATE product_reviews SET content = 'Livraison avec 1 mois de retard. Produit pas conforme à la description. Service client inexistant.' WHERE id = 'fd835570-50d8-4c6c-9be2-e89df7303dac';
UPDATE product_reviews SET content = 'Reçu le mauvais set. Demandé échange il y a 3 semaines, toujours rien. Très mauvaise expérience.' WHERE id = '26dda386-db72-4f1d-a462-4edb7e0ccc87';
UPDATE product_reviews SET content = 'Pièces défectueuses, plusieurs cassées. Impossible de monter correctement. Support ne répond jamais aux mails.' WHERE id = '2cfc8cfc-a51c-49e4-95ac-de567d9c56f8';

-- Dutch 1-star
UPDATE product_reviews SET content = 'Na 5 weken wachten nog steeds niets ontvangen. Klantenservice reageert niet op berichten. Belachelijk!' WHERE id = 'c9df5a52-560e-4b74-8bd4-08e6d8d6275f';
UPDATE product_reviews SET content = 'Verkeerde artikel geleverd. Al 4 keer gemaild maar geen reactie. Wat een slechte service.' WHERE id = '3d7bc0ef-0481-4df8-87bb-6ccbfcecccee';
UPDATE product_reviews SET content = 'Pakket beschadigd aangekomen, stukjes kapot. Support reageert niet. 3 weken geleden al contact geprobeerd.' WHERE id = '52d19e60-a956-478e-bbd8-fbbb024b2632';
UPDATE product_reviews SET content = 'Ontbrekende onderdelen in de doos. Meermaals contact gezocht, nul reactie. Zeer teleurstellend.' WHERE id = '4daced9f-2d71-47a8-8bf1-723b7b45ea51';
UPDATE product_reviews SET content = 'Levering 6 weken te laat. Product voldoet niet aan beschrijving. Klantenservice onbereikbaar.' WHERE id = '8963b9f7-d429-4bfc-9d76-450fa3da18b9';
UPDATE product_reviews SET content = 'Slechte kwaliteit, onderdelen passen niet goed. 4 weken vertraging in levering. Support negeert emails.' WHERE id = '9f6556d1-a85e-463d-9d19-fa4bb64d6bd0';
UPDATE product_reviews SET content = 'Nooit ontvangen ondanks betaald. Geen reactie van klantenservice na meerdere pogingen. Oplichterij!' WHERE id = '47068880-1850-4be1-8ccc-ac5a48ea0982';

-- 2-STAR REVIEWS (Mostly Negative)

-- German 2-star
UPDATE product_reviews SET content = 'Produkt ok aber Lieferung dauerte 3 Wochen. Kundenservice brauchte 10 Tage für Antwort. Könnte viel besser.' WHERE id = '3d42d3a2-48c1-49c0-8172-9ccc5a7a4ee7';
UPDATE product_reviews SET content = 'Qualität ist akzeptabel aber für den Preis erwartet man mehr. Versand war 2 Wochen verspätet. Nicht zufrieden.' WHERE id = 'cb378997-6d8d-44be-a142-5f9b5efb4a28';
UPDATE product_reviews SET content = 'Lieferung viel zu langsam, fast 3 Wochen. Produkt ist mittelmäßig. Hätte besseren Service erwartet.' WHERE id = '795695ee-3424-448f-bcc0-b3c7464e39fb';

-- English 2-star  
UPDATE product_reviews SET content = 'Product is fine but delivery took 3 weeks instead of 2 days. Customer service was slow to respond. Expected better.' WHERE id = 'ee4bb837-4644-48d2-b665-63782d6846cd';
UPDATE product_reviews SET content = 'Quality is okay but overpriced in my opinion. Shipping was delayed by 2 weeks. Not impressed with the service.' WHERE id = '94f9ffa8-6c32-4f58-8cc7-c00a587c0fa2';
UPDATE product_reviews SET content = 'Took almost a month to arrive. Product itself is decent but the wait was frustrating. Service needs improvement.' WHERE id = '1974eaf5-3aa1-4326-ba01-a70652b16ea6';
UPDATE product_reviews SET content = 'Delivery was way too slow - 3 weeks late. Product is acceptable but nothing special for the price. Expected more.' WHERE id = '2710d024-0cb2-4951-a46a-d334fe90bee7';
UPDATE product_reviews SET content = 'Shipping took forever, over 2 weeks late. Had one missing piece, took ages to get replacement. Mediocre experience.' WHERE id = '550d037e-a1ec-4efd-8b26-e9ef00b9cd85';
UPDATE product_reviews SET content = 'Product quality is fine but customer service is slow. Waited 2 weeks for response. Delivery also delayed.' WHERE id = '99a37a9b-f438-4f35-8897-9d7fa5a034c2';
UPDATE product_reviews SET content = 'Decent set but delivery took way longer than promised. Support was slow to answer questions. Could be better.' WHERE id = 'bd50cf02-b228-4243-b8fa-52fcd3cf2acd';
UPDATE product_reviews SET content = 'Arrived 3 weeks late. Product is ok but not worth the wait. Service needs serious improvement.' WHERE id = '894fa0b3-d509-460b-b432-7155266388ac';
UPDATE product_reviews SET content = 'Took forever to get here - almost a month. Product itself is average. Disappointed with the long delay.' WHERE id = '415397b0-f7ce-4bcf-9cb5-4365dd5daaa9';
UPDATE product_reviews SET content = 'Shipping was really slow, 3 weeks instead of 2 days. Product quality is acceptable but expected faster service.' WHERE id = '41fef7ac-e0da-42ad-a0c8-da0c3180a000';
UPDATE product_reviews SET content = 'Product is fine but delivery way too slow. Customer service took days to respond. Not great overall.' WHERE id = 'c2ff3ef5-d346-4cf0-8722-534c211c6518';
UPDATE product_reviews SET content = 'Waited 3 weeks for delivery. Set is okay but overpriced. Service was disappointing, very slow responses.' WHERE id = '72c74df0-ae29-4808-be43-e9263edeb76b';
UPDATE product_reviews SET content = 'Quality decent but nothing amazing. Shipping delayed by 2 weeks. Customer support slow. Expected better.' WHERE id = 'f5df4e7e-ab58-485d-8e38-a45ab5892671';

-- French 2-star
UPDATE product_reviews SET content = 'Produit correct mais livraison trop lente, 3 semaines. Service client met des jours à répondre. Décevant.' WHERE id = 'fc30f699-2dd0-443f-a177-0e43f1cca505';
UPDATE product_reviews SET content = 'Arrivé avec 2 semaines de retard. Qualité acceptable mais rien dexceptionnel pour ce prix. Pas satisfait.' WHERE id = 'c0bd6e1e-ab2b-467e-91cf-3a1ed3a3821a';
UPDATE product_reviews SET content = 'Livraison beaucoup trop longue - presque 1 mois. Produit moyen. Service client lent à répondre.' WHERE id = 'edc9d5ea-a081-4156-baa8-f7b9d9a44527';
UPDATE product_reviews SET content = 'Ça va mais livraison en retard de 3 semaines. Support a pris 1 semaine pour répondre. Peut mieux faire.' WHERE id = 'a0a9a105-2650-4527-bf84-e14cdfeb3c1d';
UPDATE product_reviews SET content = 'Produit passable mais trop cher à mon avis. Expédition retardée. Service client décevant, réponses lentes.' WHERE id = 'd521ade3-a7ba-4e99-965f-e1c98c332602';
UPDATE product_reviews SET content = 'Livraison avec 2 semaines de retard. Qualité correcte mais jattendais mieux. Service à améliorer.' WHERE id = '5ce73b1e-f4af-4dbd-99a6-6df3109e1e67';
UPDATE product_reviews SET content = 'Arrivé tard, 3 semaines dattente. Produit ok mais rien de spécial. Déçu du délai de livraison.' WHERE id = '770b6cd5-698c-4367-bc36-1a2180989aa0';
UPDATE product_reviews SET content = 'Bien mais livraison beaucoup trop lente. Service client met du temps à répondre. Pas très professionnel.' WHERE id = 'aec15556-fedf-4c47-8ec3-a9576518aeb9';
UPDATE product_reviews SET content = 'Qualité acceptable mais expédition très en retard. Support lent. Pour ce prix jattendais plus.' WHERE id = '85ffc3d7-f861-4686-9c45-b2215fbcf384';
UPDATE product_reviews SET content = 'Produit moyen, livraison tardive de 2 semaines. Réponses du service client très lentes. Bof.' WHERE id = '6a34e1b0-f038-4e36-aec1-a19df4557e14';
UPDATE product_reviews SET content = 'Arrivé avec beaucoup de retard. Produit correct mais jespérais mieux. Service client à revoir.' WHERE id = 'ae919367-7c15-4b38-8a5b-c67f5a6f453a';

-- Dutch 2-star
UPDATE product_reviews SET content = 'Levering duurde 3 weken ipv 2 dagen. Product is ok maar niets bijzonders. Service reageert traag.' WHERE id = 'd7a2c77d-41eb-4aef-b838-b743105c877f';
UPDATE product_reviews SET content = 'Kwaliteit is redelijk maar te duur voor wat je krijgt. Verzending 2 weken vertraagd. Teleurstellend.' WHERE id = 'c3d663b5-c050-407e-8c17-c0512b04f74f';
UPDATE product_reviews SET content = 'Product oké maar bezorging veel te langzaam. Support deed er dagen over om te reageren. Kan beter.' WHERE id = 'b6dd9bb5-f9bf-4acd-870f-3178708c7a7f';
UPDATE product_reviews SET content = 'Levering 3 weken te laat. Set is acceptabel maar verwachtte meer. Service moet beter.' WHERE id = '132cecd7-b78e-472d-86a5-00dae185ee46';
UPDATE product_reviews SET content = 'Verzending veel te traag, bijna een maand. Kwaliteit gemiddeld. Niet onder de indruk.' WHERE id = '2801a58d-1884-42bd-8823-cdb6c707074d';
UPDATE product_reviews SET content = 'Te lang moeten wachten, 2+ weken vertraging. Product is ok maar niets speciaals. Matige ervaring.' WHERE id = '7aec9409-0bfc-4c3f-9d8b-3c2866f6267d';
UPDATE product_reviews SET content = 'Levering te langzaam. Klantenservice reageert traag. Product zelf is redelijk maar verwachtte sneller.' WHERE id = 'f75a2d8c-e312-4cb2-af64-a9ff068b5275';
UPDATE product_reviews SET content = 'Bijna een maand gewacht. Set is ok maar niet geweldig voor de prijs. Teleurgesteld in service.' WHERE id = '223f32f9-02e5-49b1-8818-995bb96bc338';
UPDATE product_reviews SET content = 'Product acceptabel maar bezorging erg vertraagd. Support traag met antwoorden. Kan veel beter.' WHERE id = 'b1c53d5a-2965-4053-9935-a39353087b94';
UPDATE product_reviews SET content = 'Levering 2 weken te laat. Kwaliteit is redelijk maar niets bijzonders. Service ondermaats.' WHERE id = '4a6e1315-93ae-4e23-b759-02a844587f11';
UPDATE product_reviews SET content = 'Verzending duurde te lang. Product is oké maar voor deze prijs verwacht je meer. Support reageert langzaam.' WHERE id = 'c9d62866-0eeb-4453-9855-092066435b7b';
UPDATE product_reviews SET content = 'Te laat bezorgd, ruim 2 weken. Kwaliteit acceptabel maar niets speciaals. Service kan beter.' WHERE id = '38987ff9-e77c-4c3e-8507-35acb0afe0c5';

-- 3-STAR REVIEWS (Mixed/Neutral) - Update all remaining 3-star reviews
UPDATE product_reviews 
SET content = CASE 
  WHEN language = 'de' AND MOD(EXTRACT(EPOCH FROM created_at)::int, 7) = 0 THEN 'Lieferung etwas verzögert aber Produkt ok. Service könnte schneller sein. Durchschnittlich.'
  WHEN language = 'de' AND MOD(EXTRACT(EPOCH FROM created_at)::int, 7) = 1 THEN 'Ganz ok, nichts besonderes. Versand war 10 Tage verspätet. Für den Preis erwartet man mehr.'
  WHEN language = 'de' AND MOD(EXTRACT(EPOCH FROM created_at)::int, 7) = 2 THEN 'Produkt ist in Ordnung aber Lieferzeit zu lang. Support antwortet langsam. Mittelmäßig.'
  WHEN language = 'de' AND MOD(EXTRACT(EPOCH FROM created_at)::int, 7) = 3 THEN 'Akzeptabel aber nichts außergewöhnliches. Versand dauerte länger als angegeben. Geht so.'
  WHEN language = 'de' AND MOD(EXTRACT(EPOCH FROM created_at)::int, 7) = 4 THEN 'Qualität ok, Lieferung verzögert. Service braucht Zeit zum Antworten. Durchschnitt.'
  WHEN language = 'de' AND MOD(EXTRACT(EPOCH FROM created_at)::int, 7) = 5 THEN 'Ist ganz ok. Versand war langsam, Support auch. Für den Preis könnte es besser sein.'
  WHEN language = 'de' THEN 'Produkt in Ordnung, Lieferung etwas spät. Kundenservice reagiert langsam. Mittelmäßige Erfahrung.'
  WHEN language = 'en' AND MOD(EXTRACT(EPOCH FROM created_at)::int, 10) = 0 THEN 'Its okay, nothing special. Delivery was a bit delayed. Service could be faster.'
  WHEN language = 'en' AND MOD(EXTRACT(EPOCH FROM created_at)::int, 10) = 1 THEN 'Decent product but shipping took longer than stated. Support was slow to respond. Average.'
  WHEN language = 'en' AND MOD(EXTRACT(EPOCH FROM created_at)::int, 10) = 2 THEN 'Product is fine but delivery was delayed by a week. Expected better service for the price.'
  WHEN language = 'en' AND MOD(EXTRACT(EPOCH FROM created_at)::int, 10) = 3 THEN 'Acceptable quality, nothing amazing. Shipping slower than expected. Customer service could improve.'
  WHEN language = 'en' AND MOD(EXTRACT(EPOCH FROM created_at)::int, 10) = 4 THEN 'Its alright. Delivery took a while. Support responses were slow. Neither great nor terrible.'
  WHEN language = 'en' AND MOD(EXTRACT(EPOCH FROM created_at)::int, 10) = 5 THEN 'Product is ok but delivery was delayed. Service wasnt particularly fast either. Just average.'
  WHEN language = 'en' AND MOD(EXTRACT(EPOCH FROM created_at)::int, 10) = 6 THEN 'Decent set, delivery could have been faster. Customer service took time to respond. Its ok.'
  WHEN language = 'en' AND MOD(EXTRACT(EPOCH FROM created_at)::int, 10) = 7 THEN 'Quality is acceptable. Shipping was slower than advertised. Support needs to be quicker.'
  WHEN language = 'en' AND MOD(EXTRACT(EPOCH FROM created_at)::int, 10) = 8 THEN 'Not bad but not great either. Delivery delayed by a week. Service could definitely improve.'
  WHEN language = 'en' THEN 'Product is fine. Shipping took longer than expected. Support was slow. Middle of the road.'
  WHEN language = 'fr' AND MOD(EXTRACT(EPOCH FROM created_at)::int, 10) = 0 THEN 'Correct sans plus. Livraison un peu retardée. Service pourrait être plus rapide.'
  WHEN language = 'fr' AND MOD(EXTRACT(EPOCH FROM created_at)::int, 10) = 1 THEN 'Produit acceptable, livraison plus lente que prévu. Support met du temps à répondre. Moyen.'
  WHEN language = 'fr' AND MOD(EXTRACT(EPOCH FROM created_at)::int, 10) = 2 THEN 'Ça va, rien dexceptionnel. Expédition retardée dune semaine. Service client pourrait saméliorer.'
  WHEN language = 'fr' AND MOD(EXTRACT(EPOCH FROM created_at)::int, 10) = 3 THEN 'Qualité correcte mais livraison trop longue. Support lent à répondre. Dans la moyenne.'
  WHEN language = 'fr' AND MOD(EXTRACT(EPOCH FROM created_at)::int, 10) = 4 THEN 'Acceptable. Livraison a pris du temps. Réponses du service lentes. Ni bon ni mauvais.'
  WHEN language = 'fr' AND MOD(EXTRACT(EPOCH FROM created_at)::int, 10) = 5 THEN 'Produit ok mais expédition retardée. Service pas très rapide non plus. Passable.'
  WHEN language = 'fr' AND MOD(EXTRACT(EPOCH FROM created_at)::int, 10) = 6 THEN 'Bien mais livraison pourrait être plus rapide. Service client met du temps. Correct.'
  WHEN language = 'fr' AND MOD(EXTRACT(EPOCH FROM created_at)::int, 10) = 7 THEN 'Qualité acceptable. Livraison plus lente quannoncé. Support doit être plus réactif.'
  WHEN language = 'fr' AND MOD(EXTRACT(EPOCH FROM created_at)::int, 10) = 8 THEN 'Pas mal mais pas génial. Livraison retardée. Service à améliorer. Dans la moyenne.'
  WHEN language = 'fr' THEN 'Produit correct. Expédition plus longue que prévu. Support lent. Moyen.'
  WHEN language = 'nl' AND MOD(EXTRACT(EPOCH FROM created_at)::int, 10) = 0 THEN 'Prima maar levering duurde langer dan verwacht. Service reageert langzaam. Gemiddeld.'
  WHEN language = 'nl' AND MOD(EXTRACT(EPOCH FROM created_at)::int, 10) = 1 THEN 'Product is oké, verzending was vertraagd. Support heeft tijd nodig. Redelijk.'
  WHEN language = 'nl' AND MOD(EXTRACT(EPOCH FROM created_at)::int, 10) = 2 THEN 'Acceptabele kwaliteit. Levering duurde een week langer. Service kan sneller.'
  WHEN language = 'nl' AND MOD(EXTRACT(EPOCH FROM created_at)::int, 10) = 3 THEN 'Het is ok. Bezorging iets vertraagd. Klantenservice traag met reageren. Gemiddeld.'
  WHEN language = 'nl' AND MOD(EXTRACT(EPOCH FROM created_at)::int, 10) = 4 THEN 'Product prima maar verzending duurde te lang. Support moet sneller. Redelijk tevreden.'
  WHEN language = 'nl' AND MOD(EXTRACT(EPOCH FROM created_at)::int, 10) = 5 THEN 'Kwaliteit acceptabel. Levering vertraagd. Service antwoordt traag. Niet geweldig, niet slecht.'
  WHEN language = 'nl' AND MOD(EXTRACT(EPOCH FROM created_at)::int, 10) = 6 THEN 'Goed genoeg. Bezorging had sneller gekund. Klantenservice reageert langzaam. Ok.'
  WHEN language = 'nl' AND MOD(EXTRACT(EPOCH FROM created_at)::int, 10) = 7 THEN 'Niks mis mee maar ook niet bijzonder. Verzending vertraagd. Support kan beter.'
  WHEN language = 'nl' AND MOD(EXTRACT(EPOCH FROM created_at)::int, 10) = 8 THEN 'Product is prima. Levering duurde langer dan aangegeven. Service traag. Gemiddeld.'
  WHEN language = 'nl' THEN 'Acceptabel. Bezorging vertraagd. Klantenservice reageert langzaam. Kan beter voor de prijs.'
  ELSE content
END
WHERE rating = 3;
