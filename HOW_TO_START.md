# 🚀 HOW TO START THE APPLICATION

## Quick Start (2 Steps)

### Step 1: Start Backend Server

**Open a NEW Terminal/Command Prompt:**

```powershell
cd "C:\Users\lenovo\OneDrive\Desktop\civic issue reporting system\UrbanSetu-main\backend"
python app.py
```

**Wait for this message:**
```
* Running on http://0.0.0.0:5000
```

**✅ Keep this terminal window open!**

---

### Step 2: Start Frontend Server

**Open ANOTHER NEW Terminal/Command Prompt:**

```powershell
cd "C:\Users\lenovo\OneDrive\Desktop\civic issue reporting system\UrbanSetu-main"
npm start
```

**Wait for this message:**
```
Compiled successfully!
Local: http://localhost:3000
```

**✅ Keep this terminal window open!**

**Browser should open automatically to http://localhost:3000**

---

## ✅ Verify It's Working

1. **Backend Check:** Open browser → http://localhost:5000/api/health
   - Should see: `{"status":"healthy","model_loaded":false}`

2. **Frontend Check:** Open browser → http://localhost:3000
   - Should see: Landing page of UrbanSetu

---

## 🔧 If You Get Errors

### Error: "python is not recognized"
- Install Python from https://python.org/
- Make sure to check "Add Python to PATH" during installation

### Error: "npm is not recognized"
- Install Node.js from https://nodejs.org/
- Restart terminal after installation

### Error: "Module not found"
**Backend:**
```powershell
cd backend
pip install -r requirements.txt
```

**Frontend:**
```powershell
npm install
```

### Error: "Database connection failed"
1. Make sure MySQL is running
2. Create database: `CREATE DATABASE civic_issues;`
3. Edit `backend\.env` file with MySQL credentials
4. Run `backend\database\schema.sql` in MySQL Workbench

### Error: "Port already in use"
- Close the terminal windows
- Kill the process using the port
- Try starting again

---

## 📝 Important Notes

1. **You need TWO terminal windows open:**
   - One for backend (Python/Flask)
   - One for frontend (Node.js/React)

2. **Both must stay running:**
   - Don't close the terminal windows
   - If you close them, servers stop

3. **Order matters:**
   - Start backend first
   - Then start frontend
   - Wait a few seconds between them

---

## 🎯 Quick Checklist

Before starting:
- [ ] Python installed (`python --version`)
- [ ] Node.js installed (`node --version`)
- [ ] Backend dependencies installed (`pip install -r requirements.txt`)
- [ ] Frontend dependencies installed (`npm install`)
- [ ] Backend `.env` file exists (copy from `env.example`)
- [ ] Frontend `.env` file exists (with `REACT_APP_API_URL=http://localhost:5000/api`)
- [ ] MySQL database created

Starting:
- [ ] Backend terminal shows "Running on http://0.0.0.0:5000"
- [ ] Frontend terminal shows "Compiled successfully!"
- [ ] Browser opens to http://localhost:3000
- [ ] No errors in terminal windows
- [ ] No errors in browser console (F12)

---

## 🆘 Still Having Issues?

1. **Check terminal output** - Look for red error messages
2. **Check browser console** - Press F12, look at Console tab
3. **Verify paths** - Make sure you're in the correct directories
4. **Check ports** - Make sure nothing else is using ports 3000 or 5000

---

**The servers are now starting! Check your terminal windows for status.**

