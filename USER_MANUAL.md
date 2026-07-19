# 📘 User Manual - Civic Issue Reporting System

## Table of Contents
1. [Getting Started](#getting-started)
2. [Reporting an Issue](#reporting-an-issue)
3. [Viewing Reports](#viewing-reports)
4. [Tracking Status](#tracking-status)
5. [Features Guide](#features-guide)
6. [FAQ](#faq)

---

## Getting Started

### First Time Setup

1. **Start the Application:**
   - Double-click `COMPLETE_SETUP.bat`
   - Wait for servers to start
   - Browser opens automatically

2. **Create Account:**
   - Click "Get Started"
   - Fill registration form
   - Select "Citizen" role
   - Click "Create Account"

3. **Login:**
   - Enter email and password
   - Select "Citizen"
   - Click "Sign In"

---

## Reporting an Issue

### Complete Workflow

#### Step 1: Capture Image

**Option A: Take Photo**
1. Click "Take Photo" button
2. Allow camera access when prompted
3. Position camera to capture the issue
4. Click camera icon to capture
5. Click X to cancel

**Option B: Upload Image**
1. Click "Upload Image" button
2. Select image from your device
3. Image will be analyzed automatically

**What Happens:**
- AI analyzes the image
- Detects issue type (Pothole, Garbage, etc.)
- Shows confidence percentage
- Auto-fills category and department

#### Step 2: Fill Details

**Fields to Complete:**

1. **Issue Category** (Auto-filled by AI)
   - Pothole
   - Garbage
   - Sewage
   - StreetLight
   - FallenTree

2. **Responsible Department** (Auto-assigned)
   - Road Authority
   - Sanitation Department
   - Water & Sewage Board
   - Electrical Department
   - Parks & Horticulture

3. **Priority Level**
   - **Urgent:** Safety hazards, emergencies
   - **High:** Major issues affecting many
   - **Medium:** Standard issues
   - **Low:** Minor issues

4. **Description**
   - Auto-generated from template
   - Can edit manually
   - Use microphone icon for voice input
   - Include: What, Where, When, Impact

#### Step 3: Set Location

**Automatic GPS:**
- Location detected automatically
- Address reverse-geocoded
- Shows on map

**Manual Entry:**
- Click "Update GPS" to refresh
- Enter address manually
- Click on map to set exact point

**Map Interaction:**
- Drag marker to adjust location
- Click anywhere on map
- Zoom in/out for precision

**Review Summary:**
- Check all details
- Verify location
- Confirm category
- Review description

#### Step 4: Submit

1. Click "Submit Report"
2. Report is saved to database
3. Redirected to dashboard
4. Report appears in your list

---

## Viewing Reports

### Dashboard Overview

**Statistics Cards:**
- **Total Reports:** All your submissions
- **Resolved:** Successfully fixed
- **Pending:** Awaiting action
- **In Progress:** Being worked on

**Report List:**
- Shows all your reports
- Sorted by most recent first
- Color-coded by status
- Progress bars for each

**Search & Filter:**
- Search by keyword
- Filter by status
- Filter by category
- Sort by date

**Report Card Shows:**
- Issue type icon
- Category name
- Status badge
- Location
- Date submitted
- Progress indicator

### Viewing Individual Report

**Click any report** to see:

1. **Header Information:**
   - Report ID
   - Status badge
   - Priority level
   - Date created

2. **Issue Details:**
   - Category
   - Description
   - Department assigned
   - AI confidence score

3. **Location:**
   - Full address
   - Interactive map
   - Coordinates

4. **Images:**
   - All uploaded images
   - Click to enlarge

5. **Status Timeline:**
   - Complete history
   - Status changes
   - Department notes
   - Timestamps

---

## Tracking Status

### Status Types

**Pending (Yellow)**
- Report submitted
- Waiting for department review
- Initial status

**In Progress (Blue)**
- Department has started work
- Issue being addressed
- Active resolution

**Resolved (Green)**
- Issue has been fixed
- Work completed
- Final status

### Timeline View

**Each Status Change Shows:**
- Previous status
- New status
- Changed by (user/system)
- Timestamp
- Notes/remarks

**Understanding Progress:**
- Vertical progress bar
- Percentage complete
- Color-coded stages

---

## Features Guide

### AI-Powered Detection

**How It Works:**
1. Upload/capture image
2. AI model analyzes image
3. Detects issue type
4. Calculates confidence score
5. Suggests category

**Confidence Levels:**
- **>60%:** High confidence, auto-fills form
- **<60%:** Low confidence, manual selection recommended

**Supported Issues:**
- Potholes
- Garbage accumulation
- Sewage problems
- Broken street lights
- Fallen trees

### GPS Location

**Automatic Detection:**
- Uses browser geolocation API
- Gets current coordinates
- Reverse geocodes to address
- Updates automatically

**Manual Selection:**
- Click "Update GPS" to refresh
- Enter address manually
- Click on map
- Drag marker

**Map Features:**
- Interactive Google Maps
- Zoom controls
- Marker positioning
- Address search

### Voice Description

**How to Use:**
1. Click microphone icon
2. Allow microphone access
3. Speak your description
4. Text appears automatically
5. Click again to stop

**Tips:**
- Speak clearly
- Use complete sentences
- Describe the issue in detail
- Mention location specifics

### Dark Mode

**Toggle:**
- Click moon/sun icon in header
- Switches between themes
- Preference saved
- Applies to all pages

---

## FAQ

### Q: How do I start the application?
**A:** Double-click `COMPLETE_SETUP.bat` in the UrbanSetu-main folder.

### Q: Why can't I access the website?
**A:** Make sure both servers are running (two terminal windows open).

### Q: The AI isn't detecting my issue correctly
**A:** You can manually select the category. AI is a helper, not required.

### Q: How do I know my report was submitted?
**A:** You'll be redirected to dashboard and see your report in the list.

### Q: Can I edit a submitted report?
**A:** Currently, reports cannot be edited after submission. Submit a new report if needed.

### Q: How long does it take to resolve issues?
**A:** Depends on the department and issue priority. Track status in the timeline.

### Q: Can I delete a report?
**A:** Reports cannot be deleted, but you can track their status.

### Q: What if my location is wrong?
**A:** Click "Update GPS" or manually set location on the map.

### Q: The camera isn't working
**A:** Check browser permissions, allow camera access, or use "Upload Image" instead.

### Q: How do I logout?
**A:** Click your profile/avatar, then "Logout" option.

---

## Tips for Best Results

### Taking Good Photos:
- ✅ Good lighting
- ✅ Focus on the issue
- ✅ Include context (street signs, landmarks)
- ✅ Multiple angles if possible
- ✅ Avoid blurry images

### Writing Descriptions:
- ✅ Be specific about location
- ✅ Describe the problem clearly
- ✅ Mention safety concerns
- ✅ Include time/date if relevant
- ✅ Note any previous reports

### Setting Priority:
- ✅ **Urgent:** Immediate danger
- ✅ **High:** Affects many people
- ✅ **Medium:** Standard issue
- ✅ **Low:** Minor inconvenience

---

## Keyboard Shortcuts

- **F12:** Open browser developer tools
- **Ctrl+R:** Refresh page
- **Ctrl+Shift+R:** Hard refresh
- **Esc:** Close modals/dialogs

---

## Support

### Check These If Issues:
1. Browser console (F12) for errors
2. Terminal windows for server status
3. Network tab (F12) for API calls
4. `README_FINAL.md` for setup help

---

**Happy Reporting! Help make your city better! 🏙️✨**


