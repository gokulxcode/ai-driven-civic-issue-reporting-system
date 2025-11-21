# Civic Issue Reporting System - Flask Application

A Flask-based web application for reporting and tracking civic issues.

## Setup Instructions

1. **Create and activate virtual environment:**
   ```bash
   python -m venv .venv
   .\.venv\Scripts\activate  # Windows
   # or
   source .venv/bin/activate  # Linux/Mac
   ```

2. **Install dependencies:**
   ```bash
   pip install -r requirements.txt
   ```

3. **Run the application:**
   ```bash
   python run.py
   ```

4. **Access the application:**
   - Open your browser and go to: `http://127.0.0.1:5000`
   - The app will run in debug mode by default

## Application Structure

- `urbansetu/` - Main application package
  - `__init__.py` - Application factory
  - `config.py` - Configuration settings
  - `extensions.py` - Flask extensions (CSRF protection)
  - `main/` - Landing page routes
  - `auth/` - Authentication routes (login, register, logout)
  - `citizen/` - Citizen dashboard and complaint reporting
  - `admin/` - Admin dashboard
  - `services/` - Business logic (auth, complaints)
- `templates/` - Jinja2 HTML templates
- `static/` - CSS and static files
- `run.py` - Application entry point

## Features

- User authentication (Citizen/Admin)
- Complaint reporting and tracking
- Citizen dashboard with statistics
- Admin dashboard for managing complaints
- CSRF protection
- Responsive design with Tailwind CSS

## Routes

- `/` - Landing page
- `/auth/login` - Login page
- `/auth/register` - Registration page
- `/auth/logout` - Logout
- `/citizen/` - Citizen dashboard
- `/citizen/report` - Report a complaint
- `/citizen/tracking/<id>` - Track complaint status
- `/admin/` - Admin dashboard
- `/profile` - User profile page

## Notes

- The application uses mock data for demonstration
- CSRF tokens are automatically included in forms
- Session-based authentication
- All user-facing text uses "Civic Issue Reporting System"

