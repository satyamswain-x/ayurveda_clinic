SELECT 
    p.first_name || ' ' || p.last_name AS patient_name,
    p.primary_dosha,
    c.consultation_date,
    c.symptoms_notes,
    r.remedy_name AS prescribed_herb,
    pr.dosage_instructions
FROM patients p
JOIN consultations c ON p.patient_id = c.patient_id
JOIN prescriptions pr ON c.consultation_id = pr.consultation_id
JOIN remedies r ON pr.remedy_id = r.remedy_id
ORDER BY c.consultation_date DESC;

SELECT 
    category,
    COUNT(remedy_id) AS total_products,
    SUM(stock_quantity) AS total_items_in_stock,
    AVG(price) AS average_price
FROM remedies
GROUP BY category
ORDER BY total_items_in_stock DESC;

SELECT 
    first_name, 
    last_name, 
    primary_dosha, 
    contact_number
FROM patients
WHERE primary_dosha IN ('Vata', 'Pitta');