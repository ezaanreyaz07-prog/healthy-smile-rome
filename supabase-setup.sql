-- Supabase Database Setup SQL
-- Run this in Supabase SQL Editor to set up your database
-- FREE tier - No credit card required!

-- ==================== SERVICES TABLE ====================
CREATE TABLE IF NOT EXISTS services (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  slug TEXT UNIQUE NOT NULL,
  title_it TEXT NOT NULL,
  title_en TEXT NOT NULL,
  description_it TEXT NOT NULL,
  description_en TEXT NOT NULL,
  price_min DECIMAL(10, 2),
  price_max DECIMAL(10, 2),
  duration INTEGER DEFAULT 60,
  icon TEXT,
  active BOOLEAN DEFAULT true,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- ==================== APPOINTMENTS TABLE ====================
CREATE TABLE IF NOT EXISTS appointments (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  date TIMESTAMP WITH TIME ZONE NOT NULL,
  patient_name TEXT NOT NULL,
  patient_email TEXT NOT NULL,
  patient_phone TEXT NOT NULL,
  service_id UUID REFERENCES services(id),
  status TEXT DEFAULT 'pending' CHECK (status IN ('pending', 'confirmed', 'cancelled', 'completed')),
  notes TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- ==================== CONTACT MESSAGES TABLE ====================
CREATE TABLE IF NOT EXISTS contact_messages (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name TEXT NOT NULL,
  email TEXT NOT NULL,
  phone TEXT,
  message TEXT NOT NULL,
  read BOOLEAN DEFAULT false,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- ==================== INDEXES ====================
CREATE INDEX IF NOT EXISTS idx_appointments_date ON appointments(date);
CREATE INDEX IF NOT EXISTS idx_appointments_status ON appointments(status);
CREATE INDEX IF NOT EXISTS idx_appointments_service ON appointments(service_id);
CREATE INDEX IF NOT EXISTS idx_services_active ON services(active);

-- ==================== ROW LEVEL SECURITY (RLS) ====================
-- Enable RLS
ALTER TABLE services ENABLE ROW LEVEL SECURITY;
ALTER TABLE appointments ENABLE ROW LEVEL SECURITY;
ALTER TABLE contact_messages ENABLE ROW LEVEL SECURITY;

-- Services: Public read access
CREATE POLICY "Services are viewable by everyone" ON services
  FOR SELECT USING (true);

-- Appointments: Public insert, authenticated read/update
CREATE POLICY "Anyone can create appointments" ON appointments
  FOR INSERT WITH CHECK (true);

CREATE POLICY "Authenticated users can view appointments" ON appointments
  FOR SELECT USING (auth.role() = 'authenticated');

CREATE POLICY "Authenticated users can update appointments" ON appointments
  FOR UPDATE USING (auth.role() = 'authenticated');

CREATE POLICY "Authenticated users can delete appointments" ON appointments
  FOR DELETE USING (auth.role() = 'authenticated');

-- Contact messages: Public insert, authenticated read
CREATE POLICY "Anyone can submit contact messages" ON contact_messages
  FOR INSERT WITH CHECK (true);

CREATE POLICY "Authenticated users can view messages" ON contact_messages
  FOR SELECT USING (auth.role() = 'authenticated');

-- ==================== DEFAULT SERVICES DATA ====================
INSERT INTO services (slug, title_it, title_en, description_it, description_en, price_min, price_max, duration, icon) VALUES
('igiene-dentale', 'Igiene Dentale', 'Dental Hygiene', 'Pulizia profonda e prevenzione', 'Deep cleaning and prevention', 50, 90, 60, 'Sparkles'),
('sbiancamento', 'Sbiancamento', 'Whitening', 'Per un sorriso più luminoso in una seduta', 'For a brighter smile in one session', 150, 300, 90, 'Sun'),
('implantologia', 'Implantologia', 'Implantology', 'Soluzioni fisse per denti mancanti', 'Fixed solutions for missing teeth', 800, NULL, 120, 'Anchor'),
('ortodonzia-invisibile', 'Ortodonzia Invisibile', 'Invisible Orthodontics', 'Allineamento dentale con mascherine trasparenti', 'Dental alignment with clear aligners', 2000, 4000, 60, 'Smile'),
('urgenza', 'Urgenza / Dolore', 'Emergency / Pain', 'Intervento immediato per dolore acuto', 'Immediate intervention for acute pain', 100, 200, 60, 'Zap'),
('protesi-dentale', 'Protesi Dentale', 'Dental Prosthetics', 'Corone, ponti e protesi mobili', 'Crowns, bridges and removable dentures', 400, NULL, 90, 'Grid')
ON CONFLICT (slug) DO NOTHING;

-- ==================== CREATE ADMIN USER (Optional) ====================
-- Note: Create admin user through Supabase Auth UI or API
-- Password: admin123 (change in production!)
-- You'll create this through Supabase Dashboard > Authentication > Users

-- ==================== FUNCTIONS ====================
-- Update updated_at timestamp
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
  NEW.updated_at = NOW();
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER update_services_updated_at BEFORE UPDATE ON services
  FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_appointments_updated_at BEFORE UPDATE ON appointments
  FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

