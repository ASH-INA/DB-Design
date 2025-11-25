-- Big3 Construction Company Database

-- File: 02_insert_data.sql

USE big3_construction;

-- Insert clients (parent table first)
INSERT INTO clients (client_name) VALUES
('Metro Corp'),
('City Transit Auth'),
('Retail Ventures Inc'),
('University Boston');

-- Insert client phones
INSERT INTO client_phones (client_id, phone_number, phone_type) VALUES
(1, '555-0101', 'Office'),
(1, '555-0102', 'Mobile'),
(2, '555-0201', 'Office'),
(3, '555-0301', 'Office'),
(3, '555-0302', 'Fax'),
(4, '555-0401', 'Office');

-- Insert projects
INSERT INTO projects (project_id, project_name, site_address, site_city, client_id, budget, start_date, end_date) VALUES
('P001', 'Downtown Plaza', '123 Main St', 'Boston', 1, 500000.00, '2024-01-15', '2024-06-30'),
('P002', 'Transit Station', '456 Oak Ave', 'Cambridge', 2, 1200000.00, '2024-02-01', '2024-12-15'),
('P003', 'Shopping Mall Reno', '789 Broadway', 'Boston', 3, 750000.00, '2024-03-01', '2024-09-30'),
('P004', 'Campus Library', '321 College St', 'Boston', 4, 950000.00, '2024-04-01', '2025-02-28');

-- Insert workers
INSERT INTO workers (worker_name, hire_date, hourly_rate) VALUES
('John Smith', '2020-03-15', 45.00),
('Maria Garcia', '2019-06-01', 52.50),
('Tom Wilson', '2021-01-20', 38.75),
('Sarah Johnson', '2018-11-05', 48.25),
('Mike Chen', '2022-02-14', 42.00);

-- Insert skills catalog
INSERT INTO skills (skill_name, skill_category) VALUES
('Carpentry', 'Construction'),
('Electrical', 'Technical'),
('Plumbing', 'Technical'),
('Concrete Work', 'Construction'),
('Steel Work', 'Construction'),
('HVAC', 'Technical'),
('Painting', 'Finishing');

-- Insert worker skills
INSERT INTO worker_skills (worker_id, skill_id, proficiency_level, certification_date) VALUES
(1, 1, 'Expert', '2020-05-15'),  -- John - Carpentry
(1, 2, 'Intermediate', '2021-02-20'), -- John - Electrical
(2, 2, 'Expert', '2019-08-10'), -- Maria - Electrical
(2, 3, 'Advanced', '2020-11-05'), -- Maria - Plumbing
(3, 3, 'Expert', '2021-03-15'), -- Tom - Plumbing
(3, 6, 'Intermediate', '2022-06-20'), -- Tom - HVAC
(4, 1, 'Advanced', '2019-01-15'), -- Sarah - Carpentry
(4, 7, 'Expert', '2018-12-10'), -- Sarah - Painting
(5, 4, 'Advanced', '2022-04-01'), -- Mike - Concrete
(5, 5, 'Intermediate', '2022-08-15'); -- Mike - Steel

-- Insert project assignments
INSERT INTO project_assignments (project_id, worker_id, role, assigned_date, hours_worked) VALUES
('P001', 1, 'Lead Carpenter', '2024-01-15', 120.5),
('P001', 2, 'Electrician', '2024-01-15', 95.0),
('P001', 3, 'Plumber', '2024-01-20', 85.75),
('P002', 2, 'Senior Electrician', '2024-02-01', 200.0),
('P002', 3, 'HVAC Specialist', '2024-02-01', 150.25),
('P002', 5, 'Concrete Worker', '2024-02-15', 175.5),
('P003', 1, 'Site Supervisor', '2024-03-01', 90.0),
('P003', 4, 'Painting Lead', '2024-03-01', 110.25),
('P004', 4, 'Carpentry Lead', '2024-04-01', 85.0),
('P004', 5, 'Steel Worker', '2024-04-01', 95.75);

-- Insert materials
INSERT INTO materials (material_name, unit_cost, unit_measure) VALUES
('Lumber 2x4', 3.50, 'piece'),
('Concrete Mix', 125.00, 'cubic yard'),
('Electrical Wire', 0.85, 'foot'),
('PVC Pipes', 2.25, 'foot'),
('Steel Beams', 45.00, 'piece'),
('Drywall', 12.75, 'sheet'),
('Paint Gallon', 28.50, 'gallon'),
('Copper Pipes', 5.75, 'foot');

-- Insert project materials
INSERT INTO project_materials (project_id, material_id, quantity_required, estimated_cost) VALUES
('P001', 1, 500, 1750.00),   -- Lumber
('P001', 2, 50, 6250.00),    -- Concrete
('P001', 3, 1000, 850.00),   -- Electrical Wire
('P001', 4, 400, 900.00),    -- PVC Pipes
('P002', 2, 150, 18750.00),  -- Concrete
('P002', 5, 80, 3600.00),    -- Steel Beams
('P002', 3, 2000, 1700.00),  -- Electrical Wire
('P003', 6, 300, 3825.00),   -- Drywall
('P003', 7, 150, 4275.00),   -- Paint
('P004', 1, 400, 1400.00),   -- Lumber
('P004', 5, 60, 2700.00),    -- Steel Beams
('P004', 8, 300, 1725.00);   -- Copper Pipes

-- Insert suppliers
INSERT INTO suppliers (supplier_name, contact_person, supplier_city) VALUES
('ABC Building Supplies', 'Robert Brown', 'Boston'),
('XYZ Electrical Wholesale', 'Jennifer Lee', 'Cambridge'),
('Quality Plumbing Co', 'David Wilson', 'Boston'),
('Metro Steel Inc', 'Amanda Garcia', 'Quincy'),
('Paint & Finish Pro', 'Christopher Kim', 'Boston');

-- Insert project suppliers (5NF relationship)
INSERT INTO project_suppliers (project_id, supplier_id, material_id) VALUES
('P001', 1, 1),  -- ABC Supplies provides Lumber for P001
('P001', 1, 2),  -- ABC Supplies provides Concrete for P001
('P001', 2, 3),  -- XYZ Electrical provides Wire for P001
('P001', 3, 4),  -- Quality Plumbing provides PVC Pipes for P001
('P002', 1, 2),  -- ABC Supplies provides Concrete for P002
('P002', 4, 5),  -- Metro Steel provides Steel Beams for P002
('P002', 2, 3),  -- XYZ Electrical provides Wire for P002
('P003', 1, 6),  -- ABC Supplies provides Drywall for P003
('P003', 5, 7),  -- Paint Pro provides Paint for P003
('P004', 1, 1),  -- ABC Supplies provides Lumber for P004
('P004', 4, 5),  -- Metro Steel provides Steel Beams for P004
('P004', 3, 8);  -- Quality Plumbing provides Copper Pipes for P004