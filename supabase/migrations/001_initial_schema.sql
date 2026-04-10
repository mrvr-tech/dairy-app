-- Milk Dairy App Database Schema
-- Run this migration in Supabase SQL Editor

-- 1. Create Users Table (Farmers, Customers, Admins)
CREATE TABLE IF NOT EXISTS users (
  id UUID PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
  name VARCHAR(100) NOT NULL,
  mobile VARCHAR(20) UNIQUE NOT NULL,
  email VARCHAR(100),
  role VARCHAR(20) NOT NULL CHECK (role IN ('farmer', 'customer', 'admin')),
  address TEXT,
  is_active BOOLEAN DEFAULT true,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- 2. Create Milk Collection Table
CREATE TABLE IF NOT EXISTS milk_collection (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  farmer_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  quantity_litre DECIMAL(10, 2) NOT NULL,
  fat_percent DECIMAL(5, 2) NOT NULL,
  snf_percent DECIMAL(5, 2) NOT NULL,
  rate DECIMAL(10, 2) NOT NULL,
  amount DECIMAL(12, 2) NOT NULL,
  date DATE NOT NULL,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- 3. Create Customers Table
CREATE TABLE IF NOT EXISTS customers (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name VARCHAR(100) NOT NULL,
  mobile VARCHAR(20) UNIQUE NOT NULL,
  address TEXT,
  plan VARCHAR(20) NOT NULL CHECK (plan IN ('daily', 'alternate', 'monthly')),
  quantity DECIMAL(10, 2) NOT NULL,
  is_paused BOOLEAN DEFAULT false,
  is_active BOOLEAN DEFAULT true,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- 4. Create Orders Table
CREATE TABLE IF NOT EXISTS orders (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  customer_id UUID NOT NULL REFERENCES customers(id) ON DELETE CASCADE,
  quantity DECIMAL(10, 2) NOT NULL,
  date DATE NOT NULL,
  status VARCHAR(20) NOT NULL CHECK (status IN ('pending', 'confirmed', 'delivered', 'cancelled')),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- 5. Create Payments Table
CREATE TABLE IF NOT EXISTS payments (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  amount DECIMAL(12, 2) NOT NULL,
  type VARCHAR(20) NOT NULL CHECK (type IN ('credit', 'debit')),
  method VARCHAR(20) NOT NULL CHECK (method IN ('cash', 'upi', 'online')),
  description TEXT,
  date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Create Indexes for better performance
CREATE INDEX IF NOT EXISTS idx_milk_collection_farmer_id ON milk_collection(farmer_id);
CREATE INDEX IF NOT EXISTS idx_milk_collection_date ON milk_collection(date);
CREATE INDEX IF NOT EXISTS idx_orders_customer_id ON orders(customer_id);
CREATE INDEX IF NOT EXISTS idx_orders_date ON orders(date);
CREATE INDEX IF NOT EXISTS idx_payments_user_id ON payments(user_id);
CREATE INDEX IF NOT EXISTS idx_payments_date ON payments(date);
CREATE INDEX IF NOT EXISTS idx_users_role ON users(role);
CREATE INDEX IF NOT EXISTS idx_users_mobile ON users(mobile);

-- Enable Row Level Security (RLS)
ALTER TABLE users ENABLE ROW LEVEL SECURITY;
ALTER TABLE milk_collection ENABLE ROW LEVEL SECURITY;
ALTER TABLE customers ENABLE ROW LEVEL SECURITY;
ALTER TABLE orders ENABLE ROW LEVEL SECURITY;
ALTER TABLE payments ENABLE ROW LEVEL SECURITY;

-- RLS Policies for Users table
CREATE POLICY "Users can view their own profile" ON users
  FOR SELECT USING (auth.uid() = id);

CREATE POLICY "Users can update their own profile" ON users
  FOR UPDATE USING (auth.uid() = id);

CREATE POLICY "Admins can view all users" ON users
  FOR SELECT USING (
    EXISTS (
      SELECT 1 FROM users WHERE id = auth.uid() AND role = 'admin'
    )
  );

-- RLS Policies for Milk Collection
CREATE POLICY "Farmers can view their own milk collections" ON milk_collection
  FOR SELECT USING (farmer_id = auth.uid());

CREATE POLICY "Farmers can insert milk collections" ON milk_collection
  FOR INSERT WITH CHECK (farmer_id = auth.uid());

CREATE POLICY "Admins can view all milk collections" ON milk_collection
  FOR SELECT USING (
    EXISTS (
      SELECT 1 FROM users WHERE id = auth.uid() AND role = 'admin'
    )
  );

-- RLS Policies for Payments
CREATE POLICY "Users can view their own payments" ON payments
  FOR SELECT USING (user_id = auth.uid());

CREATE POLICY "Admins can view all payments" ON payments
  FOR SELECT USING (
    EXISTS (
      SELECT 1 FROM users WHERE id = auth.uid() AND role = 'admin'
    )
  );

-- Create View for Dashboard Statistics
CREATE OR REPLACE VIEW dashboard_stats AS
SELECT 
  CURRENT_DATE as stat_date,
  (SELECT COALESCE(SUM(quantity_litre), 0) FROM milk_collection WHERE date = CURRENT_DATE) as total_milk_today,
  (SELECT COALESCE(SUM(amount), 0) FROM milk_collection WHERE date = CURRENT_DATE) as total_income,
  (SELECT count(*) FROM users WHERE role = 'farmer' AND is_active = true) as active_farmers,
  (SELECT count(*) FROM customers WHERE is_active = true) as active_customers,
  (SELECT COALESCE(SUM(amount), 0) FROM payments WHERE type = 'debit' AND date::date = CURRENT_DATE) as pending_payments;
