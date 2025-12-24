/*
  # Create Products Table for Amazon Clone

  1. New Tables
    - `products`
      - `id` (uuid, primary key)
      - `name` (text) - Product name
      - `description` (text) - Product description
      - `price` (numeric) - Product price
      - `image_url` (text) - Product image URL
      - `category` (text) - Product category
      - `rating` (numeric) - Average rating (0-5)
      - `review_count` (integer) - Number of reviews
      - `stock` (integer) - Available stock
      - `created_at` (timestamptz) - Creation timestamp

  2. Security
    - Enable RLS on `products` table
    - Add policy for anyone to read products (public data)
*/

CREATE TABLE IF NOT EXISTS products (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  name text NOT NULL,
  description text NOT NULL,
  price numeric(10, 2) NOT NULL CHECK (price >= 0),
  image_url text NOT NULL,
  category text NOT NULL,
  rating numeric(2, 1) DEFAULT 0 CHECK (rating >= 0 AND rating <= 5),
  review_count integer DEFAULT 0 CHECK (review_count >= 0),
  stock integer DEFAULT 0 CHECK (stock >= 0),
  created_at timestamptz DEFAULT now()
);

ALTER TABLE products ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Anyone can view products"
  ON products FOR SELECT
  TO anon, authenticated
  USING (true);

-- Insert sample products
INSERT INTO products (name, description, price, image_url, category, rating, review_count, stock) VALUES
  ('Wireless Bluetooth Headphones', 'Premium noise-canceling headphones with 30-hour battery life. Crystal clear sound quality with deep bass and comfortable ear cushions.', 79.99, 'https://images.pexels.com/photos/3394650/pexels-photo-3394650.jpeg', 'Electronics', 4.5, 1250, 45),
  ('Smart Watch Series 7', 'Track your fitness goals with this advanced smartwatch. Features heart rate monitoring, GPS, and water resistance.', 299.99, 'https://images.pexels.com/photos/437037/pexels-photo-437037.jpeg', 'Electronics', 4.7, 2890, 28),
  ('Laptop Backpack', 'Durable laptop backpack with multiple compartments. Fits laptops up to 17 inches with padded protection.', 45.99, 'https://images.pexels.com/photos/2905238/pexels-photo-2905238.jpeg', 'Accessories', 4.3, 567, 120),
  ('USB-C Charging Cable 6ft', 'Fast charging USB-C cable compatible with most modern devices. Braided nylon design for extra durability.', 12.99, 'https://images.pexels.com/photos/4792485/pexels-photo-4792485.jpeg', 'Electronics', 4.2, 3401, 250),
  ('Portable Bluetooth Speaker', 'Waterproof wireless speaker with 360-degree sound. Perfect for outdoor adventures with 12-hour battery life.', 49.99, 'https://images.pexels.com/photos/1279406/pexels-photo-1279406.jpeg', 'Electronics', 4.6, 1876, 67),
  ('Ergonomic Office Chair', 'Comfortable office chair with lumbar support and adjustable height. Perfect for long working hours.', 189.99, 'https://images.pexels.com/photos/1957477/pexels-photo-1957477.jpeg', 'Furniture', 4.4, 892, 34),
  ('Wireless Mouse', 'Precision wireless mouse with ergonomic design. Long battery life and compatible with Windows and Mac.', 24.99, 'https://images.pexels.com/photos/2115256/pexels-photo-2115256.jpeg', 'Electronics', 4.5, 2103, 145),
  ('Coffee Maker Machine', 'Programmable coffee maker with 12-cup capacity. Brew delicious coffee with automatic shut-off feature.', 69.99, 'https://images.pexels.com/photos/324028/pexels-photo-324028.jpeg', 'Kitchen', 4.3, 1544, 52),
  ('Yoga Mat Premium', 'Extra thick yoga mat with non-slip surface. Includes carrying strap for easy transport.', 34.99, 'https://images.pexels.com/photos/3822842/pexels-photo-3822842.jpeg', 'Sports', 4.6, 2267, 89),
  ('LED Desk Lamp', 'Adjustable LED desk lamp with multiple brightness levels. Eye-caring technology and USB charging port.', 39.99, 'https://images.pexels.com/photos/1112598/pexels-photo-1112598.jpeg', 'Home', 4.4, 789, 76),
  ('Running Shoes', 'Lightweight running shoes with responsive cushioning. Breathable mesh upper for maximum comfort.', 89.99, 'https://images.pexels.com/photos/2529148/pexels-photo-2529148.jpeg', 'Sports', 4.7, 3156, 110),
  ('Water Bottle Stainless Steel', 'Insulated water bottle keeps drinks cold for 24 hours or hot for 12 hours. BPA-free and leak-proof.', 27.99, 'https://images.pexels.com/photos/1000084/pexels-photo-1000084.jpeg', 'Sports', 4.5, 1923, 200);
