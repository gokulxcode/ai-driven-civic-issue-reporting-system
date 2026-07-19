# Database Setup for MySQL Workbench

This directory contains SQL scripts to set up the Civic Issue Reporting System database.

## Files

- `schema.sql` - Database schema creation script
- `sample_data.sql` - Sample data insertion script

## Setup Instructions

### Method 1: Using MySQL Workbench GUI

1. **Open MySQL Workbench**
   - Launch MySQL Workbench
   - Connect to your MySQL server (usually `localhost:3306`)

2. **Create Database**
   - Click on "Server" → "Data Import"
   - Or use the SQL Editor

3. **Run Schema Script**
   - Open `schema.sql` in MySQL Workbench
   - Click the lightning bolt icon (Execute) or press `Ctrl+Shift+Enter`
   - Verify tables are created

4. **Run Sample Data Script** (Optional)
   - Open `sample_data.sql` in MySQL Workbench
   - Execute the script
   - Verify data is inserted

### Method 2: Using MySQL Command Line

```bash
# Login to MySQL
mysql -u root -p

# Run schema script
source /path/to/schema.sql

# Run sample data script (optional)
source /path/to/sample_data.sql
```

### Method 3: Direct Import in Workbench

1. **Import Schema**
   - File → Open SQL Script → Select `schema.sql`
   - Execute the script

2. **Import Sample Data**
   - File → Open SQL Script → Select `sample_data.sql`
   - Execute the script

## Database Structure

### Tables Created

1. **departments**
   - `id` (INT, Primary Key, Auto Increment)
   - `name` (VARCHAR(255))
   - `contact` (VARCHAR(255))
   - `created_at` (DATETIME)

2. **users**
   - `id` (VARCHAR(255), Primary Key)
   - `name` (VARCHAR(255))
   - `email` (VARCHAR(255))
   - `phone` (VARCHAR(20))
   - `role` (VARCHAR(50))
   - `created_at` (DATETIME)

3. **reports**
   - `id` (INT, Primary Key, Auto Increment)
   - `user_id` (VARCHAR(255), Foreign Key → users.id)
   - `department_id` (INT, Foreign Key → departments.id)
   - `label` (VARCHAR(100))
   - `description` (TEXT)
   - `latitude` (DECIMAL(10,8))
   - `longitude` (DECIMAL(11,8))
   - `status` (VARCHAR(50))
   - `confidence` (DECIMAL(5,4))
   - `created_at` (DATETIME)
   - `updated_at` (DATETIME)

4. **report_images**
   - `id` (INT, Primary Key, Auto Increment)
   - `report_id` (INT, Foreign Key → reports.id)
   - `file_path` (VARCHAR(500))
   - `created_at` (DATETIME)

5. **status_history**
   - `id` (INT, Primary Key, Auto Increment)
   - `report_id` (INT, Foreign Key → reports.id)
   - `old_status` (VARCHAR(50))
   - `new_status` (VARCHAR(50))
   - `changed_by` (VARCHAR(255))
   - `note` (TEXT)
   - `created_at` (DATETIME)

## Verification Queries

### Check Tables
```sql
USE civic_issues;
SHOW TABLES;
```

### Check Table Structure
```sql
DESCRIBE departments;
DESCRIBE users;
DESCRIBE reports;
DESCRIBE report_images;
DESCRIBE status_history;
```

### View Sample Data
```sql
SELECT * FROM departments;
SELECT * FROM users;
SELECT * FROM reports;
SELECT * FROM report_images;
SELECT * FROM status_history;
```

### Count Records
```sql
SELECT 
    'departments' AS table_name, COUNT(*) AS count FROM departments
UNION ALL
SELECT 'users', COUNT(*) FROM users
UNION ALL
SELECT 'reports', COUNT(*) FROM reports
UNION ALL
SELECT 'report_images', COUNT(*) FROM report_images
UNION ALL
SELECT 'status_history', COUNT(*) FROM status_history;
```

## Sample Data Included

- **6 Departments**: Road Authority, Sanitation, Water & Sewage, Electrical, Parks & Horticulture, General
- **5 Users**: 4 citizens, 1 admin
- **5 Reports**: Various issue types with different statuses
- **5 Report Images**: Sample image paths
- **8 Status History Entries**: Status change tracking

## Notes

- All timestamps use `CURRENT_TIMESTAMP` for automatic date/time
- Foreign keys have appropriate `ON DELETE` actions
- Indexes are created for frequently queried columns
- Character set is `utf8mb4` for full Unicode support

## Troubleshooting

### Error: Database already exists
```sql
DROP DATABASE IF EXISTS civic_issues;
-- Then run schema.sql again
```

### Error: Foreign key constraint fails
- Make sure to run `schema.sql` before `sample_data.sql`
- Check that departments are inserted before reports

### Error: Access denied
- Verify MySQL user has CREATE DATABASE privileges
- Check MySQL user credentials in `.env` file

### Reset Database
```sql
DROP DATABASE IF EXISTS civic_issues;
-- Then run schema.sql again
```

## Next Steps

After setting up the database:

1. Update `.env` file with MySQL credentials
2. Start Flask backend: `python app.py`
3. Database tables will be auto-created by SQLAlchemy (or use these scripts)
4. Test API endpoints to verify database connection

