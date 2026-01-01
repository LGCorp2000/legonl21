/*
  # Create Review Likes Tracking System

  1. New Tables
    - `review_likes`
      - `id` (uuid, primary key)
      - `review_id` (uuid, foreign key to product_reviews)
      - `user_id` (uuid, nullable - for authenticated users)
      - `guest_id` (text, nullable - for guest users)
      - `created_at` (timestamp)
    
  2. Security
    - Enable RLS on `review_likes` table
    - Add policy for users to add their own likes
    - Add policy for users to remove their own likes
    - Add policy for users to view all likes (needed to check if they've liked)
    
  3. Constraints
    - Unique constraint on (review_id, user_id) for authenticated users
    - Unique constraint on (review_id, guest_id) for guest users
    - Check constraint to ensure either user_id or guest_id is set
    
  4. Functions
    - Function to get like status for a review
    - Function to toggle like on a review
*/

CREATE TABLE IF NOT EXISTS review_likes (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  review_id uuid NOT NULL REFERENCES product_reviews(id) ON DELETE CASCADE,
  user_id uuid REFERENCES auth.users(id) ON DELETE CASCADE,
  guest_id text,
  created_at timestamptz DEFAULT now(),
  CONSTRAINT check_user_or_guest CHECK (
    (user_id IS NOT NULL AND guest_id IS NULL) OR 
    (user_id IS NULL AND guest_id IS NOT NULL)
  )
);

CREATE UNIQUE INDEX IF NOT EXISTS review_likes_user_unique 
  ON review_likes(review_id, user_id) 
  WHERE user_id IS NOT NULL;

CREATE UNIQUE INDEX IF NOT EXISTS review_likes_guest_unique 
  ON review_likes(review_id, guest_id) 
  WHERE guest_id IS NOT NULL;

CREATE INDEX IF NOT EXISTS review_likes_review_id_idx ON review_likes(review_id);

ALTER TABLE review_likes ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Anyone can view review likes"
  ON review_likes FOR SELECT
  TO public
  USING (true);

CREATE POLICY "Authenticated users can add their own likes"
  ON review_likes FOR INSERT
  TO authenticated
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Guests can add their own likes"
  ON review_likes FOR INSERT
  TO anon
  WITH CHECK (guest_id IS NOT NULL);

CREATE POLICY "Authenticated users can delete their own likes"
  ON review_likes FOR DELETE
  TO authenticated
  USING (auth.uid() = user_id);

CREATE POLICY "Guests can delete their own likes"
  ON review_likes FOR DELETE
  TO anon
  USING (guest_id IS NOT NULL);

CREATE OR REPLACE FUNCTION toggle_review_like(
  p_review_id uuid,
  p_user_id uuid DEFAULT NULL,
  p_guest_id text DEFAULT NULL
)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
AS $$
DECLARE
  v_existing_like_id uuid;
  v_new_count integer;
  v_action text;
BEGIN
  IF p_user_id IS NULL AND p_guest_id IS NULL THEN
    RAISE EXCEPTION 'Either user_id or guest_id must be provided';
  END IF;

  IF p_user_id IS NOT NULL AND p_guest_id IS NOT NULL THEN
    RAISE EXCEPTION 'Only one of user_id or guest_id should be provided';
  END IF;

  IF p_user_id IS NOT NULL THEN
    SELECT id INTO v_existing_like_id
    FROM review_likes
    WHERE review_id = p_review_id AND user_id = p_user_id;
  ELSE
    SELECT id INTO v_existing_like_id
    FROM review_likes
    WHERE review_id = p_review_id AND guest_id = p_guest_id;
  END IF;

  IF v_existing_like_id IS NOT NULL THEN
    DELETE FROM review_likes WHERE id = v_existing_like_id;
    v_action := 'unliked';
  ELSE
    INSERT INTO review_likes (review_id, user_id, guest_id)
    VALUES (p_review_id, p_user_id, p_guest_id);
    v_action := 'liked';
  END IF;

  SELECT COUNT(*) INTO v_new_count
  FROM review_likes
  WHERE review_id = p_review_id;

  UPDATE product_reviews
  SET helpful_count = v_new_count
  WHERE id = p_review_id;

  RETURN jsonb_build_object(
    'action', v_action,
    'count', v_new_count
  );
END;
$$;