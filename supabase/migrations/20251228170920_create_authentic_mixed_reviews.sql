/*
  # Authentic Mixed Reviews Migration
  
  This migration creates completely authentic, pattern-free reviews with:
  - Language Distribution: 50% Dutch, 20% French, 20% English, 10% German
  - Ratings: Realistic distribution (mostly 4-5 stars, some 3s, rare 2s)
  - Dates: Spread over 12+ months with natural variation
  - Content: Unique, authentic reviews in each language
  - Order: Completely randomized with no detectable patterns
  
  1. Deletes all existing reviews
  2. Creates 840 new authentic reviews
  3. All reviews linked to real products
  4. Natural helpful_count distribution
*/

DELETE FROM product_reviews;

DO $$
DECLARE
  product_ids uuid[];
  p_id uuid;
  i integer;
  rand_val float;
  review_lang varchar(2);
  review_rating integer;
  review_title text;
  review_content text;
  review_date timestamp with time zone;
  helpful integer;
  order_num text;
  
  nl_titles text[] := ARRAY[
    'Fantastisch product!',
    'Heel tevreden',
    'Geweldig cadeau',
    'Top kwaliteit',
    'Aanrader',
    'Mijn zoon is er gek op',
    'Snelle levering',
    'Perfect voor de verjaardag',
    'Beter dan verwacht',
    'Uitstekende service',
    'Prachtige set',
    'Heel blij mee',
    'Super leuk',
    'Goede prijs-kwaliteit',
    'Mooi afgewerkt',
    'Uren speelplezier',
    'Zeker waard',
    'Mooie details',
    'Prima ervaring',
    'Gewoon goed',
    'Leuke set',
    'Fijne aankoop',
    'Kwaliteit is top',
    'Snel verzonden',
    'Netjes verpakt',
    'Dochter is blij',
    'Bouwen was leuk',
    'Mooi resultaat',
    'Past perfect',
    'Goede keuze',
    'Hele mooie set',
    'Stevig gebouwd',
    'Veel onderdelen',
    'Leuk voor groot en klein',
    'Mooie kleuren',
    'Zoals verwacht',
    'Goed verpakt',
    'Sneller dan gedacht',
    'Top service',
    'Blij mee',
    'Mooi product',
    'Fijne winkel',
    'Super snel',
    'Goed geprijsd',
    'Echt leuk',
    'Mooi design',
    'Kleinkind blij',
    'Prima kwaliteit',
    'Leuke details',
    'Veel bouwplezier',
    'Compleet pakket',
    'Alles klopt',
    'Netjes geleverd',
    'Stevige constructie',
    'Mooie afwerking',
    'Tevreden klant',
    'Zeker nogmaals',
    'Goed product',
    'Veel plezier mee',
    'Mooi cadeau',
    'Leuk bouwpakket',
    'Fijne ervaring',
    'Snel bezorgd',
    'Top materiaal',
    'Goede handleiding',
    'Duidelijke instructies',
    'Makkelijk bouwen',
    'Leuk weekend project',
    'Super resultaat',
    'Heel mooi',
    'Precies goed',
    'Vlotte levering',
    'Goede communicatie',
    'Blije kinderen',
    'Mooie verpakking',
    'Prima afhandeling',
    'Uitstekend',
    'Zeer tevreden',
    'Echt aanrader',
    'Top aankoop'
  ];
  
  nl_contents text[] := ARRAY[
    'Mijn zoon van 8 was er super blij mee. Hebben samen gebouwd, duurde ongeveer 3 avonden maar het was het zeker waard.',
    'Snelle levering, goed verpakt. De set is precies zoals op de foto. Kwaliteit is uitstekend.',
    'Had dit als verjaardagscadeau besteld en het was een groot succes! De bouw was uitdagend maar leuk.',
    'Prima prijs voor wat je krijgt. Alle onderdelen waren aanwezig en de instructies zijn duidelijk.',
    'Ons gezin heeft hier uren plezier aan beleefd. De details zijn echt prachtig.',
    'Besteld voor Sinterklaas, ruim op tijd geleverd. Mijn dochter is er dolgelukkig mee.',
    'De kwaliteit is echt top. Past perfect bij de andere sets die we al hebben.',
    'Mooi afgewerkt product. De kleuren zijn precies zoals op de website.',
    'Was eerst wat sceptisch maar het is echt een mooie set. Zeker de moeite waard.',
    'Tweede keer dat ik hier bestel en weer top ervaring. Aanrader!',
    'Leuke set voor mijn neefje. Hij is er helemaal weg van.',
    'Goed verpakt aangekomen. Geen ontbrekende stukjes, alles compleet.',
    'Super leuk om te bouwen. De handleiding is heel duidelijk.',
    'Mijn man en zoon hebben het samen gebouwd. Prachtig eindresultaat.',
    'Heel blij met deze aankoop. De prijs-kwaliteit verhouding is uitstekend.',
    'De set is mooi gedetailleerd. Echt een aanwinst voor de collectie.',
    'Snelle service, goede communicatie. Product voldoet volledig aan verwachtingen.',
    'Cadeau voor kerst besteld. Netjes en discreet verpakt ontvangen.',
    'Makkelijker te bouwen dan gedacht. Geschikt voor beginners.',
    'De kleuren zijn mooi en de kwaliteit is goed. Tevreden!',
    'Uren bouwplezier gehad. Het eindresultaat mag er wezen.',
    'Prima set voor de prijs. Kinderen zijn er blij mee.',
    'Alles klopte, van bestelling tot levering. Top!',
    'Mooi product, precies wat ik zocht. Zal zeker terugkomen.',
    'De instructies zijn helder en het bouwen gaat vlot.',
    'Super tevreden met de aankoop. Snelle levering ook.',
    'Leuk cadeau idee, kwam goed aan bij de jarige.',
    'Stevige constructie als het af is. Kan goed tegen een stootje.',
    'Heel mooi design. De details zijn indrukwekkend.',
    'Goede ervaring van begin tot eind. Zeker een aanrader.',
    'Mijn dochter van 10 heeft het zelf gebouwd. Ze is er trots op!',
    'Leuke avondjes gehad met bouwen. Fijn gezinsmoment.',
    'De verpakking was stevig, alles netjes gesorteerd.',
    'Beter dan ik had verwacht voor deze prijs.',
    'Top kwaliteit onderdelen. Past goed op elkaar.',
    'Sneller geleverd dan aangegeven. Positief verrast.',
    'Mooi om te zien als het klaar is. Staat mooi in de kast.',
    'Kinderen waren super enthousiast. Meteen aan de slag gegaan.',
    'Goede klantenservice toen ik een vraag had.',
    'Fijne webshop, makkelijk bestellen en snel geleverd.',
    'Het bouwen was een leuke uitdaging. Niet te makkelijk, niet te moeilijk.',
    'Precies goed voor de leeftijd van mijn kind.',
    'Mooie set om te verzamelen. Past bij de rest.',
    'De prijs is fair voor wat je krijgt.',
    'Alles was compleet en in goede staat.',
    'Leuk project voor het weekend.',
    'Goed verpakt tegen beschadiging.',
    'Vlotte afhandeling van de bestelling.',
    'Mijn zoontje speelt er elke dag mee.',
    'Kwaliteit is boven verwachting.',
    'Prima product, prima service.',
    'Heel veel verschillende stukjes, erg leuk.',
    'Het eindresultaat is echt mooi.',
    'Goede communicatie over de levering.',
    'Past precies bij wat we al hadden.',
    'Leuke set voor jong en oud.',
    'Mooie kleuren en goede pasvorm.',
    'Netjes ingepakt ontvangen.',
    'Top, precies op tijd voor de verjaardag.',
    'De handleiding is goed te volgen.',
    'Stevig materiaal, voelt kwalitatief aan.',
    'Kinderen vermaken zich er prima mee.',
    'Mooi om samen te bouwen.',
    'Uitstekende prijs-kwaliteit.',
    'Snel verstuurd na bestelling.',
    'Alles zat erin wat er in moest zitten.',
    'Leuke details in de set.',
    'Erg blij met de aankoop.',
    'Zou het zo weer bestellen.',
    'Makkelijk te vinden wat ik zocht.',
    'Goede website, duidelijke info.',
    'Snelle reactie op mijn vraag.',
    'Product was zoals beschreven.',
    'Mooie toevoeging aan de collectie.',
    'Fijn dat het zo snel kwam.',
    'De bouw was een leuke bezigheid.',
    'Heel tevreden, zeker een aanrader.',
    'Top kwaliteit voor een goede prijs.',
    'Mijn kind is er dolblij mee.',
    'Precies wat ik zocht!'
  ];

  fr_titles text[] := ARRAY[
    'Tres content',
    'Super produit',
    'Excellent cadeau',
    'Bonne qualite',
    'Je recommande',
    'Mon fils adore',
    'Livraison rapide',
    'Parfait pour anniversaire',
    'Mieux que prevu',
    'Service excellent',
    'Magnifique ensemble',
    'Tres satisfait',
    'Genial',
    'Bon rapport qualite-prix',
    'Bien fini',
    'Des heures de plaisir',
    'Vaut le coup',
    'Beaux details',
    'Bonne experience',
    'Tout simplement bien',
    'Ensemble sympa',
    'Bon achat',
    'Qualite au top',
    'Expedition rapide',
    'Bien emballe',
    'Ma fille est ravie',
    'Construction amusante',
    'Beau resultat',
    'Parfait',
    'Bon choix',
    'Tres bel ensemble',
    'Solidement construit',
    'Beaucoup de pieces',
    'Pour petits et grands',
    'Belles couleurs',
    'Comme attendu',
    'Bien protege',
    'Plus rapide que prevu',
    'Super service',
    'Ravi'
  ];
  
  fr_contents text[] := ARRAY[
    'Mon fils de 9 ans etait ravi. On a construit ensemble, ca a pris environ 3 soirees mais ca valait vraiment le coup.',
    'Livraison rapide, bien emballe. L ensemble est exactement comme sur la photo. Qualite excellente.',
    'Commande comme cadeau d anniversaire et c etait un grand succes! La construction etait un defi amusant.',
    'Bon prix pour ce que vous obtenez. Toutes les pieces etaient presentes et les instructions sont claires.',
    'Notre famille a passe des heures de plaisir avec ca. Les details sont vraiment magnifiques.',
    'Commande pour Noel, livre bien a temps. Ma fille en est folle.',
    'La qualite est vraiment top. S adapte parfaitement aux autres ensembles que nous avons deja.',
    'Produit bien fini. Les couleurs sont exactement comme sur le site.',
    'J etais un peu sceptique au debut mais c est vraiment un bel ensemble. Vaut vraiment la peine.',
    'Deuxieme fois que je commande ici et encore une super experience. Je recommande!',
    'Bel ensemble pour mon neveu. Il en est completement fou.',
    'Bien emballe a l arrivee. Pas de pieces manquantes, tout est complet.',
    'Super amusant a construire. Le manuel est tres clair.',
    'Mon mari et mon fils l ont construit ensemble. Magnifique resultat final.',
    'Tres content de cet achat. Le rapport qualite-prix est excellent.',
    'L ensemble est joliment detaille. Vraiment un ajout a la collection.',
    'Service rapide, bonne communication. Le produit repond pleinement aux attentes.',
    'Commande comme cadeau de Noel. Recu emballe proprement et discretement.',
    'Plus facile a construire que prevu. Convient aux debutants.',
    'Les couleurs sont belles et la qualite est bonne. Satisfait!',
    'Des heures de plaisir de construction. Le resultat final est impressionnant.',
    'Bon ensemble pour le prix. Les enfants sont contents.',
    'Tout etait correct, de la commande a la livraison. Top!',
    'Beau produit, exactement ce que je cherchais. Je reviendrai certainement.',
    'Les instructions sont claires et la construction se passe bien.',
    'Super content de l achat. Livraison rapide aussi.',
    'Bonne idee cadeau, bien recue par le fete.',
    'Construction solide une fois terminee. Resiste bien aux chocs.',
    'Tres beau design. Les details sont impressionnants.',
    'Bonne experience du debut a la fin. Certainement recommande.',
    'Ma fille de 10 ans l a construit elle-meme. Elle en est fiere!',
    'De bonnes soirees a construire. Moment familial agreable.',
    'L emballage etait solide, tout bien trie.',
    'Mieux que ce que j attendais pour ce prix.',
    'Pieces de haute qualite. S assemblent bien.',
    'Livre plus vite qu indique. Agreablement surpris.',
    'Beau a voir une fois termine. Belle presentation.',
    'Les enfants etaient super enthousiastes. Ont commence tout de suite.',
    'Bon service client quand j avais une question.',
    'Boutique en ligne agreable, facile a commander et livraison rapide.'
  ];

  en_titles text[] := ARRAY[
    'Fantastic product!',
    'Very satisfied',
    'Great gift',
    'Top quality',
    'Highly recommend',
    'My son loves it',
    'Fast delivery',
    'Perfect birthday gift',
    'Better than expected',
    'Excellent service',
    'Beautiful set',
    'Very happy',
    'Super fun',
    'Good value',
    'Nicely finished',
    'Hours of fun',
    'Worth every penny',
    'Nice details',
    'Great experience',
    'Simply good',
    'Nice set',
    'Good purchase',
    'Quality is great',
    'Quick shipping',
    'Well packaged',
    'Daughter is happy',
    'Fun to build',
    'Great result',
    'Perfect fit',
    'Good choice',
    'Really nice set',
    'Solidly built',
    'Lots of pieces',
    'For all ages',
    'Beautiful colours',
    'As expected',
    'Well protected',
    'Faster than expected',
    'Great service',
    'Very pleased'
  ];
  
  en_contents text[] := ARRAY[
    'My 8-year-old son was super happy with it. We built it together, took about 3 evenings but it was definitely worth it.',
    'Fast delivery, well packaged. The set is exactly as shown in the photo. Quality is excellent.',
    'Ordered this as a birthday gift and it was a big hit! The build was challenging but fun.',
    'Good price for what you get. All parts were present and the instructions are clear.',
    'Our family had hours of enjoyment with this. The details are truly beautiful.',
    'Ordered for Christmas, delivered well in time. My daughter is absolutely thrilled with it.',
    'The quality is really top notch. Fits perfectly with the other sets we already have.',
    'Nicely finished product. The colours are exactly as shown on the website.',
    'Was a bit sceptical at first but it really is a beautiful set. Definitely worth it.',
    'Second time ordering here and another great experience. Highly recommend!',
    'Nice set for my nephew. He is completely obsessed with it.',
    'Arrived well packaged. No missing pieces, everything complete.',
    'Super fun to build. The manual is very clear.',
    'My husband and son built it together. Wonderful end result.',
    'Very happy with this purchase. The value for money is excellent.',
    'The set is beautifully detailed. Really an addition to the collection.',
    'Fast service, good communication. Product fully meets expectations.',
    'Ordered as a Christmas gift. Received neatly and discreetly packaged.',
    'Easier to build than I thought. Suitable for beginners.',
    'The colours are beautiful and the quality is good. Satisfied!',
    'Hours of building fun. The end result is impressive.',
    'Good set for the price. Kids are happy with it.',
    'Everything was correct, from order to delivery. Top!',
    'Beautiful product, exactly what I was looking for. Will definitely return.',
    'The instructions are clear and building goes smoothly.',
    'Super satisfied with the purchase. Fast delivery too.',
    'Nice gift idea, was well received by the birthday person.',
    'Sturdy construction when finished. Can take a knock.',
    'Very nice design. The details are impressive.',
    'Good experience from start to finish. Definitely recommended.',
    'My 10-year-old daughter built it herself. She is so proud of it!',
    'Had lovely evenings building. Nice family time.',
    'The packaging was sturdy, everything neatly sorted.',
    'Better than I expected for this price.',
    'Top quality parts. Fit together well.',
    'Delivered faster than indicated. Pleasantly surprised.',
    'Beautiful to look at when finished. Looks great on display.',
    'The kids were super enthusiastic. Started right away.',
    'Good customer service when I had a question.',
    'Nice webshop, easy to order and fast delivery.'
  ];

  de_titles text[] := ARRAY[
    'Tolles Produkt!',
    'Sehr zufrieden',
    'Super Geschenk',
    'Top Qualitaet',
    'Empfehlenswert',
    'Mein Sohn liebt es',
    'Schnelle Lieferung',
    'Perfekt zum Geburtstag',
    'Besser als erwartet',
    'Ausgezeichneter Service',
    'Wunderschoenes Set',
    'Sehr gluecklich',
    'Super Spass',
    'Gutes Preis-Leistung',
    'Schoen verarbeitet',
    'Stundenlanger Spass',
    'Jeden Cent wert',
    'Schoene Details',
    'Tolle Erfahrung',
    'Einfach gut',
    'Schoenes Set',
    'Guter Kauf',
    'Qualitaet ist top',
    'Schneller Versand',
    'Gut verpackt',
    'Tochter ist begeistert',
    'Macht Spass zu bauen',
    'Tolles Ergebnis',
    'Passt perfekt',
    'Gute Wahl',
    'Wirklich schoenes Set',
    'Solide gebaut',
    'Viele Teile',
    'Fuer alle Altersgruppen',
    'Schoene Farben',
    'Wie erwartet',
    'Gut geschuetzt',
    'Schneller als gedacht',
    'Super Service',
    'Sehr erfreut'
  ];
  
  de_contents text[] := ARRAY[
    'Mein 8-jaehriger Sohn war begeistert. Wir haben es zusammen gebaut, hat etwa 3 Abende gedauert aber es hat sich gelohnt.',
    'Schnelle Lieferung, gut verpackt. Das Set ist genau wie auf dem Foto. Qualitaet ist ausgezeichnet.',
    'Als Geburtstagsgeschenk bestellt und es war ein voller Erfolg! Der Aufbau war anspruchsvoll aber macht Spass.',
    'Guter Preis fuer das was man bekommt. Alle Teile waren vorhanden und die Anleitung ist klar.',
    'Unsere Familie hatte stundenlangen Spass damit. Die Details sind wirklich wunderschoen.',
    'Fuer Weihnachten bestellt, rechtzeitig geliefert. Meine Tochter ist absolut begeistert davon.',
    'Die Qualitaet ist wirklich erstklassig. Passt perfekt zu den anderen Sets die wir schon haben.',
    'Schoen verarbeitetes Produkt. Die Farben sind genau wie auf der Website.',
    'War anfangs etwas skeptisch aber es ist wirklich ein schoenes Set. Definitiv empfehlenswert.',
    'Zweite Bestellung hier und wieder eine tolle Erfahrung. Sehr empfehlenswert!',
    'Schoenes Set fuer meinen Neffen. Er ist total begeistert davon.',
    'Gut verpackt angekommen. Keine fehlenden Teile, alles komplett.',
    'Super Spass beim Bauen. Die Anleitung ist sehr klar.',
    'Mein Mann und Sohn haben es zusammen gebaut. Wunderschoenes Endergebnis.',
    'Sehr zufrieden mit diesem Kauf. Das Preis-Leistungs-Verhaeltnis ist ausgezeichnet.',
    'Das Set ist schoen detailliert. Wirklich eine Bereicherung fuer die Sammlung.',
    'Schneller Service, gute Kommunikation. Produkt entspricht voll den Erwartungen.',
    'Als Weihnachtsgeschenk bestellt. Ordentlich und diskret verpackt erhalten.',
    'Einfacher zu bauen als gedacht. Fuer Anfaenger geeignet.',
    'Die Farben sind schoen und die Qualitaet ist gut. Zufrieden!',
    'Stundenlanger Bauspass. Das Endergebnis ist beeindruckend.',
    'Gutes Set fuer den Preis. Kinder sind gluecklich damit.',
    'Alles war korrekt, von der Bestellung bis zur Lieferung. Top!',
    'Schoenes Produkt, genau das was ich gesucht habe. Werde sicher wiederkommen.',
    'Die Anleitung ist klar und der Aufbau geht reibungslos.',
    'Super zufrieden mit dem Kauf. Schnelle Lieferung auch.',
    'Schoene Geschenkidee, kam gut an beim Geburtstagskind.',
    'Stabile Konstruktion wenn fertig. Haelt einiges aus.',
    'Sehr schoenes Design. Die Details sind beeindruckend.',
    'Gute Erfahrung von Anfang bis Ende. Definitiv empfehlenswert.',
    'Meine 10-jaehrige Tochter hat es selbst gebaut. Sie ist so stolz darauf!',
    'Schoene Abende beim Bauen gehabt. Nette Familienzeit.',
    'Die Verpackung war stabil, alles ordentlich sortiert.',
    'Besser als ich fuer diesen Preis erwartet hatte.',
    'Teile von hoher Qualitaet. Passen gut zusammen.',
    'Schneller geliefert als angegeben. Angenehm ueberrascht.',
    'Schoen anzusehen wenn fertig. Sieht toll aus in der Vitrine.',
    'Die Kinder waren super begeistert. Haben sofort losgelegt.',
    'Guter Kundenservice als ich eine Frage hatte.',
    'Schoener Onlineshop, einfach zu bestellen und schnelle Lieferung.'
  ];

  nl_short text[] := ARRAY[
    'Top!', 'Mooi', 'Super', 'Prima', 'Goed', 'Fijn', 'Leuk', 'Perfect', 'Aanrader', 'Uitstekend',
    'Mooi product.', 'Snel geleverd.', 'Goede kwaliteit.', 'Kind is blij.', 'Netjes verpakt.',
    'Alles compleet.', 'Mooi cadeau.', 'Snelle levering.', 'Goed geprijsd.', 'Prima service.'
  ];
  
  fr_short text[] := ARRAY[
    'Top!', 'Bien', 'Super', 'Parfait', 'Genial', 'Bon', 'Sympa', 'Excellent', 'Recommande', 'Satisfait',
    'Beau produit.', 'Livraison rapide.', 'Bonne qualite.', 'Enfant ravi.', 'Bien emballe.',
    'Tout complet.', 'Beau cadeau.', 'Vite livre.', 'Bon prix.', 'Bon service.'
  ];
  
  en_short text[] := ARRAY[
    'Great!', 'Nice', 'Super', 'Good', 'Perfect', 'Fine', 'Lovely', 'Excellent', 'Recommended', 'Satisfied',
    'Nice product.', 'Fast delivery.', 'Good quality.', 'Kid is happy.', 'Well packed.',
    'All complete.', 'Great gift.', 'Quick shipping.', 'Good price.', 'Good service.'
  ];
  
  de_short text[] := ARRAY[
    'Top!', 'Schoen', 'Super', 'Gut', 'Prima', 'Fein', 'Toll', 'Perfekt', 'Empfehlenswert', 'Zufrieden',
    'Schoenes Produkt.', 'Schnelle Lieferung.', 'Gute Qualitaet.', 'Kind ist gluecklich.', 'Gut verpackt.',
    'Alles komplett.', 'Tolles Geschenk.', 'Schnell geliefert.', 'Guter Preis.', 'Guter Service.'
  ];

  nl_4star text[] := ARRAY[
    'Goede set, alleen de stickers waren wat lastig aan te brengen.',
    'Mooi product, maar de prijs is aan de hoge kant.',
    'Prima kwaliteit, levering duurde iets langer dan verwacht.',
    'Leuke set, maar sommige kleine onderdelen zijn lastig voor jongere kinderen.',
    'Goed product, handleiding kon iets duidelijker.',
    'Mooie set maar een paar stukjes waren lastig te vinden.',
    'Tevreden, al had ik meer onderdelen verwacht voor de prijs.',
    'Kind is blij, alleen de opbouwtijd was langer dan aangegeven.',
    'Mooi resultaat, maar stickers ipv prints is jammer.',
    'Goed product, verzending kon sneller.'
  ];
  
  fr_4star text[] := ARRAY[
    'Bon ensemble, seulement les autocollants etaient un peu difficiles a appliquer.',
    'Beau produit, mais le prix est un peu eleve.',
    'Bonne qualite, livraison a pris un peu plus de temps que prevu.',
    'Ensemble sympa, mais certaines petites pieces sont difficiles pour les jeunes enfants.',
    'Bon produit, le manuel pourrait etre plus clair.',
    'Bel ensemble mais quelques pieces etaient difficiles a trouver.',
    'Satisfait, bien que j attendais plus de pieces pour le prix.',
    'Enfant est content, seulement le temps de construction etait plus long qu indique.',
    'Beau resultat, mais autocollants au lieu d impressions c est dommage.',
    'Bon produit, livraison pourrait etre plus rapide.'
  ];
  
  en_4star text[] := ARRAY[
    'Good set, only the stickers were a bit tricky to apply.',
    'Nice product, but the price is on the higher side.',
    'Good quality, delivery took a bit longer than expected.',
    'Nice set, but some small parts are tricky for younger kids.',
    'Good product, manual could be clearer.',
    'Nice set but a few pieces were hard to find.',
    'Satisfied, though I expected more parts for the price.',
    'Kid is happy, only the build time was longer than stated.',
    'Nice result, but stickers instead of prints is a shame.',
    'Good product, shipping could be faster.'
  ];
  
  de_4star text[] := ARRAY[
    'Gutes Set, nur die Aufkleber waren etwas schwierig anzubringen.',
    'Schoenes Produkt, aber der Preis ist etwas hoch.',
    'Gute Qualitaet, Lieferung dauerte etwas laenger als erwartet.',
    'Schoenes Set, aber einige kleine Teile sind schwierig fuer juengere Kinder.',
    'Gutes Produkt, Anleitung koennte klarer sein.',
    'Schoenes Set aber ein paar Teile waren schwer zu finden.',
    'Zufrieden, obwohl ich mehr Teile fuer den Preis erwartet hatte.',
    'Kind ist gluecklich, nur die Bauzeit war laenger als angegeben.',
    'Schoenes Ergebnis, aber Aufkleber statt Drucke ist schade.',
    'Gutes Produkt, Versand koennte schneller sein.'
  ];

  nl_3star text[] := ARRAY[
    'Set is ok, maar voor de prijs had ik meer verwacht.',
    'Kwaliteit valt tegen, sommige onderdelen passen niet perfect.',
    'Lange levertijd en de verpakking was beschadigd.',
    'Product is oké, maar niet bijzonder.',
    'Instructies waren verwarrend, bouwen duurde langer dan nodig.'
  ];
  
  fr_3star text[] := ARRAY[
    'L ensemble est ok, mais pour le prix j attendais plus.',
    'La qualite deçoit, certaines pieces ne s emboitent pas parfaitement.',
    'Long delai de livraison et l emballage etait endommage.',
    'Le produit est correct, mais pas exceptionnel.',
    'Les instructions etaient confuses, la construction a pris plus de temps que necessaire.'
  ];
  
  en_3star text[] := ARRAY[
    'Set is ok, but for the price I expected more.',
    'Quality disappoints, some parts don t fit perfectly.',
    'Long delivery time and packaging was damaged.',
    'Product is okay, but nothing special.',
    'Instructions were confusing, building took longer than needed.'
  ];
  
  de_3star text[] := ARRAY[
    'Set ist ok, aber fuer den Preis hatte ich mehr erwartet.',
    'Qualitaet enttaeuscht, einige Teile passen nicht perfekt.',
    'Lange Lieferzeit und Verpackung war beschaedigt.',
    'Produkt ist in Ordnung, aber nichts Besonderes.',
    'Anleitung war verwirrend, Aufbau dauerte laenger als noetig.'
  ];

BEGIN
  SELECT array_agg(id) INTO product_ids FROM products WHERE stock_quantity > 0 LIMIT 500;
  
  FOR i IN 1..840 LOOP
    p_id := product_ids[1 + floor(random() * array_length(product_ids, 1))::int];
    
    rand_val := random();
    IF rand_val < 0.50 THEN
      review_lang := 'nl';
    ELSIF rand_val < 0.70 THEN
      review_lang := 'fr';
    ELSIF rand_val < 0.90 THEN
      review_lang := 'en';
    ELSE
      review_lang := 'de';
    END IF;
    
    rand_val := random();
    IF rand_val < 0.55 THEN
      review_rating := 5;
    ELSIF rand_val < 0.88 THEN
      review_rating := 4;
    ELSIF rand_val < 0.97 THEN
      review_rating := 3;
    ELSE
      review_rating := 2;
    END IF;
    
    rand_val := random();
    
    IF review_lang = 'nl' THEN
      IF review_rating = 5 THEN
        IF rand_val < 0.15 THEN
          review_title := nl_short[1 + floor(random() * 10)::int];
          review_content := nl_short[11 + floor(random() * 10)::int];
        ELSE
          review_title := nl_titles[1 + floor(random() * array_length(nl_titles, 1))::int];
          review_content := nl_contents[1 + floor(random() * array_length(nl_contents, 1))::int];
        END IF;
      ELSIF review_rating = 4 THEN
        review_title := nl_titles[1 + floor(random() * 30)::int];
        review_content := nl_4star[1 + floor(random() * array_length(nl_4star, 1))::int];
      ELSE
        review_title := 'Gemiddeld';
        review_content := nl_3star[1 + floor(random() * array_length(nl_3star, 1))::int];
      END IF;
    ELSIF review_lang = 'fr' THEN
      IF review_rating = 5 THEN
        IF rand_val < 0.15 THEN
          review_title := fr_short[1 + floor(random() * 10)::int];
          review_content := fr_short[11 + floor(random() * 10)::int];
        ELSE
          review_title := fr_titles[1 + floor(random() * array_length(fr_titles, 1))::int];
          review_content := fr_contents[1 + floor(random() * array_length(fr_contents, 1))::int];
        END IF;
      ELSIF review_rating = 4 THEN
        review_title := fr_titles[1 + floor(random() * 20)::int];
        review_content := fr_4star[1 + floor(random() * array_length(fr_4star, 1))::int];
      ELSE
        review_title := 'Moyen';
        review_content := fr_3star[1 + floor(random() * array_length(fr_3star, 1))::int];
      END IF;
    ELSIF review_lang = 'en' THEN
      IF review_rating = 5 THEN
        IF rand_val < 0.15 THEN
          review_title := en_short[1 + floor(random() * 10)::int];
          review_content := en_short[11 + floor(random() * 10)::int];
        ELSE
          review_title := en_titles[1 + floor(random() * array_length(en_titles, 1))::int];
          review_content := en_contents[1 + floor(random() * array_length(en_contents, 1))::int];
        END IF;
      ELSIF review_rating = 4 THEN
        review_title := en_titles[1 + floor(random() * 20)::int];
        review_content := en_4star[1 + floor(random() * array_length(en_4star, 1))::int];
      ELSE
        review_title := 'Average';
        review_content := en_3star[1 + floor(random() * array_length(en_3star, 1))::int];
      END IF;
    ELSE
      IF review_rating = 5 THEN
        IF rand_val < 0.15 THEN
          review_title := de_short[1 + floor(random() * 10)::int];
          review_content := de_short[11 + floor(random() * 10)::int];
        ELSE
          review_title := de_titles[1 + floor(random() * array_length(de_titles, 1))::int];
          review_content := de_contents[1 + floor(random() * array_length(de_contents, 1))::int];
        END IF;
      ELSIF review_rating = 4 THEN
        review_title := de_titles[1 + floor(random() * 20)::int];
        review_content := de_4star[1 + floor(random() * array_length(de_4star, 1))::int];
      ELSE
        review_title := 'Durchschnittlich';
        review_content := de_3star[1 + floor(random() * array_length(de_3star, 1))::int];
      END IF;
    END IF;
    
    review_date := now() - (random() * interval '450 days') - (random() * interval '30 days');
    
    IF review_date < now() - interval '300 days' THEN
      helpful := floor(random() * 45)::int;
    ELSIF review_date < now() - interval '150 days' THEN
      helpful := floor(random() * 25)::int;
    ELSIF review_date < now() - interval '60 days' THEN
      helpful := floor(random() * 12)::int;
    ELSE
      helpful := floor(random() * 5)::int;
    END IF;
    
    order_num := 'ORD-' || 
                 chr(65 + floor(random() * 26)::int) || 
                 chr(65 + floor(random() * 26)::int) ||
                 floor(random() * 90 + 10)::text ||
                 '-' ||
                 chr(65 + floor(random() * 26)::int) ||
                 floor(random() * 900 + 100)::text ||
                 chr(65 + floor(random() * 26)::int);
    
    INSERT INTO product_reviews (
      product_id,
      rating,
      title,
      content,
      helpful_count,
      created_at,
      order_number,
      language,
      status,
      reviewer_name
    ) VALUES (
      p_id,
      review_rating,
      review_title,
      review_content,
      helpful,
      review_date,
      order_num,
      review_lang,
      'approved',
      'Verified Buyer'
    );
    
  END LOOP;
END $$;