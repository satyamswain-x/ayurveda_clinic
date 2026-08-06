BEGIN;

-- Insert Patients (Notice the primary_dosha constraint)
INSERT INTO patients (first_name, last_name, primary_dosha, contact_number) VALUES 
('Aarav', 'Patel', 'Vata', '555-0101'),
('Priya', 'Sharma', 'Pitta', '555-0102'),
('Raj', 'Singh', 'Kapha', '555-0103'),
('Ananya', 'Rao', 'Tridoshic', '555-0104');

-- Insert Remedies (Dispensary Inventory)
INSERT INTO remedies (remedy_name, category, price, stock_quantity) VALUES 
('Ashwagandha Churna', 'Herbal Supplement', 25.00, 50),
('Triphala Powder', 'Digestive Aid', 15.00, 100),
('Brahmi Vati', 'Cognitive Support', 30.00, 40),
('Chyawanprash', 'Seasonal Regimen', 45.00, 20);

-- Insert Consultations (Appointments)
INSERT INTO consultations (patient_id, consultation_date, symptoms_notes) VALUES 
(1, CURRENT_DATE - INTERVAL '5 days', 'Patient reports severe joint stiffness and anxiety.'),
(2, CURRENT_DATE - INTERVAL '2 days', 'Patient experiencing acid reflux and skin inflammation.'),
(3, CURRENT_DATE, 'Patient complains of lethargy and chest congestion.');

-- Insert Prescriptions (Connecting consultations to remedies)
INSERT INTO prescriptions (consultation_id, remedy_id, dosage_instructions) VALUES 
(1, 1, 'Take 1 tsp with warm milk twice daily.'),
(2, 2, 'Take 1/2 tsp before bed with warm water.'),
(3, 4, 'Take 1 tbsp every morning on an empty stomach.');

COMMIT;