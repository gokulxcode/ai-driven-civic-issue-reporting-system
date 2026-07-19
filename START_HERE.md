# 🚀 START HERE - Quick Launch Guide

## ⚠️ If Page is Not Loading - Follow These Steps

### Step 1: Install Dependencies

**Frontend (React):**
```bash
cd UrbanSetu-main
npm install
```

**Backend (Python):**
```bash
cd UrbanSetu-main/backend
pip install -r requirements.txt
```

### Step 2: Set Up Environment Variables

**Backend (.env file):**
```bash
cd UrbanSetu-main/backend
copy env.example .env
# Then edit .env with your MySQL credentials
```

**Frontend (.env file):**
```bash
cd UrbanSetu-main
# Create .env file with:
echo REACT_APP_API_URL=http://localhost:5000/api > .env
```

### Step 3: Set Up Database

1. Open MySQL Workbench
2. Run `backend/database/schema.sql`
3. (Optional) Run `backend/database/sample_data.sql` for test data

### Step 4: Start Backend Server

**Terminal 1:**
```bash
cd UrbanSetu-main/backend
python app.py
```

You should see:
```
* Running on http://0.0.0.0:5000
```

### Step 5: Start Frontend

**Terminal 2:**
```bash
cd UrbanSetu-main
npm start
```

You should see:
```
Compiled successfully!
Local: http://localhost:3000
```

### Step 6: Open Browser

Go to: **http://localhost:3000**

---

## 🔧 Troubleshooting

### Problem: "npm start" fails
**Solution:**
```bash
# Delete node_modules and reinstall
rm -rf node_modules package-lock.json
npm install
npm start
```

### Problem: "Module not found" errors
**Solution:**
```bash
# Install missing packages
npm install react react-dom react-router-dom react-hot-toast
npm install framer-motion lucide-react date-fns
npm install react-hook-form react-leaflet leaflet
```

### Problem: Backend won't start
**Solution:**
```bash
cd backend
python test_connection.py
# Fix any issues shown
python app.py
```

### Problem: "Cannot GET /" or blank page
**Solution:**
1. Check if React dev server is running (should show on port 3000)
2. Check browser console for errors (F12)
3. Verify `public/index.html` exists
4. Try clearing browser cache

### Problem: API calls failing
**Solution:**
1. Verify backend is running on port 5000
2. Check `REACT_APP_API_URL` in `.env` file
3. Test: `curl http://localhost:5000/api/health`

### Problem: Database connection errors
**Solution:**
1. Check MySQL is running
2. Verify database exists: `SHOW DATABASES;`
3. Check `.env` file has correct credentials
4. Run `schema.sql` in MySQL Workbench

---

## ✅ Quick Verification

### Test Backend:
```bash
curl http://localhost:5000/api/health
# Should return: {"status":"healthy","model_loaded":false}
```

### Test Frontend:
1. Open http://localhost:3000
2. Should see landing page
3. Click "Get Started" or "Login"
4. No console errors (F12 → Console tab)

---

## 📝 Common Issues

### Port Already in Use
**Error:** `Port 3000 is already in use` or `Port 5000 is already in use`

**Solution:**
```bash
# Windows: Find and kill process
netstat -ano | findstr :3000
taskkill /PID <PID> /F

# Or change port in package.json:
# "start": "set PORT=3001 && react-scripts start"
```

### CORS Errors
**Solution:** Backend CORS is already configured. If still seeing errors:
1. Check backend is running
2. Verify API URL in frontend `.env`
3. Check browser console for specific error

### Blank White Screen
**Solution:**
1. Check browser console (F12)
2. Verify all imports are correct
3. Check if `public/index.html` exists
4. Try: `npm run build` to check for build errors

---

## 🆘 Still Not Working?

1. **Check Console Errors:**
   - Browser Console (F12)
   - Terminal where `npm start` is running
   - Terminal where `python app.py` is running

2. **Verify Files Exist:**
   - `public/index.html`
   - `src/index.js`
   - `src/App.js`
   - `backend/app.py`

3. **Check Versions:**
   ```bash
   node --version  # Should be 14+
   npm --version   # Should be 6+
   python --version # Should be 3.8+
   ```

4. **Clean Install:**
   ```bash
   # Frontend
   rm -rf node_modules package-lock.json
   npm install
   
   # Backend
   pip install --upgrade -r requirements.txt
   ```

---

## 📞 Need More Help?

Check these files:
- `BUGS_FIXED.md` - Known issues and fixes
- `backend/README.md` - Backend documentation
- `backend/SETUP.md` - Detailed setup guide
- `INTEGRATION_COMPLETE.md` - Integration details

