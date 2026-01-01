/*
  # Add Order Limit Per Product

  1. Changes
    - Add `max_quantity_per_order` column to products table
    - Set limit of 15 for Star Wars AT-AT products
  
  2. Details
    - Column allows NULL (no limit) or a specific number
    - AT-AT products (75313, 75440) limited to 15 pieces per order
*/

-- Add max_quantity_per_order column to products
ALTER TABLE products 
ADD COLUMN IF NOT EXISTS max_quantity_per_order integer;

-- Set order limit for Star Wars AT-AT products
UPDATE products
SET max_quantity_per_order = 15
WHERE sku IN ('75313', '75440', '75417', '75337');
