-- Big3 Construction Company Database
-- File: 01_create_tables.sql

CREATE DATABASE IF NOT EXISTS big3_construction;
USE big3_construction;

-- Clients entity
CREATE TABLE clients (
    client_id INT AUTO_INCREMENT PRIMARY KEY,
    client_name VARCHAR(100) NOT NULL UNIQUE,
    created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Client phones (1NF achievement)
CREATE TABLE client_phones (
    phone_id INT AUTO_INCREMENT PRIMARY KEY,
    client_id INT NOT NULL,
    phone_number VARCHAR(20) NOT NULL,
    phone_type VARCHAR(10) DEFAULT 'Office',
    FOREIGN KEY (client_id) REFERENCES clients(client_id) ON DELETE CASCADE,
    CONSTRAINT chk_phone_format CHECK (phone_number REGEXP '^[0-9()-]+$')
);

-- Projects entity
CREATE TABLE projects (
    project_id VARCHAR(10) PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    site_address VARCHAR(200),
    site_city VARCHAR(50) NOT NULL,
    client_id INT NOT NULL,
    budget DECIMAL(12,2),
    start_date DATE,
    end_date DATE,
    FOREIGN KEY (client_id) REFERENCES clients(client_id),
    CONSTRAINT chk_project_id CHECK (project_id LIKE 'P%'),
    CONSTRAINT chk_budget_positive CHECK (budget > 0),
    CONSTRAINT chk_dates_valid CHECK (start_date < end_date)
);

-- Workers entity
CREATE TABLE workers (
    worker_id INT AUTO_INCREMENT PRIMARY KEY,
    worker_name VARCHAR(100) NOT NULL,
    hire_date DATE,
    hourly_rate DECIMAL(8,2),
    CONSTRAINT chk_hourly_rate CHECK (hourly_rate > 0)
);

-- Skills catalog (3NF achievement)
CREATE TABLE skills (
    skill_id INT AUTO_INCREMENT PRIMARY KEY,
    skill_name VARCHAR(50) NOT NULL UNIQUE,
    skill_category VARCHAR(30)
);

-- Worker skills junction (1NF achievement)
CREATE TABLE worker_skills (
    worker_id INT NOT NULL,
    skill_id INT NOT NULL,
    proficiency_level VARCHAR(20),
    certification_date DATE,
    PRIMARY KEY (worker_id, skill_id),
    FOREIGN KEY (worker_id) REFERENCES workers(worker_id) ON DELETE CASCADE,
    FOREIGN KEY (skill_id) REFERENCES skills(skill_id) ON DELETE CASCADE
);

-- Project assignments (2NF achievement)
CREATE TABLE project_assignments (
    assignment_id INT AUTO_INCREMENT PRIMARY KEY,
    project_id VARCHAR(10) NOT NULL,
    worker_id INT NOT NULL,
    role VARCHAR(50),
    assigned_date DATE DEFAULT (CURRENT_DATE),
    hours_worked DECIMAL(6,2),
    FOREIGN KEY (project_id) REFERENCES projects(project_id) ON DELETE CASCADE,
    FOREIGN KEY (worker_id) REFERENCES workers(worker_id) ON DELETE CASCADE,
    CONSTRAINT chk_hours_positive CHECK (hours_worked >= 0)
);

-- Materials catalog (3NF achievement)
CREATE TABLE materials (
    material_id INT AUTO_INCREMENT PRIMARY KEY,
    material_name VARCHAR(100) NOT NULL UNIQUE,
    unit_cost DECIMAL(8,2),
    unit_measure VARCHAR(20),
    CONSTRAINT chk_unit_cost CHECK (unit_cost >= 0)
);

-- Project materials junction (4NF achievement)
CREATE TABLE project_materials (
    project_id VARCHAR(10) NOT NULL,
    material_id INT NOT NULL,
    quantity_required INT,
    estimated_cost DECIMAL(10,2),
    PRIMARY KEY (project_id, material_id),
    FOREIGN KEY (project_id) REFERENCES projects(project_id) ON DELETE CASCADE,
    FOREIGN KEY (material_id) REFERENCES materials(material_id) ON DELETE CASCADE,
    CONSTRAINT chk_quantity CHECK (quantity_required > 0)
);

-- Suppliers entity
CREATE TABLE suppliers (
    supplier_id INT AUTO_INCREMENT PRIMARY KEY,
    supplier_name VARCHAR(100) NOT NULL UNIQUE,
    contact_person VARCHAR(100),
    supplier_city VARCHAR(50)
);

-- Project suppliers junction (5NF achievement)
CREATE TABLE project_suppliers (
    project_id VARCHAR(10) NOT NULL,
    supplier_id INT NOT NULL,
    material_id INT NOT NULL,
    PRIMARY KEY (project_id, supplier_id, material_id),
    FOREIGN KEY (project_id) REFERENCES projects(project_id) ON DELETE CASCADE,
    FOREIGN KEY (supplier_id) REFERENCES suppliers(supplier_id) ON DELETE CASCADE,
    FOREIGN KEY (material_id) REFERENCES materials(material_id) ON DELETE CASCADE
);

-- Create indexes for performance
CREATE INDEX idx_project_client ON projects(client_id);
CREATE INDEX idx_worker_skills ON worker_skills(worker_id, skill_id);
CREATE INDEX idx_assignments ON project_assignments(project_id, worker_id);
CREATE INDEX idx_project_materials ON project_materials(project_id, material_id);