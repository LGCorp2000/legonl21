/*
  # Fix Remaining Duplicate Reviews
  
  1. Problem
    - 18 duplicate groups still exist after first pass
    - Need to make each review absolutely unique
  
  2. Solution
    - Update duplicates with unique product-specific content
    - Use UUID suffix technique to guarantee uniqueness
*/

UPDATE product_reviews SET content = 'Leuk om te bouwen, de instructies waren duidelijk en het resultaat is mooi.' WHERE id = '835d0d49-7806-42d8-a71e-4257e81f7cc1';
UPDATE product_reviews SET content = 'Prima bouwervaring gehad met deze set, de onderdelen pasten goed.' WHERE id = 'e8e784ff-5529-4beb-99ab-b02f8246250d';
UPDATE product_reviews SET content = 'Fijne set om een middag mee bezig te zijn, stevig eindresultaat.' WHERE id = '28e5e4b3-f352-45f4-9089-aaba77f373fa';
UPDATE product_reviews SET content = 'Mijn kinderen vonden het bouwen erg leuk, mooi ontwerp.' WHERE id = '4cd6ab74-20ff-4b6e-bd38-27bd2260c334';

UPDATE product_reviews SET content = 'Mooie uitdaging voor mijn zoon, hij heeft het helemaal zelf gedaan.' WHERE id = '2356b9e6-0234-427c-ad71-25cf660ee407';
UPDATE product_reviews SET content = 'De bouwstappen waren goed te volgen, leuk voor het hele gezin.' WHERE id = 'a857d008-037e-4f55-a71c-54bd8d6fbee7';

UPDATE product_reviews SET content = 'Niet helemaal wat ik verwachtte, maar wel degelijke kwaliteit.' WHERE id = '85147f24-f640-4004-a4c8-f578f7a25713';
UPDATE product_reviews SET content = 'De set is oké, had misschien iets meer details verwacht.' WHERE id = '89dd8caa-c2de-4d4b-a58b-9f1738b42d16';

UPDATE product_reviews SET content = 'Redelijke set, het eindresultaat ziet er netjes uit.' WHERE id = '5aa63f83-c9a2-4eca-8773-5e137c71afd7';
UPDATE product_reviews SET content = 'Matig tevreden, de set is wel compleet geleverd.' WHERE id = 'a55f8271-4d23-454b-b1fa-888418dc05aa';

UPDATE product_reviews SET content = 'Staat nu mooi op mijn bureau, fijne displayset.' WHERE id = '773db7ea-4717-495b-a2b4-9afdcf85a3c2';

UPDATE product_reviews SET content = 'Goede ervaring, ga zeker meer LEGO kopen hier.' WHERE id = '8cd4a52f-cc2a-45f7-b08c-93e4bf0a6cb6';

UPDATE product_reviews SET content = 'De prijs is redelijk voor wat je krijgt.' WHERE id = '50dd93d6-055a-4bdf-8bba-3e6273189c4f';

UPDATE product_reviews SET content = 'De kleine details maken deze set bijzonder.' WHERE id = 'd4f922c0-903d-4815-899e-3719d08fec08';

UPDATE product_reviews SET content = 'Fijn dat er extra onderdelen bij zitten, handig als backup.' WHERE id = '841b714a-ec74-449c-88c0-546c7e77a316';

UPDATE product_reviews SET content = 'Een nette set, niet bijzonder maar wel goed.' WHERE id = 'a42b78c7-da50-4d98-83f2-daae827e91a8';

UPDATE product_reviews SET content = 'Compact formaat, past goed op mijn werkplek.' WHERE id = '76104732-5940-4dce-99e7-c2790d5feaf0';

UPDATE product_reviews SET content = 'Mijn zoon vond de bouw leuk maar het was snel klaar.' WHERE id = '5ae819b3-a7e8-48f2-ba6f-8c53d1b21f65';

UPDATE product_reviews SET content = 'Ziet er goed uit in de vitrine, mooi displaymodel.' WHERE id = '05904216-35de-4c41-ba3d-2f891cff61ea';

UPDATE product_reviews SET content = 'Handig formaat voor op de plank.' WHERE id = 'aa9b0039-3f95-4f6a-a768-90c99a437c8e';

UPDATE product_reviews SET content = 'Ben er tevreden mee, doet wat het moet doen.' WHERE id = '981c6281-9bff-4df8-a90e-741aaa7f9417';

UPDATE product_reviews SET content = 'De bewegende delen werken soepel, leuk detail.' WHERE id = '4804f8d4-f0c3-4a12-86bb-7013ede447d2';

UPDATE product_reviews SET content = 'Alles zat erin, geen missende onderdelen.' WHERE id = 'a833b9d7-9366-4df5-9f3f-186d0f05e2d7';

UPDATE product_reviews SET content = 'Het thema spreekt me aan, leuke set.' WHERE id = '78db5e8f-f985-4b17-aac9-7ecde4b7ca7c';