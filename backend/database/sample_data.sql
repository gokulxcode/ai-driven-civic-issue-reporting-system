-- Sample Data for Civic Issue Reporting System
-- Use this to populate the database with test data

USE civic_issues;

-- Insert sample departments
INSERT INTO departments (name, contact) VALUES
('Road Authority', 'road@noida.gov.in, +91-120-2345678'),
('Sanitation Department', 'sanitation@noida.gov.in, +91-120-2345679'),
('Water & Sewage Board', 'water@noida.gov.in, +91-120-2345680'),
('Electrical Department', 'electrical@noida.gov.in, +91-120-2345681'),
('Parks & Horticulture', 'parks@noida.gov.in, +91-120-2345682'),
('General Department', 'general@noida.gov.in, +91-120-2345683');

-- Insert sample users
INSERT INTO users (id, name, email, phone, role) VALUES
('user_001', 'Rajesh Kumar', 'rajesh.kumar@example.com', '+91-98765-43210', 'citizen'),
('user_002', 'Priya Sharma', 'priya.sharma@example.com', '+91-98765-43211', 'citizen'),
('user_003', 'Amit Singh', 'amit.singh@example.com', '+91-98765-43212', 'citizen'),
('user_004', 'Sneha Patel', 'sneha.patel@example.com', '+91-98765-43213', 'citizen'),
('admin_001', 'Admin User', 'admin@noida.gov.in', '+91-120-2345000', 'admin');

-- Insert sample reports
INSERT INTO reports (user_id, department_id, label, description, latitude, longitude, status, confidence) VALUES
('user_001', 1, 'Pothole', 'Large pothole on Main Road causing traffic issues and safety concerns for vehicles.', 28.5355, 77.3910, 'pending', 0.87),
('user_002', 2, 'Garbage', 'Garbage accumulation near residential area, not being collected regularly.', 28.5400, 77.3950, 'in_progress', 0.78),
('user_003', 3, 'Sewage', 'Sewage overflow near Sector 15, causing unhygienic conditions.', 28.5450, 77.4000, 'pending', 0.92),
('user_004', 4, 'StreetLight', 'Street light not working near park, causing safety issues at night.', 28.5500, 77.4050, 'resolved', 0.95),
('user_001', 5, 'FallenTree', 'Tree fallen on road blocking traffic, needs immediate removal.', 28.5550, 77.4100, 'pending', 0.85);

-- Insert sample report images (paths relative to backend/uploads)
INSERT INTO report_images (report_id, file_path) VALUES
(1, 'uploads/sample_pothole_001.jpg'),
(2, 'uploads/sample_garbage_001.jpg'),
(3, 'uploads/sample_sewage_001.jpg'),
(4, 'uploads/sample_streetlight_001.jpg'),
(5, 'uploads/sample_tree_001.jpg');

-- Insert sample status history
INSERT INTO status_history (report_id, old_status, new_status, changed_by, note) VALUES
(1, NULL, 'pending', 'user_001', 'Report created'),
(2, NULL, 'pending', 'user_002', 'Report created'),
(2, 'pending', 'in_progress', 'admin_001', 'Forwarded to Sanitation Department for action'),
(3, NULL, 'pending', 'user_003', 'Report created'),
(4, NULL, 'pending', 'user_004', 'Report created'),
(4, 'pending', 'in_progress', 'admin_001', 'Assigned to Electrical Department'),
(4, 'in_progress', 'resolved', 'admin_001', 'Street light repaired and working'),
(5, NULL, 'pending', 'user_001', 'Report created');

-- Verify data
SELECT 'Departments' AS TableName, COUNT(*) AS Count FROM departments
UNION ALL
SELECT 'Users', COUNT(*) FROM users
UNION ALL
SELECT 'Reports', COUNT(*) FROM reports
UNION ALL
SELECT 'Report Images', COUNT(*) FROM report_images
UNION ALL
SELECT 'Status History', COUNT(*) FROM status_history;

