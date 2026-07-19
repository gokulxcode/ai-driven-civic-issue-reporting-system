# Flask Backend API

Python Flask backend for Civic Issue Reporting System with TensorFlow ML predictions and MySQL database.

## Prerequisites

- Python 3.8 or higher
- MySQL 5.7 or higher
- TensorFlow 2.x compatible model (SavedModel format)

## Setup Instructions

### 1. Install Python Dependencies

```bash
cd backend
pip install -r requirements.txt
```

### 2. Set Up MySQL Database

1. Install MySQL if not already installed:
   - Windows: Download from [MySQL Downloads](https://dev.mysql.com/downloads/installer/)
   - macOS: `brew install mysql` or download installer
   - Linux: `sudo apt-get install mysql-server` (Ubuntu/Debian)

2. Start MySQL service:
   - Windows: Start MySQL service from Services
   - macOS: `brew services start mysql`
   - Linux: `sudo systemctl start mysql`

3. Create database:
```sql
CREATE DATABASE civic_issues CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```

4. Create a MySQL user (optional, can use root):
```sql
CREATE USER 'civic_user'@'localhost' IDENTIFIED BY 'your_password';
GRANT ALL PRIVILEGES ON civic_issues.* TO 'civic_user'@'localhost';
FLUSH PRIVILEGES;
```

### 3. Configure Environment Variables

1. Copy `.env.example` to `.env`:
```bash
cp .env.example .env
```

2. Edit `.env` file with your MySQL credentials:
```
MYSQL_HOST=localhost
MYSQL_PORT=3306
MYSQL_USER=root
MYSQL_PASSWORD=your_mysql_password
MYSQL_DATABASE=civic_issues
MODEL_PATH=./models/saved_model
SECRET_KEY=your-secret-key-here
```

### 4. Prepare ML Model

1. Convert your TensorFlow.js model to TensorFlow SavedModel format, or
2. Place your TensorFlow SavedModel in `backend/models/saved_model/` directory

The model should accept images of size 224x224 and output predictions for classes:
- Pothole
- Garbage
- Sewage
- StreetLight
- FallenTree

### 5. Run the Flask Server

```bash
python app.py
```

The server will start on `http://localhost:5000`

## API Endpoints

### Health Check
```
GET /api/health
```

### Predict Issue
```
POST /api/predict
Content-Type: multipart/form-data

Parameters:
- image: Image file (required)
- latitude: Float (required)
- longitude: Float (required)
- description: String (optional)
- user_id: String (optional)

Response:
{
  "label": "Pothole",
  "confidence": 0.95,
  "department": "Road Authority",
  "report_id": 1
}
```

### Get Reports
```
GET /api/reports?user_id=<user_id>
```

### Get Report by ID
```
GET /api/reports/<report_id>
```

## Database Schema

The following tables are automatically created:

- `departments`: Department information
- `users`: User accounts
- `reports`: Issue reports
- `report_images`: Image files associated with reports
- `status_history`: Status change history for reports

## Project Structure

```
backend/
├── app.py                 # Main Flask application
├── config.py              # Configuration settings
├── extensions.py          # Flask extensions (SQLAlchemy)
├── predict.py             # ML prediction functions
├── utils.py               # Utility functions
├── requirements.txt       # Python dependencies
├── .env.example          # Environment variables template
├── models/               # SQLAlchemy models
│   ├── __init__.py
│   ├── department.py
│   ├── user.py
│   ├── report.py
│   ├── report_image.py
│   └── status_history.py
├── uploads/              # Uploaded image files (created automatically)
└── models/               # ML model directory
    └── saved_model/      # TensorFlow SavedModel
```

## Troubleshooting

### MySQL Connection Error
- Verify MySQL is running: `mysql -u root -p`
- Check credentials in `.env` file
- Ensure database exists: `SHOW DATABASES;`

### Model Loading Error
- Verify MODEL_PATH in `.env` points to correct directory
- Ensure model is in SavedModel format
- Check model input/output shapes match expected format

### Port Already in Use
- Change port in `app.py`: `app.run(port=5001)`
- Or kill process using port 5000

## Development

For development with auto-reload:
```bash
export FLASK_ENV=development
python app.py
```

## Production Deployment

1. Set `FLASK_ENV=production` or `DEBUG=False`
2. Use a production WSGI server (gunicorn, uWSGI)
3. Set strong `SECRET_KEY` in `.env`
4. Configure proper CORS origins
5. Use environment-specific database credentials

