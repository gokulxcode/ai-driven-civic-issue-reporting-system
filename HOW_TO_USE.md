# 📖 How to Use the Civic Issue Reporting System

## 🚀 Starting the Application

### Quick Start (Easiest Method)

1. **Navigate to the project folder:**
   ```
   C:\Users\lenovo\OneDrive\Desktop\civic issue reporting system\UrbanSetu-main
   ```

2. **Double-click:** `COMPLETE_SETUP.bat`

3. **Wait for two windows to open:**
   - **Backend Window:** Shows "Running on http://0.0.0.0:5000"
   - **Frontend Window:** Shows "Compiled successfully!"

4. **Browser opens automatically** to http://localhost:3000

5. **Keep both windows open** while using the application

---

## 🎯 Using the Application

### Step 1: Access the Application

Open your browser and go to:
```
http://localhost:3000
```

You'll see the **Landing Page** with:
- Welcome message
- "Get Started" button
- "Login" button

---

### Step 2: Login or Register

#### Option A: Register (New User)
1. Click **"Get Started"** or **"Register"**
2. Fill in:
   - Name
   - Email
   - Password
   - Phone (optional)
   - Select **"Citizen"** as user type
3. Click **"Create Account"**
4. You'll be logged in automatically

#### Option B: Login (Existing User)
1. Click **"Login"**
2. Enter:
   - Email
   - Password
   - Select **"Citizen"** or **"Admin"**
3. Click **"Sign In"**

---

### Step 3: Report a Civic Issue

1. **After logging in**, you'll see the **Citizen Dashboard**

2. **Click "Report New Issue"** or navigate to **"Report Complaint"**

3. **Step 1: Capture Image**
   - Click **"Take Photo"** (uses camera)
   - OR Click **"Upload Image"** (select from files)
   - Wait for AI to analyze the image
   - AI will detect the issue type (Pothole, Garbage, etc.)

4. **Step 2: Fill Details**
   - **Category:** Auto-filled by AI (can change manually)
   - **Department:** Auto-assigned based on category
   - **Priority:** Select (Low, Medium, High, Urgent)
   - **Description:** Auto-generated (can edit)
   - Use microphone icon for voice description

5. **Step 3: Set Location**
   - **Address:** Auto-filled from GPS (can edit)
   - Click **"Update GPS"** to refresh location
   - Click on map to set exact location
   - Review the summary

6. **Click "Submit Report"**

7. **Success!** You'll be redirected to the dashboard

---

### Step 4: View Your Reports

1. **On the Dashboard**, you'll see:
   - **Statistics:** Total, Pending, In Progress, Resolved
   - **Recent Reports:** List of all your submitted reports

2. **Each report shows:**
   - Issue type (Pothole, Garbage, etc.)
   - Status (Pending, In Progress, Resolved)
   - Location
   - Date submitted
   - Progress indicator

3. **Click on any report** to view full details

---

### Step 5: Track Report Status

1. **Click on a report** from the dashboard

2. **View Report Details:**
   - Full description
   - Images
   - Location on map
   - Assigned department
   - AI confidence score

3. **View Status Timeline:**
   - See all status changes
   - Track progress from submission to resolution
   - View notes and updates

---

## 🔍 Features Available

### For Citizens:

✅ **Report Issues**
- Take photos or upload images
- AI-powered issue detection
- Voice description support
- GPS location tracking
- Map-based location selection

✅ **Track Reports**
- View all submitted reports
- Check status updates
- See timeline of changes
- View department assignments

✅ **Dashboard**
- Statistics overview
- Recent reports list
- Search and filter reports
- Status indicators

### For Admins:

✅ **Admin Dashboard** (if logged in as admin)
- View all reports
- Manage departments
- Update report status
- Assign to departments

---

## 📱 Navigation Guide

### Main Pages:

1. **Landing Page** (`/`)
   - Welcome screen
   - Login/Register options

2. **Citizen Dashboard** (`/citizen`)
   - Your reports overview
   - Statistics
   - Quick actions

3. **Report Complaint** (`/citizen/report`)
   - 3-step reporting process
   - Image capture
   - Details form
   - Location selection

4. **Complaint Tracking** (`/citizen/tracking/:id`)
   - Individual report details
   - Status timeline
   - Map view
   - Department info

5. **Profile** (`/profile`)
   - User information
   - Settings

---

## 🎨 UI Features

### Dark Mode
- Click the **moon/sun icon** in the header
- Toggle between light and dark themes

### Responsive Design
- Works on desktop, tablet, and mobile
- Optimized for all screen sizes

### Real-time Updates
- Status changes reflect immediately
- Live progress indicators

---

## 🔧 Troubleshooting

### Issue: Can't submit report
**Solution:**
- Make sure you've captured/uploaded an image
- Fill in all required fields
- Check internet connection (for GPS)

### Issue: AI not detecting issue
**Solution:**
- Make sure image is clear
- Try different angle/lighting
- Select category manually if needed

### Issue: Location not working
**Solution:**
- Allow browser location permissions
- Click "Update GPS" button
- Or enter address manually

### Issue: Reports not showing
**Solution:**
- Refresh the page
- Check if backend is running
- Check browser console (F12) for errors

---

## 📊 Understanding Statuses

- **Pending:** Report submitted, waiting for department
- **In Progress:** Department is working on it
- **Resolved:** Issue has been fixed
- **Closed:** Report completed

---

## 🎯 Best Practices

1. **Take Clear Photos:**
   - Good lighting
   - Focus on the issue
   - Include context (street signs, landmarks)

2. **Provide Detailed Description:**
   - What's the issue?
   - How long has it been there?
   - Any safety concerns?
   - Exact location details

3. **Set Correct Priority:**
   - **Urgent:** Safety hazards, emergencies
   - **High:** Major issues affecting many people
   - **Medium:** Standard issues
   - **Low:** Minor issues

4. **Check Status Regularly:**
   - Track your reports
   - Follow up if needed

---

## 🆘 Need Help?

### Check These:
- Browser console (F12) for errors
- Terminal windows for server status
- Network tab (F12) for API calls

### Common Commands:

**Restart Servers:**
- Close both terminal windows
- Run `COMPLETE_SETUP.bat` again

**Check Backend:**
- Open: http://localhost:5000/api/health
- Should return: `{"status":"healthy"}`

**Check Frontend:**
- Open: http://localhost:3000
- Should show landing page

---

## ✅ Quick Checklist

- [ ] Both servers running (two terminal windows open)
- [ ] Browser at http://localhost:3000
- [ ] Can see landing page
- [ ] Can login/register
- [ ] Can access dashboard
- [ ] Can submit a report
- [ ] Can view submitted reports
- [ ] Can track report status

---

**You're all set! Start reporting civic issues and making your city better! 🎉**


