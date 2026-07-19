================================================================================
  HOW TO RUN THE APPLICATION
================================================================================

IMPORTANT: You must install dependencies FIRST, then run servers.

================================================================================
  STEP 1: INSTALL DEPENDENCIES
================================================================================

Double-click: INSTALL_AND_RUN.bat

This will:
  ✓ Install all Python dependencies (Flask, etc.)
  ✓ Install all Node.js dependencies
  ✓ Create configuration files
  ✓ Start both servers

Wait for installation to complete (may take several minutes).

================================================================================
  STEP 2: SERVERS WILL START AUTOMATICALLY
================================================================================

Two windows will open:

Window 1 - Backend:
  Should show: "Running on http://0.0.0.0:5000"
  Keep this window OPEN!

Window 2 - Frontend:
  Should show: "Compiled successfully!"
  Browser opens automatically
  Keep this window OPEN!

================================================================================
  STEP 3: USE THE APPLICATION
================================================================================

1. Browser opens automatically to: http://localhost:3000

2. If not, open browser manually:
   http://localhost:3000

3. You should see the landing page

4. Click "Get Started" or "Login" to begin

================================================================================
  VERIFICATION:
================================================================================

Test Backend:
  Open: http://localhost:5000/api/health
  Should return: {"status":"healthy"}

Test Frontend:
  Open: http://localhost:3000
  Should show: Landing page

================================================================================
  IF IT DOESN'T WORK:
================================================================================

1. Check the two windows for ERROR messages

2. Make sure dependencies installed:
   - Run INSTALL_AND_RUN.bat again
   - Or manually:
     cd backend
     pip install -r requirements-minimal.txt
     cd ..
     npm install

3. Check Python and Node.js installed:
   - python --version
   - node --version

4. Close everything and try again

================================================================================
  KEY POINTS:
================================================================================

✓ Install dependencies FIRST (INSTALL_AND_RUN.bat)
✓ Keep both terminal windows OPEN
✓ Wait for "Compiled successfully!" message
✓ Don't close windows while using app

================================================================================

