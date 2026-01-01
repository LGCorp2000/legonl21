/*
  # Fix Mismatched Review Titles
  
  This migration fixes reviews where the title sentiment doesn't match the rating.
  For 1, 2, and 3 star reviews, titles should reflect the negative/neutral experience.
  
  ## Changes Made
  - Updates positive titles on 1-star reviews to negative titles
  - Updates positive titles on 2-star reviews to negative titles  
  - Updates positive titles on 3-star reviews to neutral/mildly negative titles
  
  ## Languages covered
  - Dutch (nl)
  - English (en)
  - German (de)
  - French (fr)
*/

-- Fix 1-star reviews with positive titles
UPDATE product_reviews SET title = 'Très déçu' WHERE id = '2349e58b-1950-4c64-bea9-ee937971902e' AND rating = 1;
UPDATE product_reviews SET title = 'Service client lent' WHERE id = '370c29dc-e8fd-4022-85ff-dce9ddfa57ff' AND rating = 1;
UPDATE product_reviews SET title = 'Very disappointed' WHERE id = '3ca1fcc7-35a2-48d8-a92a-9bfea46984c5' AND rating = 1;
UPDATE product_reviews SET title = 'Très déçu' WHERE id = '7fa01f64-3a9e-4d57-bb14-68fd78e046d2' AND rating = 1;
UPDATE product_reviews SET title = 'Vreselijke ervaring' WHERE id = 'a42b78c7-da50-4d98-83f2-daae827e91a8' AND rating = 1;
UPDATE product_reviews SET title = 'Très déçu' WHERE id = 'a7de1d1d-3272-4969-8b26-98667d249903' AND rating = 1;
UPDATE product_reviews SET title = 'Sehr enttäuscht' WHERE id = 'af84bbba-6010-4c03-94c5-a931eaf9880d' AND rating = 1;
UPDATE product_reviews SET title = 'Sehr enttäuscht' WHERE id = 'bdaa64a8-45fb-4a06-bd6e-6f51c34d2cce' AND rating = 1;
UPDATE product_reviews SET title = 'Sehr enttäuscht' WHERE id = 'c3b74335-7a5c-4ceb-ab3e-9a9dc2fb1ab1' AND rating = 1;

-- Fix 2-star reviews with positive titles
UPDATE product_reviews SET title = 'Teleurgesteld' WHERE id = '05904216-35de-4c41-ba3d-2f891cff61ea' AND rating = 2;
UPDATE product_reviews SET title = 'Teleurgesteld in levering' WHERE id = '1eb47e2d-d3cb-416f-8464-85e9b9307e37' AND rating = 2;
UPDATE product_reviews SET title = 'Déçu' WHERE id = '27b1ad3b-8978-4c40-9b4f-1baa5b2f23b4' AND rating = 2;
UPDATE product_reviews SET title = 'Enttäuscht' WHERE id = '2ef3c61b-f5c3-4855-9c96-aa1f503c3c3e' AND rating = 2;
UPDATE product_reviews SET title = 'Niet tevreden' WHERE id = '49d81b38-b8d4-4090-8986-717851b9677b' AND rating = 2;
UPDATE product_reviews SET title = 'Te lange wachttijd' WHERE id = '4dc2d6fb-29a0-4d3c-a66e-d25a5be009fa' AND rating = 2;
UPDATE product_reviews SET title = 'Frustrerende ervaring' WHERE id = '5ae819b3-a7e8-48f2-ba6f-8c53d1b21f65' AND rating = 2;
UPDATE product_reviews SET title = 'Déçu' WHERE id = '5df0cd7a-8a72-42bf-8a53-dd6fd0dc278b' AND rating = 2;
UPDATE product_reviews SET title = 'Teleurgesteld' WHERE id = '727437a6-06b0-47d7-ba2c-01341e1efdfa' AND rating = 2;
UPDATE product_reviews SET title = 'Te lang gewacht' WHERE id = '77d939d7-84ab-4cde-9bd7-50eaecebbe97' AND rating = 2;
UPDATE product_reviews SET title = 'Déçu' WHERE id = '80e2b53f-2d45-455c-94ab-073001807122' AND rating = 2;
UPDATE product_reviews SET title = 'Teleurgesteld in levering' WHERE id = '85147f24-f640-4004-a4c8-f578f7a25713' AND rating = 2;
UPDATE product_reviews SET title = 'Enttäuscht' WHERE id = '8fd00f6e-876f-4fff-875b-2dcb44d68dfa' AND rating = 2;
UPDATE product_reviews SET title = 'Enttäuscht' WHERE id = '9342b52a-3b9a-495e-898d-147f3b327836' AND rating = 2;
UPDATE product_reviews SET title = 'Teleurgesteld' WHERE id = 'a9e46273-829d-4194-a2ab-03c5fcdcf33d' AND rating = 2;
UPDATE product_reviews SET title = 'Te lange levering' WHERE id = 'b0432235-bd33-40bc-86c1-83a62bc9032c' AND rating = 2;
UPDATE product_reviews SET title = 'Déçu' WHERE id = 'b0da9903-5d68-4261-8633-344cb5177035' AND rating = 2;
UPDATE product_reviews SET title = 'Teleurgesteld' WHERE id = 'c2ce0b31-e718-4401-abb6-303e27377122' AND rating = 2;
UPDATE product_reviews SET title = 'Disappointed' WHERE id = 'dd4c23f2-7916-449f-a205-2227231e83eb' AND rating = 2;
UPDATE product_reviews SET title = 'Enttäuscht' WHERE id = 'e635cd12-f057-4b3c-ac1a-4e4bdac5b05e' AND rating = 2;
UPDATE product_reviews SET title = 'Déçu' WHERE id = 'f632b419-6131-4b3c-92d7-f159853fbed1' AND rating = 2;

-- Fix 3-star reviews with overly positive titles (should be neutral)
UPDATE product_reviews SET title = 'Correct mais...' WHERE id = '020e6ea4-b7a8-42b2-9f80-3d759a9b9dd5' AND rating = 3;
UPDATE product_reviews SET title = 'Geht so' WHERE id = '0ea15b00-d058-4fd6-a15d-90777f4e81a3' AND rating = 3;
UPDATE product_reviews SET title = 'Its okay' WHERE id = '19a22a6d-0d4e-44a3-bbbb-b2213911746b' AND rating = 3;
UPDATE product_reviews SET title = 'Redelijk' WHERE id = '3c73d249-7888-42f8-babf-eacfe8ba75e4' AND rating = 3;
UPDATE product_reviews SET title = 'Had meer verwacht' WHERE id = '45f27b5a-caeb-4f1c-8509-852d66990ea5' AND rating = 3;
UPDATE product_reviews SET title = 'Correct mais...' WHERE id = '50dd93d6-055a-4bdf-8bba-3e6273189c4f' AND rating = 3;
UPDATE product_reviews SET title = 'Geht so' WHERE id = '642f985d-fadc-4a33-a2e1-becd785532fa' AND rating = 3;
UPDATE product_reviews SET title = 'Its okay' WHERE id = '77d8f63c-1bdc-4dcb-add3-75999ddf5303' AND rating = 3;
UPDATE product_reviews SET title = 'Geht so' WHERE id = '7cac768c-f619-4d51-820b-f598deebc877' AND rating = 3;
UPDATE product_reviews SET title = 'Redelijk' WHERE id = '824d53e9-2513-45db-b143-9398acf09711' AND rating = 3;
UPDATE product_reviews SET title = 'Geht so' WHERE id = '89dd8caa-c2de-4d4b-a58b-9f1738b42d16' AND rating = 3;
UPDATE product_reviews SET title = 'Correct mais...' WHERE id = '93dd99bf-0707-4fc2-820d-77f69394e057' AND rating = 3;
UPDATE product_reviews SET title = 'Correct mais...' WHERE id = '96e35f21-02c9-42b0-9e0a-1b93269a84ec' AND rating = 3;
UPDATE product_reviews SET title = 'Redelijk' WHERE id = '981c6281-9bff-4df8-a90e-741aaa7f9417' AND rating = 3;
UPDATE product_reviews SET title = 'Its okay' WHERE id = '98947913-eda2-4ca5-a450-1047889286fb' AND rating = 3;
UPDATE product_reviews SET title = 'Correct mais...' WHERE id = 'a3c20e26-affe-4bc1-b233-f11fb490ab32' AND rating = 3;
UPDATE product_reviews SET title = 'Geht so' WHERE id = 'ac075421-55ae-40dc-9140-2b216d3bc522' AND rating = 3;
UPDATE product_reviews SET title = 'Correct mais...' WHERE id = 'ba6d224f-9a7f-4a3a-81ee-4b2417ead7e0' AND rating = 3;
UPDATE product_reviews SET title = 'Its okay' WHERE id = 'beace0d0-da07-4310-b770-10f123aad38f' AND rating = 3;
UPDATE product_reviews SET title = 'Its okay' WHERE id = 'cec9ce12-b72c-4d09-b269-16069b2148c6' AND rating = 3;
UPDATE product_reviews SET title = 'Redelijk' WHERE id = 'dfa1c150-93b2-4af1-a5b9-9cd4646d32f9' AND rating = 3;
UPDATE product_reviews SET title = 'Correct mais...' WHERE id = 'e5758b37-ff1c-49cc-ab4a-e33f4d2204b8' AND rating = 3;
UPDATE product_reviews SET title = 'Geht so' WHERE id = 'df7363c3-1afd-49f6-a307-9953a9587116' AND rating = 3;
UPDATE product_reviews SET title = 'Redelijk' WHERE id = 'ee4aa227-b3aa-4169-86e3-ada139c6fc5e' AND rating = 3;
UPDATE product_reviews SET title = 'Its okay' WHERE id = 'fd5fd7e1-36c4-4f80-8fce-f36a15ac3a9c' AND rating = 3;
UPDATE product_reviews SET title = 'Redelijk' WHERE id = 'ca7f2a16-4e61-45c2-ba9d-f616e3df5856' AND rating = 3;
