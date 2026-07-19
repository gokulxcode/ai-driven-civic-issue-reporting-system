-- Useful Queries for MySQL Workbench
-- Common queries for testing and debugging

USE civic_issues;

-- ============================================
-- BASIC QUERIES
-- ============================================

-- View all reports with department names
SELECT 
    r.id,
    r.label,
    r.description,
    r.status,
    r.confidence,
    d.name AS department,
    u.name AS reporter,
    r.created_at
FROM reports r
LEFT JOIN departments d ON r.department_id = d.id
LEFT JOIN users u ON r.user_id = u.id
ORDER BY r.created_at DESC;

-- View reports by status
SELECT 
    status,
    COUNT(*) AS count
FROM reports
GROUP BY status;

-- View reports by department
SELECT 
    d.name AS department,
    COUNT(r.id) AS report_count
FROM departments d
LEFT JOIN reports r ON d.id = r.department_id
GROUP BY d.id, d.name
ORDER BY report_count DESC;

-- ============================================
-- DETAILED QUERIES
-- ============================================

-- View complete report details with images and history
SELECT 
    r.id AS report_id,
    r.label,
    r.description,
    r.status,
    r.confidence,
    r.latitude,
    r.longitude,
    d.name AS department,
    d.contact AS department_contact,
    u.name AS reporter_name,
    u.email AS reporter_email,
    u.phone AS reporter_phone,
    COUNT(DISTINCT ri.id) AS image_count,
    COUNT(DISTINCT sh.id) AS status_changes,
    r.created_at,
    r.updated_at
FROM reports r
LEFT JOIN departments d ON r.department_id = d.id
LEFT JOIN users u ON r.user_id = u.id
LEFT JOIN report_images ri ON r.id = ri.report_id
LEFT JOIN status_history sh ON r.id = sh.report_id
GROUP BY r.id
ORDER BY r.created_at DESC;

-- View status history for a specific report
SELECT 
    sh.id,
    sh.old_status,
    sh.new_status,
    sh.changed_by,
    sh.note,
    sh.created_at
FROM status_history sh
WHERE sh.report_id = 1  -- Change report_id as needed
ORDER BY sh.created_at ASC;

-- View all images for reports
SELECT 
    r.id AS report_id,
    r.label,
    ri.file_path,
    ri.created_at
FROM reports r
JOIN report_images ri ON r.id = ri.report_id
ORDER BY r.id, ri.created_at;

-- ============================================
-- STATISTICS QUERIES
-- ============================================

-- Dashboard statistics
SELECT 
    (SELECT COUNT(*) FROM reports) AS total_reports,
    (SELECT COUNT(*) FROM reports WHERE status = 'pending') AS pending_reports,
    (SELECT COUNT(*) FROM reports WHERE status = 'in_progress') AS in_progress_reports,
    (SELECT COUNT(*) FROM reports WHERE status = 'resolved') AS resolved_reports,
    (SELECT COUNT(*) FROM users WHERE role = 'citizen') AS total_citizens,
    (SELECT COUNT(*) FROM departments) AS total_departments;

-- Reports by issue type (label)
SELECT 
    label,
    COUNT(*) AS count,
    AVG(confidence) AS avg_confidence,
    MIN(confidence) AS min_confidence,
    MAX(confidence) AS max_confidence
FROM reports
GROUP BY label
ORDER BY count DESC;

-- Reports by date (last 7 days)
SELECT 
    DATE(created_at) AS date,
    COUNT(*) AS reports_count
FROM reports
WHERE created_at >= DATE_SUB(NOW(), INTERVAL 7 DAY)
GROUP BY DATE(created_at)
ORDER BY date DESC;

-- ============================================
-- USER QUERIES
-- ============================================

-- Reports by user
SELECT 
    u.name AS user_name,
    u.email,
    COUNT(r.id) AS report_count,
    SUM(CASE WHEN r.status = 'resolved' THEN 1 ELSE 0 END) AS resolved_count
FROM users u
LEFT JOIN reports r ON u.id = r.user_id
WHERE u.role = 'citizen'
GROUP BY u.id, u.name, u.email
ORDER BY report_count DESC;

-- User activity (reports submitted in last 30 days)
SELECT 
    u.name,
    u.email,
    COUNT(r.id) AS reports_last_30_days
FROM users u
LEFT JOIN reports r ON u.id = r.user_id 
    AND r.created_at >= DATE_SUB(NOW(), INTERVAL 30 DAY)
WHERE u.role = 'citizen'
GROUP BY u.id, u.name, u.email
HAVING reports_last_30_days > 0
ORDER BY reports_last_30_days DESC;

-- ============================================
-- DEPARTMENT QUERIES
-- ============================================

-- Department workload
SELECT 
    d.name AS department,
    d.contact,
    COUNT(r.id) AS total_reports,
    SUM(CASE WHEN r.status = 'pending' THEN 1 ELSE 0 END) AS pending,
    SUM(CASE WHEN r.status = 'in_progress' THEN 1 ELSE 0 END) AS in_progress,
    SUM(CASE WHEN r.status = 'resolved' THEN 1 ELSE 0 END) AS resolved
FROM departments d
LEFT JOIN reports r ON d.id = r.department_id
GROUP BY d.id, d.name, d.contact
ORDER BY total_reports DESC;

-- Average resolution time by department (for resolved reports)
SELECT 
    d.name AS department,
    AVG(TIMESTAMPDIFF(HOUR, r.created_at, r.updated_at)) AS avg_hours_to_resolve,
    COUNT(r.id) AS resolved_count
FROM departments d
JOIN reports r ON d.id = r.department_id
WHERE r.status = 'resolved'
GROUP BY d.id, d.name
ORDER BY avg_hours_to_resolve;

-- ============================================
-- MAINTENANCE QUERIES
-- ============================================

-- Find reports without images
SELECT 
    r.id,
    r.label,
    r.description,
    r.created_at
FROM reports r
LEFT JOIN report_images ri ON r.id = ri.report_id
WHERE ri.id IS NULL;

-- Find reports without status history
SELECT 
    r.id,
    r.label,
    r.status,
    r.created_at
FROM reports r
LEFT JOIN status_history sh ON r.id = sh.report_id
WHERE sh.id IS NULL;

-- Clean up orphaned records (use with caution)
-- DELETE FROM report_images WHERE report_id NOT IN (SELECT id FROM reports);
-- DELETE FROM status_history WHERE report_id NOT IN (SELECT id FROM reports);

