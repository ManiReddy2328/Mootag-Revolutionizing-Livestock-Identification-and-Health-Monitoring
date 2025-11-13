-- Complete Setup Script for All 9 Cow Tables with New Columns
-- Run this script in your Supabase SQL editor to create all tables and insert all data

-- ==============================================
-- STEP 1: Create All Cow Tables with New Columns
-- ==============================================

-- Table for COW_001 (Bella)
CREATE TABLE IF NOT EXISTS cow_001_bella (
    record_id SERIAL PRIMARY KEY,
    id VARCHAR(10) DEFAULT 'COW_001',
    name VARCHAR(100) DEFAULT 'Bella',
    breed VARCHAR(50) DEFAULT 'Holstein',
    age INTEGER DEFAULT 4,
    nfc_tag VARCHAR(20) DEFAULT 'NTAG213',
    health VARCHAR(20) CHECK (health IN ('Healthy', 'Sick', 'Monitoring', 'Pregnant')),
    temperature DECIMAL(4,2),
    milk_yield DECIMAL(5,2), -- Milk yield in litres
    last_vaccinated_date DATE, -- Last vaccination date
    next_vaccination_date DATE, -- Next vaccination date
    owner_name VARCHAR(100), -- Owner name
    owner_address TEXT, -- Owner address
    owner_phone VARCHAR(20), -- Owner phone number
    last_update TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    esp32_id VARCHAR(50) DEFAULT 'ESP32_001',
    esp32_status VARCHAR(20) CHECK (esp32_status IN ('Maintainance', 'Online', 'Offline', 'Error')),
    remark TEXT
);

-- Table for COW_002 (Daisy)
CREATE TABLE IF NOT EXISTS cow_002_daisy (
    record_id SERIAL PRIMARY KEY,
    id VARCHAR(10) DEFAULT 'COW_002',
    name VARCHAR(100) DEFAULT 'Daisy',
    breed VARCHAR(50) DEFAULT 'Jersey',
    age INTEGER DEFAULT 3,
    nfc_tag VARCHAR(20) DEFAULT 'NTAG213',
    health VARCHAR(20) CHECK (health IN ('Healthy', 'Sick', 'Monitoring', 'Pregnant')),
    temperature DECIMAL(4,2),
    milk_yield DECIMAL(5,2), -- Milk yield in litres
    last_vaccinated_date DATE, -- Last vaccination date
    next_vaccination_date DATE, -- Next vaccination date
    owner_name VARCHAR(100), -- Owner name
    owner_address TEXT, -- Owner address
    owner_phone VARCHAR(20), -- Owner phone number
    last_update TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    esp32_id VARCHAR(50) DEFAULT 'ESP32_002',
    esp32_status VARCHAR(20) CHECK (esp32_status IN ('Maintainance', 'Online', 'Offline', 'Error')),
    remark TEXT
);

-- Table for COW_003 (Molly)
CREATE TABLE IF NOT EXISTS cow_003_molly (
    record_id SERIAL PRIMARY KEY,
    id VARCHAR(10) DEFAULT 'COW_003',
    name VARCHAR(100) DEFAULT 'Molly',
    breed VARCHAR(50) DEFAULT 'Angus',
    age INTEGER DEFAULT 5,
    nfc_tag VARCHAR(20) DEFAULT 'NTAG213',
    health VARCHAR(20) CHECK (health IN ('Healthy', 'Sick', 'Monitoring', 'Pregnant')),
    temperature DECIMAL(4,2),
    milk_yield DECIMAL(5,2), -- Milk yield in litres
    last_vaccinated_date DATE, -- Last vaccination date
    next_vaccination_date DATE, -- Next vaccination date
    owner_name VARCHAR(100), -- Owner name
    owner_address TEXT, -- Owner address
    owner_phone VARCHAR(20), -- Owner phone number
    last_update TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    esp32_id VARCHAR(50) DEFAULT 'ESP32_003',
    esp32_status VARCHAR(20) CHECK (esp32_status IN ('Maintainance', 'Online', 'Offline', 'Error')),
    remark TEXT
);

-- Table for COW_004 (Luna)
CREATE TABLE IF NOT EXISTS cow_004_luna (
    record_id SERIAL PRIMARY KEY,
    id VARCHAR(10) DEFAULT 'COW_004',
    name VARCHAR(100) DEFAULT 'Luna',
    breed VARCHAR(50) DEFAULT 'Holstein',
    age INTEGER DEFAULT 2,
    nfc_tag VARCHAR(20) DEFAULT 'NTAG213',
    health VARCHAR(20) CHECK (health IN ('Healthy', 'Sick', 'Monitoring', 'Pregnant')),
    temperature DECIMAL(4,2),
    milk_yield DECIMAL(5,2), -- Milk yield in litres
    last_vaccinated_date DATE, -- Last vaccination date
    next_vaccination_date DATE, -- Next vaccination date
    owner_name VARCHAR(100), -- Owner name
    owner_address TEXT, -- Owner address
    owner_phone VARCHAR(20), -- Owner phone number
    last_update TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    esp32_id VARCHAR(50) DEFAULT 'ESP32_004',
    esp32_status VARCHAR(20) CHECK (esp32_status IN ('Maintainance', 'Online', 'Offline', 'Error')),
    remark TEXT
);

-- Table for COW_005 (Ruby)
CREATE TABLE IF NOT EXISTS cow_005_ruby (
    record_id SERIAL PRIMARY KEY,
    id VARCHAR(10) DEFAULT 'COW_005',
    name VARCHAR(100) DEFAULT 'Ruby',
    breed VARCHAR(50) DEFAULT 'Hereford',
    age INTEGER DEFAULT 6,
    nfc_tag VARCHAR(20) DEFAULT 'NTAG213',
    health VARCHAR(20) CHECK (health IN ('Healthy', 'Sick', 'Monitoring', 'Pregnant')),
    temperature DECIMAL(4,2),
    milk_yield DECIMAL(5,2), -- Milk yield in litres
    last_vaccinated_date DATE, -- Last vaccination date
    next_vaccination_date DATE, -- Next vaccination date
    owner_name VARCHAR(100), -- Owner name
    owner_address TEXT, -- Owner address
    owner_phone VARCHAR(20), -- Owner phone number
    last_update TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    esp32_id VARCHAR(50) DEFAULT 'ESP32_005',
    esp32_status VARCHAR(20) CHECK (esp32_status IN ('Maintainance', 'Online', 'Offline', 'Error')),
    remark TEXT
);

-- Table for COW_006 (Stella)
CREATE TABLE IF NOT EXISTS cow_006_stella (
    record_id SERIAL PRIMARY KEY,
    id VARCHAR(10) DEFAULT 'COW_006',
    name VARCHAR(100) DEFAULT 'Stella',
    breed VARCHAR(50) DEFAULT 'Simmental',
    age INTEGER DEFAULT 4,
    nfc_tag VARCHAR(20) DEFAULT 'NTAG213',
    health VARCHAR(20) CHECK (health IN ('Healthy', 'Sick', 'Monitoring', 'Pregnant')),
    temperature DECIMAL(4,2),
    milk_yield DECIMAL(5,2), -- Milk yield in litres
    last_vaccinated_date DATE, -- Last vaccination date
    next_vaccination_date DATE, -- Next vaccination date
    owner_name VARCHAR(100), -- Owner name
    owner_address TEXT, -- Owner address
    owner_phone VARCHAR(20), -- Owner phone number
    last_update TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    esp32_id VARCHAR(50) DEFAULT 'ESP32_006',
    esp32_status VARCHAR(20) CHECK (esp32_status IN ('Maintainance', 'Online', 'Offline', 'Error')),
    remark TEXT
);

-- Table for COW_007 (Nala)
CREATE TABLE IF NOT EXISTS cow_007_nala (
    record_id SERIAL PRIMARY KEY,
    id VARCHAR(10) DEFAULT 'COW_007',
    name VARCHAR(100) DEFAULT 'Nala',
    breed VARCHAR(50) DEFAULT 'Charolais',
    age INTEGER DEFAULT 3,
    nfc_tag VARCHAR(20) DEFAULT 'NTAG213',
    health VARCHAR(20) CHECK (health IN ('Healthy', 'Sick', 'Monitoring', 'Pregnant')),
    temperature DECIMAL(4,2),
    milk_yield DECIMAL(5,2), -- Milk yield in litres
    last_vaccinated_date DATE, -- Last vaccination date
    next_vaccination_date DATE, -- Next vaccination date
    owner_name VARCHAR(100), -- Owner name
    owner_address TEXT, -- Owner address
    owner_phone VARCHAR(20), -- Owner phone number
    last_update TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    esp32_id VARCHAR(50) DEFAULT 'ESP32_007',
    esp32_status VARCHAR(20) CHECK (esp32_status IN ('Maintainance', 'Online', 'Offline', 'Error')),
    remark TEXT
);

-- Table for COW_008 (Zoe)
CREATE TABLE IF NOT EXISTS cow_008_zoe (
    record_id SERIAL PRIMARY KEY,
    id VARCHAR(10) DEFAULT 'COW_008',
    name VARCHAR(100) DEFAULT 'Zoe',
    breed VARCHAR(50) DEFAULT 'Holstein',
    age INTEGER DEFAULT 7,
    nfc_tag VARCHAR(20) DEFAULT 'NTAG213',
    health VARCHAR(20) CHECK (health IN ('Healthy', 'Sick', 'Monitoring', 'Pregnant')),
    temperature DECIMAL(4,2),
    milk_yield DECIMAL(5,2), -- Milk yield in litres
    last_vaccinated_date DATE, -- Last vaccination date
    next_vaccination_date DATE, -- Next vaccination date
    owner_name VARCHAR(100), -- Owner name
    owner_address TEXT, -- Owner address
    owner_phone VARCHAR(20), -- Owner phone number
    last_update TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    esp32_id VARCHAR(50) DEFAULT 'ESP32_008',
    esp32_status VARCHAR(20) CHECK (esp32_status IN ('Maintainance', 'Online', 'Offline', 'Error')),
    remark TEXT
);

-- Table for COW_009 (Mia)
CREATE TABLE IF NOT EXISTS cow_009_mia (
    record_id SERIAL PRIMARY KEY,
    id VARCHAR(10) DEFAULT 'COW_009',
    name VARCHAR(100) DEFAULT 'Mia',
    breed VARCHAR(50) DEFAULT 'Jersey',
    age INTEGER DEFAULT 2,
    nfc_tag VARCHAR(20) DEFAULT 'NTAG213',
    health VARCHAR(20) CHECK (health IN ('Healthy', 'Sick', 'Monitoring', 'Pregnant')),
    temperature DECIMAL(4,2),
    milk_yield DECIMAL(5,2), -- Milk yield in litres
    last_vaccinated_date DATE, -- Last vaccination date
    next_vaccination_date DATE, -- Next vaccination date
    owner_name VARCHAR(100), -- Owner name
    owner_address TEXT, -- Owner address
    owner_phone VARCHAR(20), -- Owner phone number
    last_update TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    esp32_id VARCHAR(50) DEFAULT 'ESP32_009',
    esp32_status VARCHAR(20) CHECK (esp32_status IN ('Maintainance', 'Online', 'Offline', 'Error')),
    remark TEXT
);

-- Table for COW_010 (Max) - Empty table for real-time data uploads
CREATE TABLE IF NOT EXISTS cow_010_max (
    record_id SERIAL PRIMARY KEY,
    id VARCHAR(10) DEFAULT 'COW_010',
    name VARCHAR(100) DEFAULT 'Max',
    breed VARCHAR(50) DEFAULT 'Mixed',
    age INTEGER DEFAULT 0,
    nfc_tag VARCHAR(20) DEFAULT 'NTAG213',
    health VARCHAR(20) CHECK (health IN ('Healthy', 'Sick', 'Monitoring', 'Pregnant')),
    temperature DECIMAL(4,2),
    milk_yield DECIMAL(5,2), -- Milk yield in litres
    last_vaccinated_date DATE, -- Last vaccination date
    next_vaccination_date DATE, -- Next vaccination date
    owner_name VARCHAR(100), -- Owner name
    owner_address TEXT, -- Owner address
    owner_phone VARCHAR(20), -- Owner phone number
    last_update TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    esp32_id VARCHAR(50) DEFAULT 'ESP32_010',
    esp32_status VARCHAR(20) CHECK (esp32_status IN ('Maintainance', 'Online', 'Offline', 'Error')),
    remark TEXT
);

-- ==============================================
-- STEP 2: Create Indexes for Performance
-- ==============================================

CREATE INDEX IF NOT EXISTS idx_cow_001_health ON cow_001_bella(health);
CREATE INDEX IF NOT EXISTS idx_cow_001_last_update ON cow_001_bella(last_update);
CREATE INDEX IF NOT EXISTS idx_cow_002_health ON cow_002_daisy(health);
CREATE INDEX IF NOT EXISTS idx_cow_002_last_update ON cow_002_daisy(last_update);
CREATE INDEX IF NOT EXISTS idx_cow_003_health ON cow_003_molly(health);
CREATE INDEX IF NOT EXISTS idx_cow_003_last_update ON cow_003_molly(last_update);
CREATE INDEX IF NOT EXISTS idx_cow_004_health ON cow_004_luna(health);
CREATE INDEX IF NOT EXISTS idx_cow_004_last_update ON cow_004_luna(last_update);
CREATE INDEX IF NOT EXISTS idx_cow_005_health ON cow_005_ruby(health);
CREATE INDEX IF NOT EXISTS idx_cow_005_last_update ON cow_005_ruby(last_update);
CREATE INDEX IF NOT EXISTS idx_cow_006_health ON cow_006_stella(health);
CREATE INDEX IF NOT EXISTS idx_cow_006_last_update ON cow_006_stella(last_update);
CREATE INDEX IF NOT EXISTS idx_cow_007_health ON cow_007_nala(health);
CREATE INDEX IF NOT EXISTS idx_cow_007_last_update ON cow_007_nala(last_update);
CREATE INDEX IF NOT EXISTS idx_cow_008_health ON cow_008_zoe(health);
CREATE INDEX IF NOT EXISTS idx_cow_008_last_update ON cow_008_zoe(last_update);
CREATE INDEX IF NOT EXISTS idx_cow_009_health ON cow_009_mia(health);
CREATE INDEX IF NOT EXISTS idx_cow_009_last_update ON cow_009_mia(last_update);
CREATE INDEX IF NOT EXISTS idx_cow_010_health ON cow_010_max(health);
CREATE INDEX IF NOT EXISTS idx_cow_010_last_update ON cow_010_max(last_update);
CREATE INDEX IF NOT EXISTS idx_cow_010_esp32_status ON cow_010_max(esp32_status);

-- ==============================================
-- STEP 3: Insert Comprehensive Sample Data for All Cows (30 records each)
-- Note: COW_010 (Max) table is left empty for real-time data uploads
-- ==============================================

-- COW_001 (Bella) - Healthy Holstein with realistic Indian dairy data
INSERT INTO cow_001_bella (health, temperature, milk_yield, last_vaccinated_date, next_vaccination_date, owner_name, owner_address, owner_phone, last_update, esp32_status, remark) VALUES
('Healthy', 38.5, 25.5, '2024-08-15', '2025-02-15', 'Rajesh Kumar', 'Village: Bhawanipur, District: Muzaffarpur, Bihar 842001', '+91-98765-43210', '2025-01-01 08:30:00+00', 'Online', NULL),
('Healthy', 38.3, 24.8, '2024-08-15', '2025-02-15', 'Rajesh Kumar', 'Village: Bhawanipur, District: Muzaffarpur, Bihar 842001', '+91-98765-43210', '2025-01-01 12:30:00+00', 'Online', NULL),
('Monitoring', 39.1, 22.1, '2024-08-15', '2025-02-15', 'Rajesh Kumar', 'Village: Bhawanipur, District: Muzaffarpur, Bihar 842001', '+91-98765-43210', '2025-01-01 16:30:00+00', 'Online', NULL),
('Healthy', 38.4, 26.2, '2024-08-15', '2025-02-15', 'Rajesh Kumar', 'Village: Bhawanipur, District: Muzaffarpur, Bihar 842001', '+91-98765-43210', '2025-01-01 20:30:00+00', 'Online', NULL),
('Healthy', 38.6, 25.9, '2024-08-15', '2025-02-15', 'Rajesh Kumar', 'Village: Bhawanipur, District: Muzaffarpur, Bihar 842001', '+91-98765-43210', '2025-01-02 08:30:00+00', 'Online', NULL),
('Healthy', 38.2, 27.1, '2024-08-15', '2025-02-15', 'Rajesh Kumar', 'Village: Bhawanipur, District: Muzaffarpur, Bihar 842001', '+91-98765-43210', '2025-01-02 12:30:00+00', 'Online', NULL),
('Healthy', 38.8, 24.5, '2024-08-15', '2025-02-15', 'Rajesh Kumar', 'Village: Bhawanipur, District: Muzaffarpur, Bihar 842001', '+91-98765-43210', '2025-01-02 16:30:00+00', 'Maintainance', NULL),
('Healthy', 38.5, 25.7, '2024-08-15', '2025-02-15', 'Rajesh Kumar', 'Village: Bhawanipur, District: Muzaffarpur, Bihar 842001', '+91-98765-43210', '2025-01-02 20:30:00+00', 'Maintainance', NULL),
('Healthy', 38.3, 26.8, '2024-08-15', '2025-02-15', 'Rajesh Kumar', 'Village: Bhawanipur, District: Muzaffarpur, Bihar 842001', '+91-98765-43210', '2025-01-03 08:30:00+00', 'Online', NULL),
('Healthy', 38.9, 23.9, '2024-08-15', '2025-02-15', 'Rajesh Kumar', 'Village: Bhawanipur, District: Muzaffarpur, Bihar 842001', '+91-98765-43210', '2025-01-03 12:30:00+00', 'Online', NULL),
('Monitoring', 39.0, 22.3, '2024-08-15', '2025-02-15', 'Rajesh Kumar', 'Village: Bhawanipur, District: Muzaffarpur, Bihar 842001', '+91-98765-43210', '2025-01-03 16:30:00+00', 'Online', NULL),
('Healthy', 38.6, 25.4, '2024-08-15', '2025-02-15', 'Rajesh Kumar', 'Village: Bhawanipur, District: Muzaffarpur, Bihar 842001', '+91-98765-43210', '2025-01-03 20:30:00+00', 'Online', NULL),
('Healthy', 38.7, 26.6, '2024-08-15', '2025-02-15', 'Rajesh Kumar', 'Village: Bhawanipur, District: Muzaffarpur, Bihar 842001', '+91-98765-43210', '2025-01-04 08:30:00+00', 'Online', NULL),
('Healthy', 38.2, 27.3, '2024-08-15', '2025-02-15', 'Rajesh Kumar', 'Village: Bhawanipur, District: Muzaffarpur, Bihar 842001', '+91-98765-43210', '2025-01-04 12:30:00+00', 'Online', NULL),
('Healthy', 38.5, 24.7, '2024-08-15', '2025-02-15', 'Rajesh Kumar', 'Village: Bhawanipur, District: Muzaffarpur, Bihar 842001', '+91-98765-43210', '2025-01-04 16:30:00+00', 'Online', NULL),
('Healthy', 38.4, 25.8, '2024-08-15', '2025-02-15', 'Rajesh Kumar', 'Village: Bhawanipur, District: Muzaffarpur, Bihar 842001', '+91-98765-43210', '2025-01-05 08:30:00+00', 'Online', NULL),
('Healthy', 38.7, 26.1, '2024-08-15', '2025-02-15', 'Rajesh Kumar', 'Village: Bhawanipur, District: Muzaffarpur, Bihar 842001', '+91-98765-43210', '2025-01-05 12:30:00+00', 'Online', NULL),
('Monitoring', 39.2, 21.8, '2024-08-15', '2025-02-15', 'Rajesh Kumar', 'Village: Bhawanipur, District: Muzaffarpur, Bihar 842001', '+91-98765-43210', '2025-01-05 16:30:00+00', 'Online', NULL),
('Healthy', 38.3, 26.4, '2024-08-15', '2025-02-15', 'Rajesh Kumar', 'Village: Bhawanipur, District: Muzaffarpur, Bihar 842001', '+91-98765-43210', '2025-01-05 20:30:00+00', 'Online', NULL),
('Healthy', 38.8, 25.2, '2024-08-15', '2025-02-15', 'Rajesh Kumar', 'Village: Bhawanipur, District: Muzaffarpur, Bihar 842001', '+91-98765-43210', '2025-01-06 08:30:00+00', 'Online', NULL),
('Healthy', 38.1, 27.5, '2024-08-15', '2025-02-15', 'Rajesh Kumar', 'Village: Bhawanipur, District: Muzaffarpur, Bihar 842001', '+91-98765-43210', '2025-01-06 12:30:00+00', 'Online', NULL),
('Healthy', 38.9, 24.2, '2024-08-15', '2025-02-15', 'Rajesh Kumar', 'Village: Bhawanipur, District: Muzaffarpur, Bihar 842001', '+91-98765-43210', '2025-01-06 16:30:00+00', 'Maintainance', NULL),
('Healthy', 38.6, 25.6, '2024-08-15', '2025-02-15', 'Rajesh Kumar', 'Village: Bhawanipur, District: Muzaffarpur, Bihar 842001', '+91-98765-43210', '2025-01-06 20:30:00+00', 'Maintainance', NULL),
('Healthy', 38.4, 26.9, '2024-08-15', '2025-02-15', 'Rajesh Kumar', 'Village: Bhawanipur, District: Muzaffarpur, Bihar 842001', '+91-98765-43210', '2025-01-07 08:30:00+00', 'Online', NULL),
('Healthy', 38.7, 25.1, '2024-08-15', '2025-02-15', 'Rajesh Kumar', 'Village: Bhawanipur, District: Muzaffarpur, Bihar 842001', '+91-98765-43210', '2025-01-07 12:30:00+00', 'Online', NULL),
('Monitoring', 39.1, 22.7, '2024-08-15', '2025-02-15', 'Rajesh Kumar', 'Village: Bhawanipur, District: Muzaffarpur, Bihar 842001', '+91-98765-43210', '2025-01-07 16:30:00+00', 'Online', NULL),
('Healthy', 38.5, 26.3, '2024-08-15', '2025-02-15', 'Rajesh Kumar', 'Village: Bhawanipur, District: Muzaffarpur, Bihar 842001', '+91-98765-43210', '2025-01-07 20:30:00+00', 'Online', NULL),
('Healthy', 38.3, 25.9, '2024-08-15', '2025-02-15', 'Rajesh Kumar', 'Village: Bhawanipur, District: Muzaffarpur, Bihar 842001', '+91-98765-43210', '2025-01-08 08:30:00+00', 'Online', NULL),
('Healthy', 38.8, 24.8, '2024-08-15', '2025-02-15', 'Rajesh Kumar', 'Village: Bhawanipur, District: Muzaffarpur, Bihar 842001', '+91-98765-43210', '2025-01-08 12:30:00+00', 'Online', NULL),
('Healthy', 38.2, 27.2, '2024-08-15', '2025-02-15', 'Rajesh Kumar', 'Village: Bhawanipur, District: Muzaffarpur, Bihar 842001', '+91-98765-43210', '2025-01-08 16:30:00+00', 'Online', NULL);

-- COW_002 (Daisy) - Pregnant Jersey with realistic Indian dairy data
INSERT INTO cow_002_daisy (health, temperature, milk_yield, last_vaccinated_date, next_vaccination_date, owner_name, owner_address, owner_phone, last_update, esp32_status, remark) VALUES
('Pregnant', 38.8, 18.5, '2024-09-01', '2025-03-01', 'Priya Sharma', 'Village: Anandpur, District: Anand, Gujarat 388001', '+91-98765-43211', '2025-01-01 08:32:00+00', 'Online', NULL),
('Pregnant', 38.9, 19.2, '2024-09-01', '2025-03-01', 'Priya Sharma', 'Village: Anandpur, District: Anand, Gujarat 388001', '+91-98765-43211', '2025-01-01 12:32:00+00', 'Online', NULL),
('Pregnant', 38.7, 17.8, '2024-09-01', '2025-03-01', 'Priya Sharma', 'Village: Anandpur, District: Anand, Gujarat 388001', '+91-98765-43211', '2025-01-01 16:32:00+00', 'Online', NULL),
('Pregnant', 38.6, 18.9, '2024-09-01', '2025-03-01', 'Priya Sharma', 'Village: Anandpur, District: Anand, Gujarat 388001', '+91-98765-43211', '2025-01-01 20:32:00+00', 'Online', NULL),
('Pregnant', 38.8, 19.5, '2024-09-01', '2025-03-01', 'Priya Sharma', 'Village: Anandpur, District: Anand, Gujarat 388001', '+91-98765-43211', '2025-01-02 08:32:00+00', 'Online', NULL),
('Pregnant', 38.5, 20.1, '2024-09-01', '2025-03-01', 'Priya Sharma', 'Village: Anandpur, District: Anand, Gujarat 388001', '+91-98765-43211', '2025-01-02 12:32:00+00', 'Online', NULL),
('Pregnant', 38.9, 17.2, '2024-09-01', '2025-03-01', 'Priya Sharma', 'Village: Anandpur, District: Anand, Gujarat 388001', '+91-98765-43211', '2025-01-02 16:32:00+00', 'Maintainance', NULL),
('Pregnant', 38.7, 18.7, '2024-09-01', '2025-03-01', 'Priya Sharma', 'Village: Anandpur, District: Anand, Gujarat 388001', '+91-98765-43211', '2025-01-02 20:32:00+00', 'Maintainance', NULL),
('Pregnant', 38.8, 19.8, '2024-09-01', '2025-03-01', 'Priya Sharma', 'Village: Anandpur, District: Anand, Gujarat 388001', '+91-98765-43211', '2025-01-03 08:32:00+00', 'Online', NULL),
('Pregnant', 38.6, 18.3, '2024-09-01', '2025-03-01', 'Priya Sharma', 'Village: Anandpur, District: Anand, Gujarat 388001', '+91-98765-43211', '2025-01-03 12:32:00+00', 'Online', NULL),
('Pregnant', 38.9, 19.2, '2024-09-01', '2025-03-01', 'Priya Sharma', 'Village: Anandpur, District: Anand, Gujarat 388001', '+91-98765-43211', '2025-01-03 16:32:00+00', 'Online', NULL),
('Pregnant', 38.7, 18.6, '2024-09-01', '2025-03-01', 'Priya Sharma', 'Village: Anandpur, District: Anand, Gujarat 388001', '+91-98765-43211', '2025-01-03 20:32:00+00', 'Online', NULL),
('Pregnant', 38.8, 19.1, '2024-09-01', '2025-03-01', 'Priya Sharma', 'Village: Anandpur, District: Anand, Gujarat 388001', '+91-98765-43211', '2025-01-04 08:32:00+00', 'Online', NULL),
('Pregnant', 38.5, 20.3, '2024-09-01', '2025-03-01', 'Priya Sharma', 'Village: Anandpur, District: Anand, Gujarat 388001', '+91-98765-43211', '2025-01-04 12:32:00+00', 'Online', NULL),
('Pregnant', 38.9, 17.5, '2024-09-01', '2025-03-01', 'Priya Sharma', 'Village: Anandpur, District: Anand, Gujarat 388001', '+91-98765-43211', '2025-01-04 16:32:00+00', 'Online', NULL),
('Pregnant', 38.7, 18.8, '2024-09-01', '2025-03-01', 'Priya Sharma', 'Village: Anandpur, District: Anand, Gujarat 388001', '+91-98765-43211', '2025-01-05 08:32:00+00', 'Online', NULL),
('Pregnant', 38.8, 19.6, '2024-09-01', '2025-03-01', 'Priya Sharma', 'Village: Anandpur, District: Anand, Gujarat 388001', '+91-98765-43211', '2025-01-05 12:32:00+00', 'Online', NULL),
('Pregnant', 38.6, 18.4, '2024-09-01', '2025-03-01', 'Priya Sharma', 'Village: Anandpur, District: Anand, Gujarat 388001', '+91-98765-43211', '2025-01-05 16:32:00+00', 'Online', NULL),
('Pregnant', 38.9, 19.9, '2024-09-01', '2025-03-01', 'Priya Sharma', 'Village: Anandpur, District: Anand, Gujarat 388001', '+91-98765-43211', '2025-01-05 20:32:00+00', 'Online', NULL),
('Pregnant', 38.8, 18.2, '2024-09-01', '2025-03-01', 'Priya Sharma', 'Village: Anandpur, District: Anand, Gujarat 388001', '+91-98765-43211', '2025-01-06 08:32:00+00', 'Online', NULL),
('Pregnant', 38.5, 20.5, '2024-09-01', '2025-03-01', 'Priya Sharma', 'Village: Anandpur, District: Anand, Gujarat 388001', '+91-98765-43211', '2025-01-06 12:32:00+00', 'Online', NULL),
('Pregnant', 38.7, 17.7, '2024-09-01', '2025-03-01', 'Priya Sharma', 'Village: Anandpur, District: Anand, Gujarat 388001', '+91-98765-43211', '2025-01-06 16:32:00+00', 'Maintainance', NULL),
('Pregnant', 38.9, 19.0, '2024-09-01', '2025-03-01', 'Priya Sharma', 'Village: Anandpur, District: Anand, Gujarat 388001', '+91-98765-43211', '2025-01-06 20:32:00+00', 'Maintainance', NULL),
('Pregnant', 38.8, 19.3, '2024-09-01', '2025-03-01', 'Priya Sharma', 'Village: Anandpur, District: Anand, Gujarat 388001', '+91-98765-43211', '2025-01-07 08:32:00+00', 'Online', NULL),
('Pregnant', 38.6, 18.1, '2024-09-01', '2025-03-01', 'Priya Sharma', 'Village: Anandpur, District: Anand, Gujarat 388001', '+91-98765-43211', '2025-01-07 12:32:00+00', 'Online', NULL),
('Pregnant', 38.7, 19.7, '2024-09-01', '2025-03-01', 'Priya Sharma', 'Village: Anandpur, District: Anand, Gujarat 388001', '+91-98765-43211', '2025-01-07 16:32:00+00', 'Online', NULL),
('Pregnant', 38.8, 18.8, '2024-09-01', '2025-03-01', 'Priya Sharma', 'Village: Anandpur, District: Anand, Gujarat 388001', '+91-98765-43211', '2025-01-07 20:32:00+00', 'Online', NULL),
('Pregnant', 38.9, 19.4, '2024-09-01', '2025-03-01', 'Priya Sharma', 'Village: Anandpur, District: Anand, Gujarat 388001', '+91-98765-43211', '2025-01-08 08:32:00+00', 'Online', NULL),
('Pregnant', 38.5, 20.2, '2024-09-01', '2025-03-01', 'Priya Sharma', 'Village: Anandpur, District: Anand, Gujarat 388001', '+91-98765-43211', '2025-01-08 12:32:00+00', 'Online', NULL),
('Pregnant', 38.7, 18.7, '2024-09-01', '2025-03-01', 'Priya Sharma', 'Village: Anandpur, District: Anand, Gujarat 388001', '+91-98765-43211', '2025-01-08 16:32:00+00', 'Online', NULL);

-- COW_003 (Molly) - Monitoring Angus with realistic Indian dairy data
INSERT INTO cow_003_molly (health, temperature, milk_yield, last_vaccinated_date, next_vaccination_date, owner_name, owner_address, owner_phone, last_update, esp32_status, remark) VALUES
('Monitoring', 39.2, 15.2, '2024-07-20', '2025-01-20', 'Amit Patel', 'Village: Rajkot, District: Rajkot, Gujarat 360001', '+91-98765-43212', '2025-01-01 08:28:00+00', 'Online', NULL),
('Monitoring', 39.0, 16.1, '2024-07-20', '2025-01-20', 'Amit Patel', 'Village: Rajkot, District: Rajkot, Gujarat 360001', '+91-98765-43212', '2025-01-01 12:28:00+00', 'Online', NULL),
('Monitoring', 39.4, 14.8, '2024-07-20', '2025-01-20', 'Amit Patel', 'Village: Rajkot, District: Rajkot, Gujarat 360001', '+91-98765-43212', '2025-01-01 16:28:00+00', 'Online', NULL),
('Monitoring', 39.1, 15.5, '2024-07-20', '2025-01-20', 'Amit Patel', 'Village: Rajkot, District: Rajkot, Gujarat 360001', '+91-98765-43212', '2025-01-01 20:28:00+00', 'Online', NULL),
('Monitoring', 39.3, 16.8, '2024-07-20', '2025-01-20', 'Amit Patel', 'Village: Rajkot, District: Rajkot, Gujarat 360001', '+91-98765-43212', '2025-01-02 08:28:00+00', 'Online', NULL),
('Monitoring', 38.9, 17.2, '2024-07-20', '2025-01-20', 'Amit Patel', 'Village: Rajkot, District: Rajkot, Gujarat 360001', '+91-98765-43212', '2025-01-02 12:28:00+00', 'Online', NULL),
('Monitoring', 39.5, 14.5, '2024-07-20', '2025-01-20', 'Amit Patel', 'Village: Rajkot, District: Rajkot, Gujarat 360001', '+91-98765-43212', '2025-01-02 16:28:00+00', 'Maintainance', NULL),
('Monitoring', 39.0, 15.9, '2024-07-20', '2025-01-20', 'Amit Patel', 'Village: Rajkot, District: Rajkot, Gujarat 360001', '+91-98765-43212', '2025-01-02 20:28:00+00', 'Maintainance', NULL),
('Monitoring', 39.2, 16.3, '2024-07-20', '2025-01-20', 'Amit Patel', 'Village: Rajkot, District: Rajkot, Gujarat 360001', '+91-98765-43212', '2025-01-03 08:28:00+00', 'Online', NULL),
('Monitoring', 38.8, 17.5, '2024-07-20', '2025-01-20', 'Amit Patel', 'Village: Rajkot, District: Rajkot, Gujarat 360001', '+91-98765-43212', '2025-01-03 12:28:00+00', 'Online', NULL),
('Monitoring', 39.6, 14.2, '2024-07-20', '2025-01-20', 'Amit Patel', 'Village: Rajkot, District: Rajkot, Gujarat 360001', '+91-98765-43212', '2025-01-03 16:28:00+00', 'Online', NULL),
('Monitoring', 39.1, 15.7, '2024-07-20', '2025-01-20', 'Amit Patel', 'Village: Rajkot, District: Rajkot, Gujarat 360001', '+91-98765-43212', '2025-01-03 20:28:00+00', 'Online', NULL),
('Monitoring', 39.3, 16.6, '2024-07-20', '2025-01-20', 'Amit Patel', 'Village: Rajkot, District: Rajkot, Gujarat 360001', '+91-98765-43212', '2025-01-04 08:28:00+00', 'Online', NULL),
('Monitoring', 38.9, 17.8, '2024-07-20', '2025-01-20', 'Amit Patel', 'Village: Rajkot, District: Rajkot, Gujarat 360001', '+91-98765-43212', '2025-01-04 12:28:00+00', 'Online', NULL),
('Monitoring', 39.4, 14.9, '2024-07-20', '2025-01-20', 'Amit Patel', 'Village: Rajkot, District: Rajkot, Gujarat 360001', '+91-98765-43212', '2025-01-04 16:28:00+00', 'Online', NULL),
('Monitoring', 39.1, 16.1, '2024-07-20', '2025-01-20', 'Amit Patel', 'Village: Rajkot, District: Rajkot, Gujarat 360001', '+91-98765-43212', '2025-01-05 08:28:00+00', 'Online', NULL),
('Monitoring', 39.3, 16.9, '2024-07-20', '2025-01-20', 'Amit Patel', 'Village: Rajkot, District: Rajkot, Gujarat 360001', '+91-98765-43212', '2025-01-05 12:28:00+00', 'Online', NULL),
('Monitoring', 39.0, 15.4, '2024-07-20', '2025-01-20', 'Amit Patel', 'Village: Rajkot, District: Rajkot, Gujarat 360001', '+91-98765-43212', '2025-01-05 16:28:00+00', 'Online', NULL),
('Monitoring', 39.5, 17.1, '2024-07-20', '2025-01-20', 'Amit Patel', 'Village: Rajkot, District: Rajkot, Gujarat 360001', '+91-98765-43212', '2025-01-05 20:28:00+00', 'Online', NULL),
('Monitoring', 39.2, 15.8, '2024-07-20', '2025-01-20', 'Amit Patel', 'Village: Rajkot, District: Rajkot, Gujarat 360001', '+91-98765-43212', '2025-01-06 08:28:00+00', 'Online', NULL),
('Monitoring', 38.8, 17.3, '2024-07-20', '2025-01-20', 'Amit Patel', 'Village: Rajkot, District: Rajkot, Gujarat 360001', '+91-98765-43212', '2025-01-06 12:28:00+00', 'Online', NULL),
('Monitoring', 39.4, 14.6, '2024-07-20', '2025-01-20', 'Amit Patel', 'Village: Rajkot, District: Rajkot, Gujarat 360001', '+91-98765-43212', '2025-01-06 16:28:00+00', 'Maintainance', NULL),
('Monitoring', 39.1, 16.0, '2024-07-20', '2025-01-20', 'Amit Patel', 'Village: Rajkot, District: Rajkot, Gujarat 360001', '+91-98765-43212', '2025-01-06 20:28:00+00', 'Maintainance', NULL),
('Monitoring', 39.3, 16.7, '2024-07-20', '2025-01-20', 'Amit Patel', 'Village: Rajkot, District: Rajkot, Gujarat 360001', '+91-98765-43212', '2025-01-07 08:28:00+00', 'Online', NULL),
('Monitoring', 39.0, 15.6, '2024-07-20', '2025-01-20', 'Amit Patel', 'Village: Rajkot, District: Rajkot, Gujarat 360001', '+91-98765-43212', '2025-01-07 12:28:00+00', 'Online', NULL),
('Monitoring', 39.6, 17.4, '2024-07-20', '2025-01-20', 'Amit Patel', 'Village: Rajkot, District: Rajkot, Gujarat 360001', '+91-98765-43212', '2025-01-07 16:28:00+00', 'Online', NULL),
('Monitoring', 39.2, 15.3, '2024-07-20', '2025-01-20', 'Amit Patel', 'Village: Rajkot, District: Rajkot, Gujarat 360001', '+91-98765-43212', '2025-01-07 20:28:00+00', 'Online', NULL),
('Monitoring', 39.4, 16.5, '2024-07-20', '2025-01-20', 'Amit Patel', 'Village: Rajkot, District: Rajkot, Gujarat 360001', '+91-98765-43212', '2025-01-08 08:28:00+00', 'Online', NULL),
('Monitoring', 38.8, 17.6, '2024-07-20', '2025-01-20', 'Amit Patel', 'Village: Rajkot, District: Rajkot, Gujarat 360001', '+91-98765-43212', '2025-01-08 12:28:00+00', 'Online', NULL),
('Monitoring', 39.1, 15.1, '2024-07-20', '2025-01-20', 'Amit Patel', 'Village: Rajkot, District: Rajkot, Gujarat 360001', '+91-98765-43212', '2025-01-08 16:28:00+00', 'Online', NULL);

-- COW_004 (Luna) - Healthy Holstein with realistic Indian dairy data
INSERT INTO cow_004_luna (health, temperature, milk_yield, last_vaccinated_date, next_vaccination_date, owner_name, owner_address, owner_phone, last_update, esp32_status, remark) VALUES
('Healthy', 38.3, 22.5, '2024-08-30', '2025-02-28', 'Sunita Devi', 'Village: Ludhiana, District: Ludhiana, Punjab 141001', '+91-98765-43213', '2025-01-01 08:35:00+00', 'Online', NULL),
('Healthy', 38.1, 23.2, '2024-08-30', '2025-02-28', 'Sunita Devi', 'Village: Ludhiana, District: Ludhiana, Punjab 141001', '+91-98765-43213', '2025-01-01 12:35:00+00', 'Online', NULL),
('Healthy', 38.5, 21.8, '2024-08-30', '2025-02-28', 'Sunita Devi', 'Village: Ludhiana, District: Ludhiana, Punjab 141001', '+91-98765-43213', '2025-01-01 16:35:00+00', 'Online', NULL),
('Healthy', 38.2, 24.1, '2024-08-30', '2025-02-28', 'Sunita Devi', 'Village: Ludhiana, District: Ludhiana, Punjab 141001', '+91-98765-43213', '2025-01-01 20:35:00+00', 'Online', NULL),
('Healthy', 38.4, 22.9, '2024-08-30', '2025-02-28', 'Sunita Devi', 'Village: Ludhiana, District: Ludhiana, Punjab 141001', '+91-98765-43213', '2025-01-02 08:35:00+00', 'Online', NULL),
('Healthy', 38.0, 24.5, '2024-08-30', '2025-02-28', 'Sunita Devi', 'Village: Ludhiana, District: Ludhiana, Punjab 141001', '+91-98765-43213', '2025-01-02 12:35:00+00', 'Online', NULL),
('Monitoring', 38.6, 21.2, '2024-08-30', '2025-02-28', 'Sunita Devi', 'Village: Ludhiana, District: Ludhiana, Punjab 141001', '+91-98765-43213', '2025-01-02 16:35:00+00', 'Online', NULL),
('Healthy', 38.3, 23.7, '2024-08-30', '2025-02-28', 'Sunita Devi', 'Village: Ludhiana, District: Ludhiana, Punjab 141001', '+91-98765-43213', '2025-01-02 20:35:00+00', 'Online', NULL),
('Healthy', 38.5, 22.3, '2024-08-30', '2025-02-28', 'Sunita Devi', 'Village: Ludhiana, District: Ludhiana, Punjab 141001', '+91-98765-43213', '2025-01-03 08:35:00+00', 'Online', NULL),
('Healthy', 38.1, 24.8, '2024-08-30', '2025-02-28', 'Sunita Devi', 'Village: Ludhiana, District: Ludhiana, Punjab 141001', '+91-98765-43213', '2025-01-03 12:35:00+00', 'Online', NULL),
('Healthy', 38.7, 21.5, '2024-08-30', '2025-02-28', 'Sunita Devi', 'Village: Ludhiana, District: Ludhiana, Punjab 141001', '+91-98765-43213', '2025-01-03 16:35:00+00', 'Maintainance', NULL),
('Healthy', 38.4, 23.4, '2024-08-30', '2025-02-28', 'Sunita Devi', 'Village: Ludhiana, District: Ludhiana, Punjab 141001', '+91-98765-43213', '2025-01-03 20:35:00+00', 'Maintainance', NULL),
('Healthy', 38.6, 22.6, '2024-08-30', '2025-02-28', 'Sunita Devi', 'Village: Ludhiana, District: Ludhiana, Punjab 141001', '+91-98765-43213', '2025-01-04 08:35:00+00', 'Online', NULL),
('Healthy', 38.2, 24.2, '2024-08-30', '2025-02-28', 'Sunita Devi', 'Village: Ludhiana, District: Ludhiana, Punjab 141001', '+91-98765-43213', '2025-01-04 12:35:00+00', 'Online', NULL),
('Monitoring', 38.8, 21.0, '2024-08-30', '2025-02-28', 'Sunita Devi', 'Village: Ludhiana, District: Ludhiana, Punjab 141001', '+91-98765-43213', '2025-01-04 16:35:00+00', 'Online', NULL),
('Healthy', 38.5, 23.9, '2024-08-30', '2025-02-28', 'Sunita Devi', 'Village: Ludhiana, District: Ludhiana, Punjab 141001', '+91-98765-43213', '2025-01-04 20:35:00+00', 'Online', NULL),
('Healthy', 38.7, 22.1, '2024-08-30', '2025-02-28', 'Sunita Devi', 'Village: Ludhiana, District: Ludhiana, Punjab 141001', '+91-98765-43213', '2025-01-05 08:35:00+00', 'Online', NULL),
('Healthy', 38.3, 24.6, '2024-08-30', '2025-02-28', 'Sunita Devi', 'Village: Ludhiana, District: Ludhiana, Punjab 141001', '+91-98765-43213', '2025-01-05 12:35:00+00', 'Online', NULL),
('Healthy', 38.9, 21.3, '2024-08-30', '2025-02-28', 'Sunita Devi', 'Village: Ludhiana, District: Ludhiana, Punjab 141001', '+91-98765-43213', '2025-01-05 16:35:00+00', 'Online', NULL),
('Healthy', 38.6, 23.6, '2024-08-30', '2025-02-28', 'Sunita Devi', 'Village: Ludhiana, District: Ludhiana, Punjab 141001', '+91-98765-43213', '2025-01-05 20:35:00+00', 'Online', NULL),
('Healthy', 38.8, 22.4, '2024-08-30', '2025-02-28', 'Sunita Devi', 'Village: Ludhiana, District: Ludhiana, Punjab 141001', '+91-98765-43213', '2025-01-06 08:35:00+00', 'Online', NULL),
('Healthy', 38.4, 24.0, '2024-08-30', '2025-02-28', 'Sunita Devi', 'Village: Ludhiana, District: Ludhiana, Punjab 141001', '+91-98765-43213', '2025-01-06 12:35:00+00', 'Online', NULL),
('Monitoring', 39.0, 20.8, '2024-08-30', '2025-02-28', 'Sunita Devi', 'Village: Ludhiana, District: Ludhiana, Punjab 141001', '+91-98765-43213', '2025-01-06 16:35:00+00', 'Maintainance', NULL),
('Healthy', 38.7, 23.8, '2024-08-30', '2025-02-28', 'Sunita Devi', 'Village: Ludhiana, District: Ludhiana, Punjab 141001', '+91-98765-43213', '2025-01-06 20:35:00+00', 'Maintainance', NULL),
('Healthy', 38.9, 21.7, '2024-08-30', '2025-02-28', 'Sunita Devi', 'Village: Ludhiana, District: Ludhiana, Punjab 141001', '+91-98765-43213', '2025-01-07 08:35:00+00', 'Online', NULL),
('Healthy', 38.5, 24.3, '2024-08-30', '2025-02-28', 'Sunita Devi', 'Village: Ludhiana, District: Ludhiana, Punjab 141001', '+91-98765-43213', '2025-01-07 12:35:00+00', 'Online', NULL),
('Healthy', 39.1, 21.1, '2024-08-30', '2025-02-28', 'Sunita Devi', 'Village: Ludhiana, District: Ludhiana, Punjab 141001', '+91-98765-43213', '2025-01-07 16:35:00+00', 'Online', NULL),
('Healthy', 38.8, 23.5, '2024-08-30', '2025-02-28', 'Sunita Devi', 'Village: Ludhiana, District: Ludhiana, Punjab 141001', '+91-98765-43213', '2025-01-07 20:35:00+00', 'Online', NULL),
('Healthy', 39.0, 22.0, '2024-08-30', '2025-02-28', 'Sunita Devi', 'Village: Ludhiana, District: Ludhiana, Punjab 141001', '+91-98765-43213', '2025-01-08 08:35:00+00', 'Online', NULL),
('Healthy', 38.6, 24.4, '2024-08-30', '2025-02-28', 'Sunita Devi', 'Village: Ludhiana, District: Ludhiana, Punjab 141001', '+91-98765-43213', '2025-01-08 12:35:00+00', 'Online', NULL);

-- COW_005 (Ruby) - Sick Hereford with realistic Indian dairy data
INSERT INTO cow_005_ruby (health, temperature, milk_yield, last_vaccinated_date, next_vaccination_date, owner_name, owner_address, owner_phone, last_update, esp32_status, remark) VALUES
('Sick', 40.1, 8.5, '2024-06-15', '2024-12-15', 'Vikram Singh', 'Village: Meerut, District: Meerut, Uttar Pradesh 250001', '+91-98765-43214', '2025-01-01 08:25:00+00', 'Online', 'Under veterinary care'),
('Sick', 40.3, 7.2, '2024-06-15', '2024-12-15', 'Vikram Singh', 'Village: Meerut, District: Meerut, Uttar Pradesh 250001', '+91-98765-43214', '2025-01-01 12:25:00+00', 'Online', 'Under veterinary care'),
('Sick', 40.0, 9.1, '2024-06-15', '2024-12-15', 'Vikram Singh', 'Village: Meerut, District: Meerut, Uttar Pradesh 250001', '+91-98765-43214', '2025-01-01 16:25:00+00', 'Online', 'Under veterinary care'),
('Sick', 40.2, 8.8, '2024-06-15', '2024-12-15', 'Vikram Singh', 'Village: Meerut, District: Meerut, Uttar Pradesh 250001', '+91-98765-43214', '2025-01-01 20:25:00+00', 'Online', 'Under veterinary care'),
('Sick', 40.4, 7.5, '2024-06-15', '2024-12-15', 'Vikram Singh', 'Village: Meerut, District: Meerut, Uttar Pradesh 250001', '+91-98765-43214', '2025-01-02 08:25:00+00', 'Online', 'Under veterinary care'),
('Sick', 39.9, 8.9, '2024-06-15', '2024-12-15', 'Vikram Singh', 'Village: Meerut, District: Meerut, Uttar Pradesh 250001', '+91-98765-43214', '2025-01-02 12:25:00+00', 'Online', 'Under veterinary care'),
('Sick', 40.1, 7.8, '2024-06-15', '2024-12-15', 'Vikram Singh', 'Village: Meerut, District: Meerut, Uttar Pradesh 250001', '+91-98765-43214', '2025-01-02 16:25:00+00', 'Maintainance', 'Under veterinary care'),
('Sick', 40.3, 8.2, '2024-06-15', '2024-12-15', 'Vikram Singh', 'Village: Meerut, District: Meerut, Uttar Pradesh 250001', '+91-98765-43214', '2025-01-02 20:25:00+00', 'Maintainance', 'Under veterinary care'),
('Sick', 40.0, 9.3, '2024-06-15', '2024-12-15', 'Vikram Singh', 'Village: Meerut, District: Meerut, Uttar Pradesh 250001', '+91-98765-43214', '2025-01-03 08:25:00+00', 'Online', 'Under veterinary care'),
('Sick', 39.8, 7.6, '2024-06-15', '2024-12-15', 'Vikram Singh', 'Village: Meerut, District: Meerut, Uttar Pradesh 250001', '+91-98765-43214', '2025-01-03 12:25:00+00', 'Online', 'Under veterinary care'),
('Sick', 40.2, 8.7, '2024-06-15', '2024-12-15', 'Vikram Singh', 'Village: Meerut, District: Meerut, Uttar Pradesh 250001', '+91-98765-43214', '2025-01-03 16:25:00+00', 'Online', 'Under veterinary care'),
('Sick', 40.1, 8.1, '2024-06-15', '2024-12-15', 'Vikram Singh', 'Village: Meerut, District: Meerut, Uttar Pradesh 250001', '+91-98765-43214', '2025-01-03 20:25:00+00', 'Online', 'Under veterinary care'),
('Sick', 40.3, 7.9, '2024-06-15', '2024-12-15', 'Vikram Singh', 'Village: Meerut, District: Meerut, Uttar Pradesh 250001', '+91-98765-43214', '2025-01-04 08:25:00+00', 'Online', 'Under veterinary care'),
('Sick', 39.9, 9.0, '2024-06-15', '2024-12-15', 'Vikram Singh', 'Village: Meerut, District: Meerut, Uttar Pradesh 250001', '+91-98765-43214', '2025-01-04 12:25:00+00', 'Online', 'Under veterinary care'),
('Sick', 40.0, 8.4, '2024-06-15', '2024-12-15', 'Vikram Singh', 'Village: Meerut, District: Meerut, Uttar Pradesh 250001', '+91-98765-43214', '2025-01-04 16:25:00+00', 'Online', 'Under veterinary care'),
('Sick', 40.2, 7.7, '2024-06-15', '2024-12-15', 'Vikram Singh', 'Village: Meerut, District: Meerut, Uttar Pradesh 250001', '+91-98765-43214', '2025-01-04 20:25:00+00', 'Online', 'Under veterinary care'),
('Sick', 40.4, 8.6, '2024-06-15', '2024-12-15', 'Vikram Singh', 'Village: Meerut, District: Meerut, Uttar Pradesh 250001', '+91-98765-43214', '2025-01-05 08:25:00+00', 'Online', 'Under veterinary care'),
('Sick', 39.8, 9.2, '2024-06-15', '2024-12-15', 'Vikram Singh', 'Village: Meerut, District: Meerut, Uttar Pradesh 250001', '+91-98765-43214', '2025-01-05 12:25:00+00', 'Online', 'Under veterinary care'),
('Sick', 40.1, 7.4, '2024-06-15', '2024-12-15', 'Vikram Singh', 'Village: Meerut, District: Meerut, Uttar Pradesh 250001', '+91-98765-43214', '2025-01-05 16:25:00+00', 'Online', 'Under veterinary care'),
('Sick', 40.3, 8.3, '2024-06-15', '2024-12-15', 'Vikram Singh', 'Village: Meerut, District: Meerut, Uttar Pradesh 250001', '+91-98765-43214', '2025-01-05 20:25:00+00', 'Online', 'Under veterinary care'),
('Sick', 40.0, 7.1, '2024-06-15', '2024-12-15', 'Vikram Singh', 'Village: Meerut, District: Meerut, Uttar Pradesh 250001', '+91-98765-43214', '2025-01-06 08:25:00+00', 'Online', 'Under veterinary care'),
('Sick', 39.9, 8.7, '2024-06-15', '2024-12-15', 'Vikram Singh', 'Village: Meerut, District: Meerut, Uttar Pradesh 250001', '+91-98765-43214', '2025-01-06 12:25:00+00', 'Online', 'Under veterinary care'),
('Sick', 40.2, 7.3, '2024-06-15', '2024-12-15', 'Vikram Singh', 'Village: Meerut, District: Meerut, Uttar Pradesh 250001', '+91-98765-43214', '2025-01-06 16:25:00+00', 'Maintainance', 'Under veterinary care'),
('Sick', 40.1, 8.9, '2024-06-15', '2024-12-15', 'Vikram Singh', 'Village: Meerut, District: Meerut, Uttar Pradesh 250001', '+91-98765-43214', '2025-01-06 20:25:00+00', 'Maintainance', 'Under veterinary care'),
('Sick', 40.3, 7.8, '2024-06-15', '2024-12-15', 'Vikram Singh', 'Village: Meerut, District: Meerut, Uttar Pradesh 250001', '+91-98765-43214', '2025-01-07 08:25:00+00', 'Online', 'Under veterinary care'),
('Sick', 39.8, 9.4, '2024-06-15', '2024-12-15', 'Vikram Singh', 'Village: Meerut, District: Meerut, Uttar Pradesh 250001', '+91-98765-43214', '2025-01-07 12:25:00+00', 'Online', 'Under veterinary care'),
('Sick', 40.0, 8.0, '2024-06-15', '2024-12-15', 'Vikram Singh', 'Village: Meerut, District: Meerut, Uttar Pradesh 250001', '+91-98765-43214', '2025-01-07 16:25:00+00', 'Online', 'Under veterinary care'),
('Sick', 40.2, 7.6, '2024-06-15', '2024-12-15', 'Vikram Singh', 'Village: Meerut, District: Meerut, Uttar Pradesh 250001', '+91-98765-43214', '2025-01-07 20:25:00+00', 'Online', 'Under veterinary care'),
('Sick', 40.4, 8.5, '2024-06-15', '2024-12-15', 'Vikram Singh', 'Village: Meerut, District: Meerut, Uttar Pradesh 250001', '+91-98765-43214', '2025-01-08 08:25:00+00', 'Online', 'Under veterinary care'),
('Sick', 39.9, 7.9, '2024-06-15', '2024-12-15', 'Vikram Singh', 'Village: Meerut, District: Meerut, Uttar Pradesh 250001', '+91-98765-43214', '2025-01-08 12:25:00+00', 'Online', 'Under veterinary care');

-- COW_006 (Stella) - Healthy Simmental with realistic Indian dairy data
INSERT INTO cow_006_stella (health, temperature, milk_yield, last_vaccinated_date, next_vaccination_date, owner_name, owner_address, owner_phone, last_update, esp32_status, remark) VALUES
('Healthy', 38.6, 28.5, '2024-09-10', '2025-03-10', 'Deepak Yadav', 'Village: Karnal, District: Karnal, Haryana 132001', '+91-98765-43215', '2025-01-01 08:33:00+00', 'Maintainance', NULL),
('Healthy', 38.4, 29.2, '2024-09-10', '2025-03-10', 'Deepak Yadav', 'Village: Karnal, District: Karnal, Haryana 132001', '+91-98765-43215', '2025-01-01 12:33:00+00', 'Maintainance', NULL),
('Healthy', 38.8, 27.8, '2024-09-10', '2025-03-10', 'Deepak Yadav', 'Village: Karnal, District: Karnal, Haryana 132001', '+91-98765-43215', '2025-01-01 16:33:00+00', 'Maintainance', NULL),
('Healthy', 38.5, 29.8, '2024-09-10', '2025-03-10', 'Deepak Yadav', 'Village: Karnal, District: Karnal, Haryana 132001', '+91-98765-43215', '2025-01-01 20:33:00+00', 'Maintainance', NULL),
('Healthy', 38.7, 28.1, '2024-09-10', '2025-03-10', 'Deepak Yadav', 'Village: Karnal, District: Karnal, Haryana 132001', '+91-98765-43215', '2025-01-02 08:33:00+00', 'Maintainance', NULL),
('Healthy', 38.3, 30.1, '2024-09-10', '2025-03-10', 'Deepak Yadav', 'Village: Karnal, District: Karnal, Haryana 132001', '+91-98765-43215', '2025-01-02 12:33:00+00', 'Maintainance', NULL),
('Healthy', 38.9, 27.5, '2024-09-10', '2025-03-10', 'Deepak Yadav', 'Village: Karnal, District: Karnal, Haryana 132001', '+91-98765-43215', '2025-01-02 16:33:00+00', 'Online', NULL),
('Healthy', 38.6, 29.5, '2024-09-10', '2025-03-10', 'Deepak Yadav', 'Village: Karnal, District: Karnal, Haryana 132001', '+91-98765-43215', '2025-01-02 20:33:00+00', 'Online', NULL),
('Healthy', 38.8, 28.3, '2024-09-10', '2025-03-10', 'Deepak Yadav', 'Village: Karnal, District: Karnal, Haryana 132001', '+91-98765-43215', '2025-01-03 08:33:00+00', 'Online', NULL),
('Healthy', 38.4, 29.9, '2024-09-10', '2025-03-10', 'Deepak Yadav', 'Village: Karnal, District: Karnal, Haryana 132001', '+91-98765-43215', '2025-01-03 12:33:00+00', 'Online', NULL),
('Healthy', 39.0, 27.2, '2024-09-10', '2025-03-10', 'Deepak Yadav', 'Village: Karnal, District: Karnal, Haryana 132001', '+91-98765-43215', '2025-01-03 16:33:00+00', 'Online', NULL),
('Healthy', 38.7, 29.6, '2024-09-10', '2025-03-10', 'Deepak Yadav', 'Village: Karnal, District: Karnal, Haryana 132001', '+91-98765-43215', '2025-01-03 20:33:00+00', 'Online', NULL),
('Healthy', 38.9, 28.7, '2024-09-10', '2025-03-10', 'Deepak Yadav', 'Village: Karnal, District: Karnal, Haryana 132001', '+91-98765-43215', '2025-01-04 08:33:00+00', 'Online', NULL),
('Healthy', 38.5, 30.3, '2024-09-10', '2025-03-10', 'Deepak Yadav', 'Village: Karnal, District: Karnal, Haryana 132001', '+91-98765-43215', '2025-01-04 12:33:00+00', 'Online', NULL),
('Healthy', 39.1, 27.9, '2024-09-10', '2025-03-10', 'Deepak Yadav', 'Village: Karnal, District: Karnal, Haryana 132001', '+91-98765-43215', '2025-01-04 16:33:00+00', 'Online', NULL),
('Healthy', 38.8, 29.4, '2024-09-10', '2025-03-10', 'Deepak Yadav', 'Village: Karnal, District: Karnal, Haryana 132001', '+91-98765-43215', '2025-01-04 20:33:00+00', 'Online', NULL),
('Healthy', 39.0, 28.0, '2024-09-10', '2025-03-10', 'Deepak Yadav', 'Village: Karnal, District: Karnal, Haryana 132001', '+91-98765-43215', '2025-01-05 08:33:00+00', 'Online', NULL),
('Healthy', 38.6, 30.0, '2024-09-10', '2025-03-10', 'Deepak Yadav', 'Village: Karnal, District: Karnal, Haryana 132001', '+91-98765-43215', '2025-01-05 12:33:00+00', 'Online', NULL),
('Healthy', 39.2, 27.6, '2024-09-10', '2025-03-10', 'Deepak Yadav', 'Village: Karnal, District: Karnal, Haryana 132001', '+91-98765-43215', '2025-01-05 16:33:00+00', 'Online', NULL),
('Healthy', 38.9, 29.7, '2024-09-10', '2025-03-10', 'Deepak Yadav', 'Village: Karnal, District: Karnal, Haryana 132001', '+91-98765-43215', '2025-01-05 20:33:00+00', 'Online', NULL),
('Healthy', 39.1, 28.4, '2024-09-10', '2025-03-10', 'Deepak Yadav', 'Village: Karnal, District: Karnal, Haryana 132001', '+91-98765-43215', '2025-01-06 08:33:00+00', 'Online', NULL),
('Healthy', 38.7, 30.2, '2024-09-10', '2025-03-10', 'Deepak Yadav', 'Village: Karnal, District: Karnal, Haryana 132001', '+91-98765-43215', '2025-01-06 12:33:00+00', 'Online', NULL),
('Healthy', 39.3, 27.3, '2024-09-10', '2025-03-10', 'Deepak Yadav', 'Village: Karnal, District: Karnal, Haryana 132001', '+91-98765-43215', '2025-01-06 16:33:00+00', 'Maintainance', NULL),
('Healthy', 39.0, 29.8, '2024-09-10', '2025-03-10', 'Deepak Yadav', 'Village: Karnal, District: Karnal, Haryana 132001', '+91-98765-43215', '2025-01-06 20:33:00+00', 'Maintainance', NULL),
('Healthy', 39.2, 28.6, '2024-09-10', '2025-03-10', 'Deepak Yadav', 'Village: Karnal, District: Karnal, Haryana 132001', '+91-98765-43215', '2025-01-07 08:33:00+00', 'Online', NULL),
('Healthy', 38.8, 30.4, '2024-09-10', '2025-03-10', 'Deepak Yadav', 'Village: Karnal, District: Karnal, Haryana 132001', '+91-98765-43215', '2025-01-07 12:33:00+00', 'Online', NULL),
('Healthy', 39.4, 27.7, '2024-09-10', '2025-03-10', 'Deepak Yadav', 'Village: Karnal, District: Karnal, Haryana 132001', '+91-98765-43215', '2025-01-07 16:33:00+00', 'Online', NULL),
('Healthy', 39.1, 29.5, '2024-09-10', '2025-03-10', 'Deepak Yadav', 'Village: Karnal, District: Karnal, Haryana 132001', '+91-98765-43215', '2025-01-07 20:33:00+00', 'Online', NULL),
('Healthy', 39.3, 28.2, '2024-09-10', '2025-03-10', 'Deepak Yadav', 'Village: Karnal, District: Karnal, Haryana 132001', '+91-98765-43215', '2025-01-08 08:33:00+00', 'Online', NULL),
('Healthy', 38.9, 30.1, '2024-09-10', '2025-03-10', 'Deepak Yadav', 'Village: Karnal, District: Karnal, Haryana 132001', '+91-98765-43215', '2025-01-08 12:33:00+00', 'Online', NULL);

-- COW_007 (Nala) - Pregnant Charolais with realistic Indian dairy data
INSERT INTO cow_007_nala (health, temperature, milk_yield, last_vaccinated_date, next_vaccination_date, owner_name, owner_address, owner_phone, last_update, esp32_status, remark) VALUES
('Pregnant', 38.9, 16.5, '2024-08-25', '2025-02-25', 'Ramesh Gupta', 'Village: Hisar, District: Hisar, Haryana 125001', '+91-98765-43216', '2025-01-01 08:29:00+00', 'Online', NULL),
('Pregnant', 39.0, 17.2, '2024-08-25', '2025-02-25', 'Ramesh Gupta', 'Village: Hisar, District: Hisar, Haryana 125001', '+91-98765-43216', '2025-01-01 12:29:00+00', 'Online', NULL),
('Pregnant', 38.8, 15.8, '2024-08-25', '2025-02-25', 'Ramesh Gupta', 'Village: Hisar, District: Hisar, Haryana 125001', '+91-98765-43216', '2025-01-01 16:29:00+00', 'Online', NULL),
('Pregnant', 38.7, 17.9, '2024-08-25', '2025-02-25', 'Ramesh Gupta', 'Village: Hisar, District: Hisar, Haryana 125001', '+91-98765-43216', '2025-01-01 20:29:00+00', 'Online', NULL),
('Pregnant', 38.9, 16.8, '2024-08-25', '2025-02-25', 'Ramesh Gupta', 'Village: Hisar, District: Hisar, Haryana 125001', '+91-98765-43216', '2025-01-02 08:29:00+00', 'Online', NULL),
('Pregnant', 38.6, 18.1, '2024-08-25', '2025-02-25', 'Ramesh Gupta', 'Village: Hisar, District: Hisar, Haryana 125001', '+91-98765-43216', '2025-01-02 12:29:00+00', 'Online', NULL),
('Pregnant', 39.1, 15.5, '2024-08-25', '2025-02-25', 'Ramesh Gupta', 'Village: Hisar, District: Hisar, Haryana 125001', '+91-98765-43216', '2025-01-02 16:29:00+00', 'Maintainance', NULL),
('Pregnant', 38.8, 17.6, '2024-08-25', '2025-02-25', 'Ramesh Gupta', 'Village: Hisar, District: Hisar, Haryana 125001', '+91-98765-43216', '2025-01-02 20:29:00+00', 'Maintainance', NULL),
('Pregnant', 39.0, 16.9, '2024-08-25', '2025-02-25', 'Ramesh Gupta', 'Village: Hisar, District: Hisar, Haryana 125001', '+91-98765-43216', '2025-01-03 08:29:00+00', 'Online', NULL),
('Pregnant', 38.7, 18.3, '2024-08-25', '2025-02-25', 'Ramesh Gupta', 'Village: Hisar, District: Hisar, Haryana 125001', '+91-98765-43216', '2025-01-03 12:29:00+00', 'Online', NULL),
('Pregnant', 39.2, 15.2, '2024-08-25', '2025-02-25', 'Ramesh Gupta', 'Village: Hisar, District: Hisar, Haryana 125001', '+91-98765-43216', '2025-01-03 16:29:00+00', 'Online', NULL),
('Pregnant', 38.9, 17.8, '2024-08-25', '2025-02-25', 'Ramesh Gupta', 'Village: Hisar, District: Hisar, Haryana 125001', '+91-98765-43216', '2025-01-03 20:29:00+00', 'Online', NULL),
('Pregnant', 39.1, 16.2, '2024-08-25', '2025-02-25', 'Ramesh Gupta', 'Village: Hisar, District: Hisar, Haryana 125001', '+91-98765-43216', '2025-01-04 08:29:00+00', 'Online', NULL),
('Pregnant', 38.8, 18.0, '2024-08-25', '2025-02-25', 'Ramesh Gupta', 'Village: Hisar, District: Hisar, Haryana 125001', '+91-98765-43216', '2025-01-04 12:29:00+00', 'Online', NULL),
('Pregnant', 39.0, 16.0, '2024-08-25', '2025-02-25', 'Ramesh Gupta', 'Village: Hisar, District: Hisar, Haryana 125001', '+91-98765-43216', '2025-01-04 16:29:00+00', 'Online', NULL),
('Pregnant', 38.9, 17.9, '2024-08-25', '2025-02-25', 'Ramesh Gupta', 'Village: Hisar, District: Hisar, Haryana 125001', '+91-98765-43216', '2025-01-04 20:29:00+00', 'Online', NULL),
('Pregnant', 39.1, 16.7, '2024-08-25', '2025-02-25', 'Ramesh Gupta', 'Village: Hisar, District: Hisar, Haryana 125001', '+91-98765-43216', '2025-01-05 08:29:00+00', 'Online', NULL),
('Pregnant', 38.8, 18.2, '2024-08-25', '2025-02-25', 'Ramesh Gupta', 'Village: Hisar, District: Hisar, Haryana 125001', '+91-98765-43216', '2025-01-05 12:29:00+00', 'Online', NULL),
('Pregnant', 39.2, 15.7, '2024-08-25', '2025-02-25', 'Ramesh Gupta', 'Village: Hisar, District: Hisar, Haryana 125001', '+91-98765-43216', '2025-01-05 16:29:00+00', 'Online', NULL),
('Pregnant', 38.9, 17.5, '2024-08-25', '2025-02-25', 'Ramesh Gupta', 'Village: Hisar, District: Hisar, Haryana 125001', '+91-98765-43216', '2025-01-05 20:29:00+00', 'Online', NULL),
('Pregnant', 39.0, 16.4, '2024-08-25', '2025-02-25', 'Ramesh Gupta', 'Village: Hisar, District: Hisar, Haryana 125001', '+91-98765-43216', '2025-01-06 08:29:00+00', 'Online', NULL),
('Pregnant', 38.7, 18.4, '2024-08-25', '2025-02-25', 'Ramesh Gupta', 'Village: Hisar, District: Hisar, Haryana 125001', '+91-98765-43216', '2025-01-06 12:29:00+00', 'Online', NULL),
('Pregnant', 39.3, 15.3, '2024-08-25', '2025-02-25', 'Ramesh Gupta', 'Village: Hisar, District: Hisar, Haryana 125001', '+91-98765-43216', '2025-01-06 16:29:00+00', 'Maintainance', NULL),
('Pregnant', 39.0, 17.7, '2024-08-25', '2025-02-25', 'Ramesh Gupta', 'Village: Hisar, District: Hisar, Haryana 125001', '+91-98765-43216', '2025-01-06 20:29:00+00', 'Maintainance', NULL),
('Pregnant', 39.2, 16.1, '2024-08-25', '2025-02-25', 'Ramesh Gupta', 'Village: Hisar, District: Hisar, Haryana 125001', '+91-98765-43216', '2025-01-07 08:29:00+00', 'Online', NULL),
('Pregnant', 38.9, 18.5, '2024-08-25', '2025-02-25', 'Ramesh Gupta', 'Village: Hisar, District: Hisar, Haryana 125001', '+91-98765-43216', '2025-01-07 12:29:00+00', 'Online', NULL),
('Pregnant', 39.4, 15.6, '2024-08-25', '2025-02-25', 'Ramesh Gupta', 'Village: Hisar, District: Hisar, Haryana 125001', '+91-98765-43216', '2025-01-07 16:29:00+00', 'Online', NULL),
('Pregnant', 39.1, 17.4, '2024-08-25', '2025-02-25', 'Ramesh Gupta', 'Village: Hisar, District: Hisar, Haryana 125001', '+91-98765-43216', '2025-01-07 20:29:00+00', 'Online', NULL),
('Pregnant', 39.3, 16.3, '2024-08-25', '2025-02-25', 'Ramesh Gupta', 'Village: Hisar, District: Hisar, Haryana 125001', '+91-98765-43216', '2025-01-08 08:29:00+00', 'Online', NULL),
('Pregnant', 39.0, 17.6, '2024-08-25', '2025-02-25', 'Ramesh Gupta', 'Village: Hisar, District: Hisar, Haryana 125001', '+91-98765-43216', '2025-01-08 12:29:00+00', 'Online', NULL);

-- COW_008 (Zoe) - Monitoring Holstein with realistic Indian dairy data
INSERT INTO cow_008_zoe (health, temperature, milk_yield, last_vaccinated_date, next_vaccination_date, owner_name, owner_address, owner_phone, last_update, esp32_status, remark) VALUES
('Monitoring', 39.0, 12.5, '2024-07-05', '2025-01-05', 'Suresh Kumar', 'Village: Rohtak, District: Rohtak, Haryana 124001', '+91-98765-43217', '2025-01-01 08:31:00+00', 'Offline', NULL),
('Monitoring', 38.8, 13.2, '2024-07-05', '2025-01-05', 'Suresh Kumar', 'Village: Rohtak, District: Rohtak, Haryana 124001', '+91-98765-43217', '2025-01-01 12:31:00+00', 'Offline', NULL),
('Monitoring', 39.2, 11.8, '2024-07-05', '2025-01-05', 'Suresh Kumar', 'Village: Rohtak, District: Rohtak, Haryana 124001', '+91-98765-43217', '2025-01-01 16:31:00+00', 'Offline', NULL),
('Monitoring', 38.9, 13.5, '2024-07-05', '2025-01-05', 'Suresh Kumar', 'Village: Rohtak, District: Rohtak, Haryana 124001', '+91-98765-43217', '2025-01-01 20:31:00+00', 'Offline', NULL),
('Monitoring', 39.1, 12.8, '2024-07-05', '2025-01-05', 'Suresh Kumar', 'Village: Rohtak, District: Rohtak, Haryana 124001', '+91-98765-43217', '2025-01-02 08:31:00+00', 'Offline', NULL),
('Monitoring', 38.7, 13.8, '2024-07-05', '2025-01-05', 'Suresh Kumar', 'Village: Rohtak, District: Rohtak, Haryana 124001', '+91-98765-43217', '2025-01-02 12:31:00+00', 'Offline', NULL),
('Monitoring', 39.3, 11.5, '2024-07-05', '2025-01-05', 'Suresh Kumar', 'Village: Rohtak, District: Rohtak, Haryana 124001', '+91-98765-43217', '2025-01-02 16:31:00+00', 'Online', NULL),
('Monitoring', 39.0, 13.1, '2024-07-05', '2025-01-05', 'Suresh Kumar', 'Village: Rohtak, District: Rohtak, Haryana 124001', '+91-98765-43217', '2025-01-02 20:31:00+00', 'Online', NULL),
('Monitoring', 39.2, 12.3, '2024-07-05', '2025-01-05', 'Suresh Kumar', 'Village: Rohtak, District: Rohtak, Haryana 124001', '+91-98765-43217', '2025-01-03 08:31:00+00', 'Online', NULL),
('Monitoring', 38.8, 13.9, '2024-07-05', '2025-01-05', 'Suresh Kumar', 'Village: Rohtak, District: Rohtak, Haryana 124001', '+91-98765-43217', '2025-01-03 12:31:00+00', 'Online', NULL),
('Monitoring', 39.4, 11.2, '2024-07-05', '2025-01-05', 'Suresh Kumar', 'Village: Rohtak, District: Rohtak, Haryana 124001', '+91-98765-43217', '2025-01-03 16:31:00+00', 'Online', NULL),
('Monitoring', 39.1, 13.6, '2024-07-05', '2025-01-05', 'Suresh Kumar', 'Village: Rohtak, District: Rohtak, Haryana 124001', '+91-98765-43217', '2025-01-03 20:31:00+00', 'Online', NULL),
('Monitoring', 39.3, 12.1, '2024-07-05', '2025-01-05', 'Suresh Kumar', 'Village: Rohtak, District: Rohtak, Haryana 124001', '+91-98765-43217', '2025-01-04 08:31:00+00', 'Online', NULL),
('Monitoring', 38.9, 14.0, '2024-07-05', '2025-01-05', 'Suresh Kumar', 'Village: Rohtak, District: Rohtak, Haryana 124001', '+91-98765-43217', '2025-01-04 12:31:00+00', 'Online', NULL),
('Monitoring', 39.5, 11.0, '2024-07-05', '2025-01-05', 'Suresh Kumar', 'Village: Rohtak, District: Rohtak, Haryana 124001', '+91-98765-43217', '2025-01-04 16:31:00+00', 'Online', NULL),
('Monitoring', 39.2, 13.4, '2024-07-05', '2025-01-05', 'Suresh Kumar', 'Village: Rohtak, District: Rohtak, Haryana 124001', '+91-98765-43217', '2025-01-04 20:31:00+00', 'Online', NULL),
('Monitoring', 39.4, 12.6, '2024-07-05', '2025-01-05', 'Suresh Kumar', 'Village: Rohtak, District: Rohtak, Haryana 124001', '+91-98765-43217', '2025-01-05 08:31:00+00', 'Online', NULL),
('Monitoring', 39.0, 13.7, '2024-07-05', '2025-01-05', 'Suresh Kumar', 'Village: Rohtak, District: Rohtak, Haryana 124001', '+91-98765-43217', '2025-01-05 12:31:00+00', 'Online', NULL),
('Monitoring', 39.6, 11.3, '2024-07-05', '2025-01-05', 'Suresh Kumar', 'Village: Rohtak, District: Rohtak, Haryana 124001', '+91-98765-43217', '2025-01-05 16:31:00+00', 'Online', NULL),
('Monitoring', 39.3, 13.2, '2024-07-05', '2025-01-05', 'Suresh Kumar', 'Village: Rohtak, District: Rohtak, Haryana 124001', '+91-98765-43217', '2025-01-05 20:31:00+00', 'Online', NULL),
('Monitoring', 39.5, 12.4, '2024-07-05', '2025-01-05', 'Suresh Kumar', 'Village: Rohtak, District: Rohtak, Haryana 124001', '+91-98765-43217', '2025-01-06 08:31:00+00', 'Online', NULL),
('Monitoring', 39.1, 13.8, '2024-07-05', '2025-01-05', 'Suresh Kumar', 'Village: Rohtak, District: Rohtak, Haryana 124001', '+91-98765-43217', '2025-01-06 12:31:00+00', 'Online', NULL),
('Monitoring', 39.7, 11.1, '2024-07-05', '2025-01-05', 'Suresh Kumar', 'Village: Rohtak, District: Rohtak, Haryana 124001', '+91-98765-43217', '2025-01-06 16:31:00+00', 'Offline', NULL),
('Monitoring', 39.4, 13.5, '2024-07-05', '2025-01-05', 'Suresh Kumar', 'Village: Rohtak, District: Rohtak, Haryana 124001', '+91-98765-43217', '2025-01-06 20:31:00+00', 'Offline', NULL),
('Monitoring', 39.6, 12.2, '2024-07-05', '2025-01-05', 'Suresh Kumar', 'Village: Rohtak, District: Rohtak, Haryana 124001', '+91-98765-43217', '2025-01-07 08:31:00+00', 'Online', NULL),
('Monitoring', 39.2, 13.9, '2024-07-05', '2025-01-05', 'Suresh Kumar', 'Village: Rohtak, District: Rohtak, Haryana 124001', '+91-98765-43217', '2025-01-07 12:31:00+00', 'Online', NULL),
('Monitoring', 39.8, 11.4, '2024-07-05', '2025-01-05', 'Suresh Kumar', 'Village: Rohtak, District: Rohtak, Haryana 124001', '+91-98765-43217', '2025-01-07 16:31:00+00', 'Online', NULL),
('Monitoring', 39.5, 13.3, '2024-07-05', '2025-01-05', 'Suresh Kumar', 'Village: Rohtak, District: Rohtak, Haryana 124001', '+91-98765-43217', '2025-01-07 20:31:00+00', 'Online', NULL),
('Monitoring', 39.7, 12.0, '2024-07-05', '2025-01-05', 'Suresh Kumar', 'Village: Rohtak, District: Rohtak, Haryana 124001', '+91-98765-43217', '2025-01-08 08:31:00+00', 'Online', NULL),
('Monitoring', 39.3, 13.6, '2024-07-05', '2025-01-05', 'Suresh Kumar', 'Village: Rohtak, District: Rohtak, Haryana 124001', '+91-98765-43217', '2025-01-08 12:31:00+00', 'Online', NULL);

-- COW_009 (Mia) - Healthy Jersey with realistic Indian dairy data
INSERT INTO cow_009_mia (health, temperature, milk_yield, last_vaccinated_date, next_vaccination_date, owner_name, owner_address, owner_phone, last_update, esp32_status, remark) VALUES
('Healthy', 38.4, 20.5, '2024-09-15', '2025-03-15', 'Anita Verma', 'Village: Panipat, District: Panipat, Haryana 132103', '+91-98765-43218', '2025-01-01 08:34:00+00', 'Error', NULL),
('Healthy', 38.2, 21.2, '2024-09-15', '2025-03-15', 'Anita Verma', 'Village: Panipat, District: Panipat, Haryana 132103', '+91-98765-43218', '2025-01-01 12:34:00+00', 'Error', NULL),
('Healthy', 38.6, 19.8, '2024-09-15', '2025-03-15', 'Anita Verma', 'Village: Panipat, District: Panipat, Haryana 132103', '+91-98765-43218', '2025-01-01 16:34:00+00', 'Error', NULL),
('Healthy', 38.3, 21.8, '2024-09-15', '2025-03-15', 'Anita Verma', 'Village: Panipat, District: Panipat, Haryana 132103', '+91-98765-43218', '2025-01-01 20:34:00+00', 'Error', NULL),
('Healthy', 38.5, 20.1, '2024-09-15', '2025-03-15', 'Anita Verma', 'Village: Panipat, District: Panipat, Haryana 132103', '+91-98765-43218', '2025-01-02 08:34:00+00', 'Error', NULL),
('Healthy', 38.1, 22.5, '2024-09-15', '2025-03-15', 'Anita Verma', 'Village: Panipat, District: Panipat, Haryana 132103', '+91-98765-43218', '2025-01-02 12:34:00+00', 'Error', NULL),
('Healthy', 38.7, 19.2, '2024-09-15', '2025-03-15', 'Anita Verma', 'Village: Panipat, District: Panipat, Haryana 132103', '+91-98765-43218', '2025-01-02 16:34:00+00', 'Online', NULL),
('Healthy', 38.4, 21.5, '2024-09-15', '2025-03-15', 'Anita Verma', 'Village: Panipat, District: Panipat, Haryana 132103', '+91-98765-43218', '2025-01-02 20:34:00+00', 'Online', NULL),
('Healthy', 38.6, 20.3, '2024-09-15', '2025-03-15', 'Anita Verma', 'Village: Panipat, District: Panipat, Haryana 132103', '+91-98765-43218', '2025-01-03 08:34:00+00', 'Online', NULL),
('Healthy', 38.2, 22.1, '2024-09-15', '2025-03-15', 'Anita Verma', 'Village: Panipat, District: Panipat, Haryana 132103', '+91-98765-43218', '2025-01-03 12:34:00+00', 'Online', NULL),
('Healthy', 38.8, 19.5, '2024-09-15', '2025-03-15', 'Anita Verma', 'Village: Panipat, District: Panipat, Haryana 132103', '+91-98765-43218', '2025-01-03 16:34:00+00', 'Online', NULL),
('Healthy', 38.5, 21.7, '2024-09-15', '2025-03-15', 'Anita Verma', 'Village: Panipat, District: Panipat, Haryana 132103', '+91-98765-43218', '2025-01-03 20:34:00+00', 'Online', NULL),
('Healthy', 38.7, 20.6, '2024-09-15', '2025-03-15', 'Anita Verma', 'Village: Panipat, District: Panipat, Haryana 132103', '+91-98765-43218', '2025-01-04 08:34:00+00', 'Online', NULL),
('Healthy', 38.3, 22.3, '2024-09-15', '2025-03-15', 'Anita Verma', 'Village: Panipat, District: Panipat, Haryana 132103', '+91-98765-43218', '2025-01-04 12:34:00+00', 'Online', NULL),
('Healthy', 38.9, 19.9, '2024-09-15', '2025-03-15', 'Anita Verma', 'Village: Panipat, District: Panipat, Haryana 132103', '+91-98765-43218', '2025-01-04 16:34:00+00', 'Online', NULL),
('Healthy', 38.6, 21.4, '2024-09-15', '2025-03-15', 'Anita Verma', 'Village: Panipat, District: Panipat, Haryana 132103', '+91-98765-43218', '2025-01-04 20:34:00+00', 'Online', NULL),
('Healthy', 38.8, 20.0, '2024-09-15', '2025-03-15', 'Anita Verma', 'Village: Panipat, District: Panipat, Haryana 132103', '+91-98765-43218', '2025-01-05 08:34:00+00', 'Online', NULL),
('Healthy', 38.4, 22.6, '2024-09-15', '2025-03-15', 'Anita Verma', 'Village: Panipat, District: Panipat, Haryana 132103', '+91-98765-43218', '2025-01-05 12:34:00+00', 'Online', NULL),
('Healthy', 39.0, 19.6, '2024-09-15', '2025-03-15', 'Anita Verma', 'Village: Panipat, District: Panipat, Haryana 132103', '+91-98765-43218', '2025-01-05 16:34:00+00', 'Online', NULL),
('Healthy', 38.7, 21.6, '2024-09-15', '2025-03-15', 'Anita Verma', 'Village: Panipat, District: Panipat, Haryana 132103', '+91-98765-43218', '2025-01-05 20:34:00+00', 'Online', NULL),
('Healthy', 38.9, 20.4, '2024-09-15', '2025-03-15', 'Anita Verma', 'Village: Panipat, District: Panipat, Haryana 132103', '+91-98765-43218', '2025-01-06 08:34:00+00', 'Online', NULL),
('Healthy', 38.5, 22.0, '2024-09-15', '2025-03-15', 'Anita Verma', 'Village: Panipat, District: Panipat, Haryana 132103', '+91-98765-43218', '2025-01-06 12:34:00+00', 'Online', NULL),
('Healthy', 39.1, 19.3, '2024-09-15', '2025-03-15', 'Anita Verma', 'Village: Panipat, District: Panipat, Haryana 132103', '+91-98765-43218', '2025-01-06 16:34:00+00', 'Error', NULL),
('Healthy', 38.8, 21.9, '2024-09-15', '2025-03-15', 'Anita Verma', 'Village: Panipat, District: Panipat, Haryana 132103', '+91-98765-43218', '2025-01-06 20:34:00+00', 'Error', NULL),
('Healthy', 39.0, 20.2, '2024-09-15', '2025-03-15', 'Anita Verma', 'Village: Panipat, District: Panipat, Haryana 132103', '+91-98765-43218', '2025-01-07 08:34:00+00', 'Online', NULL),
('Healthy', 38.6, 22.4, '2024-09-15', '2025-03-15', 'Anita Verma', 'Village: Panipat, District: Panipat, Haryana 132103', '+91-98765-43218', '2025-01-07 12:34:00+00', 'Online', NULL),
('Healthy', 39.2, 19.7, '2024-09-15', '2025-03-15', 'Anita Verma', 'Village: Panipat, District: Panipat, Haryana 132103', '+91-98765-43218', '2025-01-07 16:34:00+00', 'Online', NULL),
('Healthy', 38.9, 21.3, '2024-09-15', '2025-03-15', 'Anita Verma', 'Village: Panipat, District: Panipat, Haryana 132103', '+91-98765-43218', '2025-01-07 20:34:00+00', 'Online', NULL),
('Healthy', 39.1, 20.8, '2024-09-15', '2025-03-15', 'Anita Verma', 'Village: Panipat, District: Panipat, Haryana 132103', '+91-98765-43218', '2025-01-08 08:34:00+00', 'Online', NULL),
('Healthy', 38.7, 22.2, '2024-09-15', '2025-03-15', 'Anita Verma', 'Village: Panipat, District: Panipat, Haryana 132103', '+91-98765-43218', '2025-01-08 12:34:00+00', 'Online', NULL);

-- ==============================================
-- STEP 4: Verify Data Insertion
-- ==============================================

-- Check record counts for each cow
SELECT 'COW_001 (Bella)' as cow, COUNT(*) as records FROM cow_001_bella
UNION ALL
SELECT 'COW_002 (Daisy)' as cow, COUNT(*) as records FROM cow_002_daisy
UNION ALL
SELECT 'COW_003 (Molly)' as cow, COUNT(*) as records FROM cow_003_molly
UNION ALL
SELECT 'COW_004 (Luna)' as cow, COUNT(*) as records FROM cow_004_luna
UNION ALL
SELECT 'COW_005 (Ruby)' as cow, COUNT(*) as records FROM cow_005_ruby
UNION ALL
SELECT 'COW_006 (Stella)' as cow, COUNT(*) as records FROM cow_006_stella
UNION ALL
SELECT 'COW_007 (Nala)' as cow, COUNT(*) as records FROM cow_007_nala
UNION ALL
SELECT 'COW_008 (Zoe)' as cow, COUNT(*) as records FROM cow_008_zoe
UNION ALL
SELECT 'COW_009 (Mia)' as cow, COUNT(*) as records FROM cow_009_mia
UNION ALL
SELECT 'COW_010 (Max)' as cow, COUNT(*) as records FROM cow_010_max;