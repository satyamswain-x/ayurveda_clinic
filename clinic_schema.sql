TABLE IF EXISTS prescriptions, consultations, remedies, patients CASCADE;

-- 1. Patients Table
CREATE TABLE patients (
    patient_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    primary_dosha VARCHAR(20) CHECK (primary_dosha IN ('Vata', 'Pitta', 'Kapha', 'Tridoshic')),
    contact_number VARCHAR(15)
);

-- 2. Remedies Table (Your Dispensary Inventory)
CREATE TABLE remedies (
    remedy_id SERIAL PRIMARY KEY,
    remedy_name VARCHAR(100) NOT NULL,
    category VARCHAR(50), -- e.g., 'Seasonal Regimen', 'Herbal Supplement'
    price DECIMAL(8, 2) NOT NULL,
    stock_quantity INT DEFAULT 0
);

-- 3. Consultations Table (The Appointment)
CREATE TABLE consultations (
    consultation_id SERIAL PRIMARY KEY,
    patient_id INT REFERENCES patients(patient_id) ON DELETE CASCADE,
    consultation_date DATE DEFAULT CURRENT_DATE,
    symptoms_notes TEXT
);

-- 4. Prescriptions Table (Linking treatments to the appointment)
CREATE TABLE prescriptions (
    prescription_id SERIAL PRIMARY KEY,
    consultation_id INT REFERENCES consultations(consultation_id) ON DELETE CASCADE,
    remedy_id INT REFERENCES remedies(remedy_id),
    dosage_instructions VARCHAR(255)
);