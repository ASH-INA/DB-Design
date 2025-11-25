-- Big3 Construction Company Database
-- File: 03_verification_queries.sql

USE big3_construction;

-- =============================================
-- VERIFICATION QUERIES (Required)
-- =============================================

-- 1. Data Completeness Check
SELECT 'Projects' AS entity, COUNT(*) AS total FROM projects
UNION ALL
SELECT 'Clients', COUNT(*) FROM clients
UNION ALL
SELECT 'Workers', COUNT(*) FROM workers
UNION ALL
SELECT 'Client Phones', COUNT(*) FROM client_phones
UNION ALL
SELECT 'Skills', COUNT(*) FROM skills
UNION ALL
SELECT 'Worker Skills', COUNT(*) FROM worker_skills
UNION ALL
SELECT 'Project Assignments', COUNT(*) FROM project_assignments
UNION ALL
SELECT 'Materials', COUNT(*) FROM materials
UNION ALL
SELECT 'Project Materials', COUNT(*) FROM project_materials
UNION ALL
SELECT 'Suppliers', COUNT(*) FROM suppliers
UNION ALL
SELECT 'Project Suppliers', COUNT(*) FROM project_suppliers;

-- 2. Relationship Verification
-- Show all projects with their clients and contact info
SELECT 
    p.project_id,
    p.project_name,
    c.client_name,
    GROUP_CONCAT(cp.phone_number SEPARATOR ', ') AS contact_phones
FROM projects p
JOIN clients c ON p.client_id = c.client_id
LEFT JOIN client_phones cp ON c.client_id = cp.client_id
GROUP BY p.project_id, p.project_name, c.client_name
ORDER BY p.project_id;

-- Show workers with their skills and assigned projects
SELECT 
    w.worker_name,
    GROUP_CONCAT(DISTINCT s.skill_name SEPARATOR ', ') AS skills,
    GROUP_CONCAT(DISTINCT p.project_name SEPARATOR ', ') AS assigned_projects
FROM workers w
LEFT JOIN worker_skills ws ON w.worker_id = ws.worker_id
LEFT JOIN skills s ON ws.skill_id = s.skill_id
LEFT JOIN project_assignments pa ON w.worker_id = pa.worker_id
LEFT JOIN projects p ON pa.project_id = p.project_id
GROUP BY w.worker_id, w.worker_name
ORDER BY w.worker_name;

-- =============================================
-- SAMPLE QUERIES DEMONSTRATING BENEFITS (Required)
-- =============================================

-- Query 1: Update a supplier's city in ONE place (vs multiple rows in spreadsheet)
-- Demonstration of reduced update anomaly
UPDATE suppliers 
SET supplier_city = 'Boston' 
WHERE supplier_name = 'Metro Steel Inc';

-- Verify the change
SELECT supplier_name, supplier_city 
FROM suppliers 
WHERE supplier_name = 'Metro Steel Inc';

-- Query 2: Add new phone for client without duplicating project data
-- Demonstration of insertion anomaly elimination
INSERT INTO client_phones (client_id, phone_number, phone_type) 
VALUES (1, '555-0103', 'Mobile');

-- Verify phones for Metro Corp
SELECT c.client_name, cp.phone_number, cp.phone_type
FROM clients c
JOIN client_phones cp ON c.client_id = cp.client_id
WHERE c.client_name = 'Metro Corp';

-- Query 3: Find all projects using specific material without parsing CSV
SELECT 
    p.project_id,
    p.project_name,
    m.material_name,
    pm.quantity_required,
    pm.estimated_cost
FROM projects p
JOIN project_materials pm ON p.project_id = pm.project_id
JOIN materials m ON pm.material_id = m.material_id
WHERE m.material_name = 'Steel Beams'
ORDER BY p.project_name;

-- Query 4: Calculate total budget per city without data duplication
SELECT 
    site_city,
    COUNT(*) AS project_count,
    SUM(budget) AS total_budget,
    AVG(budget) AS average_budget
FROM projects
GROUP BY site_city
ORDER BY total_budget DESC;

-- Query 5: Find all workers with specific skill across all projects
SELECT 
    w.worker_name,
    s.skill_name,
    ws.proficiency_level,
    p.project_name,
    pa.role
FROM workers w
JOIN worker_skills ws ON w.worker_id = ws.worker_id
JOIN skills s ON ws.skill_id = s.skill_id
LEFT JOIN project_assignments pa ON w.worker_id = pa.worker_id
LEFT JOIN projects p ON pa.project_id = p.project_id
WHERE s.skill_name = 'Electrical'
ORDER BY ws.proficiency_level DESC, w.worker_name;

-- Query 6: Material usage report across all projects
SELECT 
    m.material_name,
    COUNT(DISTINCT pm.project_id) AS projects_using,
    SUM(pm.quantity_required) AS total_quantity,
    SUM(pm.estimated_cost) AS total_estimated_cost
FROM materials m
JOIN project_materials pm ON m.material_id = pm.material_id
GROUP BY m.material_id, m.material_name
ORDER BY total_estimated_cost DESC;

-- Query 7: Supplier relationship analysis
SELECT 
    s.supplier_name,
    COUNT(DISTINCT ps.project_id) AS projects_supplied,
    COUNT(DISTINCT ps.material_id) AS materials_supplied,
    GROUP_CONCAT(DISTINCT m.material_name SEPARATOR ', ') AS materials
FROM suppliers s
JOIN project_suppliers ps ON s.supplier_id = ps.supplier_id
JOIN materials m ON ps.material_id = m.material_id
GROUP BY s.supplier_id, s.supplier_name
ORDER BY projects_supplied DESC;