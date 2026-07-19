# 🚨 QUICK FIX - Page Not Loading

## Immediate Steps to Get It Running

### Option 1: Use Batch Files (Easiest)

1. **Double-click `start_all.bat`**
   - This starts both backend and frontend automatically
   - Wait for both windows to open
   - Backend should show: "Running on http://0.0.0.0:5000"
   - Frontend should open browser automatically

### Option 2: Manual Start

**Terminal 1 - Backend:**
```bash
cd backend
python app.py
```

**Terminal 2 - Frontend:**
```bash
npm start
```

---

## Common "Not Loading" Issues

### Issue 1: Blank White Screen

**Symptoms:** Browser shows white screen, no errors

**Fix:**
1. Open Browser Console (F12)
2. Check for red errors
3. Common causes:
   - Missing dependencies: `npm install`
   - Port conflict: Kill process on port 3000
   - Build error: Check terminal where `npm start` is running

### Issue 2: "Cannot GET /"

**Symptoms:** Browser shows "Cannot GET /" error

**Fix:**
1. Make sure React dev server is running
2. Check terminal shows: "Compiled successfully!"
3. Verify you're going to: `http://localhost:3000` (not 5000)
4. Try: `npm start` again

### Issue 3: "Module not found"

**Symptoms:** Terminal shows module errors

**Fix:**
```bash
# Delete and reinstall
rm -rf node_modules package-lock.json
npm install
npm start
```

### Issue 4: Backend Not Starting

**Symptoms:** Frontend loads but API calls fail

**Fix:**
```bash
cd backend
# Check if .env exists
if not exist .env copy env.example .env

# Install dependencies
pip install -r requirements.txt

# Test connection
python test_connection.py

# Start server
python app.py
```

### Issue 5: Port Already in Use

**Symptoms:** "Port 3000 is already in use" or "Port 5000 is already in use"

**Fix (Windows):**
```bash
# Find process using port 3000
netstat -ano | findstr :3000

# Kill process (replace PID with actual number)
taskkill /PID <PID> /F

# Or change port in package.json:
# "start": "set PORT=3001 && react-scripts start"
```

---

## Step-by-Step Recovery

### Step 1: Check Setup
```bash
# Run diagnostic
check_setup.bat
```

### Step 2: Clean Install Frontend
```bash
# Delete old files
rm -rf node_modules package-lock.json

# Reinstall
npm install

# Start
npm start
```

### Step 3: Clean Install Backend
```bash
cd backend

# Reinstall dependencies
pip install --upgrade -r requirements.txt

# Test connection
python test_connection.py

# Start server
python app.py
```

### Step 4: Verify Both Running

**Backend Check:**
- Open: http://localhost:5000/api/health
- Should see: `{"status":"healthy","model_loaded":false}`

**Frontend Check:**
- Open: http://localhost:3000
- Should see landing page

---

## Still Not Working?

### Check These:

1. **Browser Console (F12)**
   - Look for red errors
   - Copy error messages

2. **Terminal Output**
   - Check both terminals (backend + frontend)
   - Look for error messages

3. **File Structure**
   - Verify `public/index.html` exists
   - Verify `src/index.js` exists
   - Verify `src/App.js` exists

4. **Environment Variables**
   - Frontend: `.env` with `REACT_APP_API_URL=http://localhost:5000/api`
   - Backend: `backend/.env` with MySQL credentials

5. **Database**
   - MySQL running?
   - Database `civic_issues` created?
   - Run `schema.sql` in MySQL Workbench?

---

## Emergency Reset

If nothing works, try this complete reset:

```bash
# Frontend
rm -rf node_modules package-lock.json .env
npm install
echo REACT_APP_API_URL=http://localhost:5000/api > .env
npm start

# Backend (in separate terminal)
cd backend
rm -rf __pycache__ .env uploads
copy env.example .env
# Edit .env with MySQL credentials
pip install --upgrade -r requirements.txt
python app.py
```

---

## Success Indicators

✅ **Backend Running:**
- Terminal shows: `* Running on http://0.0.0.0:5000`
- http://localhost:5000/api/health returns JSON

✅ **Frontend Running:**
- Terminal shows: `Compiled successfully!`
- Browser opens to http://localhost:3000
- Landing page displays

✅ **Everything Working:**
- Can navigate pages
- Can submit reports
- Can view dashboard
- No console errors

---

## Need More Help?

Check:
- `START_HERE.md` - Complete setup guide
- `BUGS_FIXED.md` - Known issues
- Browser console errors (F12)
- Terminal error messages

