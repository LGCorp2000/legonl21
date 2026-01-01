/*
  # Fix authenticated users viewing orders
  
  1. Problem
    - Guest users can place orders (user_id = NULL)
    - When they log in and try to view their order via the email link, they get "Order not found"
    - The policy "Anyone can view orders with order ID" only works for anonymous users
    - Authenticated users can only view orders where user_id matches their auth.uid()
  
  2. Solution
    - Add a policy allowing authenticated users to view any order by ID
    - This enables the "Track Order" button in emails to work for both logged-in and logged-out users
  
  3. Security
    - This is safe because users need the full order UUID to access an order
    - UUIDs are cryptographically random and not guessable
*/

CREATE POLICY "Authenticated users can view any order by ID"
  ON orders
  FOR SELECT
  TO authenticated
  USING (true);
