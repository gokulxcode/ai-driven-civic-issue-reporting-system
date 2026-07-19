# Quick Start Guide

## ✅ Backend Migration Complete

The backend has been successfully converted from TensorFlow.js to Python Flask with MySQL.

## 🚀 Getting Started

### Step 1: Set Up MySQL Database

1. **Install MySQL** (if not already installed)
2. **Start MySQL service**
3. **Create database**:
```sql
mysql -u root -p
CREATE DATABASE civic_issues CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
EXIT;
```

### Step 2: Configure Backend

```bash
cd backend
pip install -r requirements.txt
cp env.example .env
```

Edit `.env` file:
```
MYSQL_HOST=localhost
MYSQL_PORT=3306
MYSQL_USER=root
MYSQL_PASSWORD=your_mysql_password
MYSQL_DATABASE=civic_issues
MODEL_PATH=./models/saved_model
SECRET_KEY=your-secret-key-here
```

### Step 3: Prepare ML Model

Place your TensorFlow SavedModel in:
```
backend/models/saved_model/
```

**Note**: You need to convert your TensorFlow.js model to TensorFlow SavedModel format.

### Step 4: Start Flask Backend

```bash
cd backend
python app.py
```

Server runs on: `http://localhost:5000`

### Step 5: Configure React Frontend

Create/update `.env` in React root:
```
REACT_APP_API_URL=http://localhost:5000/api
```

### Step 6: Start React Frontend

```bash
npm start
```

Frontend runs on: `http://localhost:3000`

## 📋 What Changed

### Backend
- ✅ New Flask backend in `backend/` folder
- ✅ MySQL database with SQLAlchemy
- ✅ `/api/predict` endpoint for ML predictions
- ✅ Image storage in `/uploads` folder
- ✅ All database tables created automatically

### Frontend
- ✅ Removed TensorFlow.js dependencies
- ✅ Updated to call Flask API
- ✅ **NO UI/Design changes** - everything looks the same

## 🧪 Testing

1. Open React app: `http://localhost:3000`
2. Navigate to "Report Complaint"
3. Upload or capture an image
4. Image is sent to Flask backend
5. Prediction results displayed
6. Report saved to MySQL database

## 📚 Documentation

- `backend/README.md` - Full backend documentation
- `backend/SETUP.md` - Detailed setup instructions
- `backend/INTEGRATION.md` - Frontend integration guide
- `BACKEND_MIGRATION_SUMMARY.md` - Complete migration summary

## ⚠️ Important Notes

1. **Model Conversion**: You need to convert TensorFlow.js model to TensorFlow SavedModel format
2. **MySQL Required**: Database must be set up before running backend
3. **CORS**: Backend configured to accept requests from any origin (update for production)
4. **Ports**: Backend (5000), Frontend (3000) - change if needed

## 🐛 Troubleshooting

### Backend won't start
- Check MySQL is running
- Verify `.env` file exists and has correct credentials
- Check Python dependencies: `pip install -r requirements.txt`

### API connection errors
- Verify Flask server is running on port 5000
- Check `REACT_APP_API_URL` in React `.env`
- Check browser console for CORS errors

### Model not loading
- Verify `MODEL_PATH` in `.env` points to correct directory
- Ensure model is in SavedModel format
- Check file permissions

## ✅ Checklist

- [ ] MySQL installed and running
- [ ] Database `civic_issues` created
- [ ] Backend dependencies installed
- [ ] `.env` file configured
- [ ] ML model placed in `backend/models/saved_model/`
- [ ] Flask server running on port 5000
- [ ] React `.env` configured with API URL
- [ ] React app running on port 3000
- [ ] Test image upload and prediction

## 🎉 You're Ready!

Once all steps are complete, your application is fully migrated and ready to use!

