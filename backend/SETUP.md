# Quick Setup Guide

## Prerequisites Installation

### 1. Python
- Download from [python.org](https://www.python.org/downloads/)
- Verify: `python --version` (should be 3.8+)

### 2. MySQL
- **Windows**: Download [MySQL Installer](https://dev.mysql.com/downloads/installer/)
- **macOS**: `brew install mysql` or download installer
- **Linux**: `sudo apt-get install mysql-server`

## Step-by-Step Setup

### Step 1: Install Python Dependencies

```bash
cd backend
pip install -r requirements.txt
```

If you encounter issues, use a virtual environment:
```bash
python -m venv venv
# Windows
venv\Scripts\activate
# macOS/Linux
source venv/bin/activate
pip install -r requirements.txt
```

### Step 2: Set Up MySQL Database

1. **Start MySQL Service**:
   - Windows: Services → MySQL → Start
   - macOS: `brew services start mysql`
   - Linux: `sudo systemctl start mysql`

2. **Login to MySQL**:
```bash
mysql -u root -p
```

3. **Create Database**:
```sql
CREATE DATABASE civic_issues CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
EXIT;
```

### Step 3: Configure Environment Variables

1. Copy `env.example` to `.env`:
```bash
cp env.example .env
```

2. Edit `.env` with your MySQL credentials:
```
MYSQL_HOST=localhost
MYSQL_PORT=3306
MYSQL_USER=root
MYSQL_PASSWORD=your_mysql_password
MYSQL_DATABASE=civic_issues
MODEL_PATH=./models/saved_model
SECRET_KEY=change-this-to-a-random-string
```

### Step 4: Prepare ML Model

You need to convert your TensorFlow.js model to TensorFlow SavedModel format.

**Option 1: Use Existing Model Converter**
If you have a TensorFlow.js model, you can convert it using:
- TensorFlow.js to SavedModel converter tools
- Or retrain using TensorFlow Python

**Option 2: Place Model Manually**
Place your TensorFlow SavedModel in:
```
backend/models/saved_model/
```

The model should:
- Accept images of size 224x224
- Output predictions for: Pothole, Garbage, Sewage, StreetLight, FallenTree

### Step 5: Run the Server

```bash
python app.py
```

You should see:
```
ML model loaded successfully from ./models/saved_model
 * Running on http://0.0.0.0:5000
```

### Step 6: Test the API

Open browser: `http://localhost:5000/api/health`

Should return:
```json
{
  "status": "healthy",
  "model_loaded": true
}
```

## Troubleshooting

### MySQL Connection Error
```bash
# Test MySQL connection
mysql -u root -p -e "SHOW DATABASES;"

# If connection fails, check MySQL is running
# Windows: Services → MySQL
# macOS: brew services list
# Linux: sudo systemctl status mysql
```

### Port 5000 Already in Use
Change port in `app.py`:
```python
app.run(debug=True, host='0.0.0.0', port=5001)
```

### Model Not Found
- Verify `MODEL_PATH` in `.env` points to correct directory
- Ensure model is in SavedModel format
- Check file permissions

### Import Errors
```bash
# Reinstall dependencies
pip install --upgrade -r requirements.txt
```

## Next Steps

1. Start React frontend (see INTEGRATION.md)
2. Test image upload and prediction
3. Verify database records are created

## Production Deployment

For production:
1. Set `FLASK_ENV=production` or `DEBUG=False`
2. Use production WSGI server (gunicorn)
3. Set strong `SECRET_KEY`
4. Configure proper CORS origins
5. Use environment-specific database credentials

