# 🔧 FIX: Connection Refused Error

## The Problem
You're getting `ERR_CONNECTION_REFUSED` because the servers aren't running.

## ✅ SOLUTION: Follow These Steps EXACTLY

### Step 1: Open File Explorer
Navigate to:
```
C:\Users\lenovo\OneDrive\Desktop\civic issue reporting system\UrbanSetu-main
```

### Step 2: Double-Click This File
**`SIMPLE_START.bat`**

This file will:
- ✅ Check all dependencies
- ✅ Install missing packages
- ✅ Create .env files
- ✅ Start both servers automatically

### Step 3: Wait for Two Windows to Open

**Window 1 - Backend:**
- Should show: `* Running on http://0.0.0.0:5000`
- **Keep this window open!**

**Window 2 - Frontend:**
- Should show: `Compiled successfully!`
- Browser should open automatically
- **Keep this window open!**

### Step 4: Open Browser
Go to: **http://localhost:3000**

---

## 🚨 If SIMPLE_START.bat Doesn't Work

### Try This Instead:

**1. Open Command Prompt (as Administrator)**

**2. Navigate to project:**
```cmd
cd "C:\Users\lenovo\OneDrive\Desktop\civic issue reporting system\UrbanSetu-main"
```

**3. Install dependencies (if not done):**
```cmd
npm install
cd backend
pip install -r requirements.txt
cd ..
```

**4. Start Backend (Terminal 1):**
```cmd
cd backend
python app.py
```
**Wait for:** `* Running on http://0.0.0.0:5000`
**Keep this window open!**

**5. Start Frontend (Terminal 2 - NEW WINDOW):**
```cmd
cd "C:\Users\lenovo\OneDrive\Desktop\civic issue reporting system\UrbanSetu-main"
npm start
```
**Wait for:** `Compiled successfully!`
**Keep this window open!**

**6. Open Browser:**
Go to: **http://localhost:3000**

---

## 🔍 Troubleshooting

### Error: "python is not recognized"
**Fix:**
1. Install Python from https://python.org/
2. During installation, check "Add Python to PATH"
3. Restart Command Prompt

### Error: "npm is not recognized"
**Fix:**
1. Install Node.js from https://nodejs.org/
2. Restart Command Prompt

### Error: "Module not found"
**Fix:**
```cmd
# Frontend
npm install

# Backend
cd backend
pip install -r requirements.txt
```

### Error: "Port already in use"
**Fix:**
1. Close all terminal windows
2. Open Task Manager (Ctrl+Shift+Esc)
3. End any Python or Node processes
4. Try starting again

### Error: "Database connection failed"
**Fix:**
1. Make sure MySQL is running
2. Create database: `CREATE DATABASE civic_issues;`
3. Edit `backend\.env` file with MySQL credentials
4. Run `backend\database\schema.sql` in MySQL Workbench

---

## ✅ Verification

### Check Backend:
Open browser: **http://localhost:5000/api/health**

Should see:
```json
{"status":"healthy","model_loaded":false}
```

### Check Frontend:
Open browser: **http://localhost:3000**

Should see: Landing page

---

## 📝 Important Notes

1. **You MUST keep both terminal windows open**
   - If you close them, servers stop
   - Connection refused = servers not running

2. **Start backend FIRST, then frontend**
   - Wait 5 seconds between them

3. **Check for errors in terminal windows**
   - Red text = error
   - Copy error messages if you need help

---

## 🆘 Still Not Working?

1. **Run DIAGNOSE_AND_FIX.bat** - This will check everything
2. **Check terminal output** - Look for error messages
3. **Check browser console** - Press F12, look at Console tab
4. **Verify paths** - Make sure you're in the correct folder

---

**The key is: Both servers must be running in separate windows!**

