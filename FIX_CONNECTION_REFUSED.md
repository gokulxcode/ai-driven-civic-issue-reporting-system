# 🔧 Fix: ERR_CONNECTION_REFUSED

## Problem
Browser shows: `ERR_CONNECTION_REFUSED` when trying to access localhost:3000 or localhost:5000

## This Means:
The servers are **NOT running**. Let's fix this step by step.

---

## ✅ Solution: Start Servers Properly

### Option 1: Use Batch Files (Easiest)

**Step 1: Start Backend**
- Double-click: `start_backend_fixed.bat`
- Wait for: `* Running on http://0.0.0.0:5000`
- **Keep this window open!**

**Step 2: Start Frontend** (in a NEW window)
- Double-click: `start_frontend_fixed.bat`
- Wait for: `Compiled successfully!`
- Browser should open automatically
- **Keep this window open!**

### Option 2: Manual Start (Terminal)

**Terminal 1 - Backend:**
```powershell
cd UrbanSetu-main\backend
python app.py
```

**Terminal 2 - Frontend:**
```powershell
cd UrbanSetu-main
npm start
```

---

## 🔍 Check What's Missing

### 1. Check Python Installation
```powershell
python --version
```
**If error:** Install Python from https://python.org/

### 2. Check Node.js Installation
```powershell
node --version
npm --version
```
**If error:** Install Node.js from https://nodejs.org/

### 3. Check Dependencies

**Backend:**
```powershell
cd UrbanSetu-main\backend
pip install -r requirements.txt
```

**Frontend:**
```powershell
cd UrbanSetu-main
npm install
```

### 4. Check Environment Files

**Backend .env:**
```powershell
cd UrbanSetu-main\backend
# If .env doesn't exist:
copy env.example .env
# Then edit .env with MySQL credentials
```

**Frontend .env:**
```powershell
cd UrbanSetu-main
# Create .env file:
echo REACT_APP_API_URL=http://localhost:5000/api > .env
```

---

## 🚨 Common Errors & Fixes

### Error: "python is not recognized"
**Fix:** 
- Install Python from https://python.org/
- Check "Add Python to PATH" during installation
- Restart terminal

### Error: "node is not recognized"
**Fix:**
- Install Node.js from https://nodejs.org/
- Restart terminal

### Error: "Module not found"
**Fix:**
```powershell
# Backend
cd UrbanSetu-main\backend
pip install -r requirements.txt

# Frontend
cd UrbanSetu-main
npm install
```

### Error: "Port already in use"
**Fix:**
```powershell
# Find process using port 5000
netstat -ano | findstr :5000

# Kill process (replace PID)
taskkill /PID <PID> /F

# Or change port in app.py
```

### Error: "Database connection failed"
**Fix:**
1. Make sure MySQL is running
2. Create database: `CREATE DATABASE civic_issues;`
3. Check `.env` file has correct MySQL credentials
4. Run `schema.sql` in MySQL Workbench

---

## ✅ Verification Steps

### 1. Check Backend is Running
Open browser: **http://localhost:5000/api/health**

Should see:
```json
{"status":"healthy","model_loaded":false}
```

### 2. Check Frontend is Running
Open browser: **http://localhost:3000**

Should see: Landing page of UrbanSetu

### 3. Check Terminal Output

**Backend terminal should show:**
```
* Running on http://0.0.0.0:5000
* Debug mode: on
```

**Frontend terminal should show:**
```
Compiled successfully!
Local: http://localhost:3000
```

---

## 🎯 Quick Start Checklist

- [ ] Python installed (`python --version`)
- [ ] Node.js installed (`node --version`)
- [ ] Backend dependencies installed (`pip install -r requirements.txt`)
- [ ] Frontend dependencies installed (`npm install`)
- [ ] Backend `.env` file created and configured
- [ ] Frontend `.env` file created
- [ ] MySQL database created
- [ ] Backend server started (`python app.py`)
- [ ] Frontend server started (`npm start`)
- [ ] Both terminals showing "running" messages
- [ ] Browser can access http://localhost:3000
- [ ] Browser can access http://localhost:5000/api/health

---

## 🆘 Still Not Working?

### Check These:

1. **Firewall/Antivirus**
   - May be blocking ports 3000 or 5000
   - Add exceptions for Python and Node.js

2. **Port Conflicts**
   - Another app using port 3000 or 5000?
   - Check: `netstat -ano | findstr ":3000"`
   - Check: `netstat -ano | findstr ":5000"`

3. **Terminal Errors**
   - Look at the terminal where you ran the commands
   - Copy any error messages
   - Check for red error text

4. **Browser Cache**
   - Try: Ctrl+Shift+R (hard refresh)
   - Try: Incognito/Private mode
   - Try: Different browser

---

## 📝 Step-by-Step Recovery

1. **Stop everything** (close all terminals)
2. **Install dependencies:**
   ```powershell
   cd UrbanSetu-main\backend
   pip install -r requirements.txt
   
   cd ..
   npm install
   ```
3. **Create .env files** (see above)
4. **Start backend:**
   ```powershell
   cd backend
   python app.py
   ```
5. **Start frontend** (new terminal):
   ```powershell
   cd UrbanSetu-main
   npm start
   ```
6. **Wait for both to show "running"**
7. **Open browser:** http://localhost:3000

---

**The key is: Both servers must be running in separate terminal windows!**


