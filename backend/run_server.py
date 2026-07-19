#!/usr/bin/env python
"""
Run script for Flask backend server
Handles environment variables and error checking
"""

import os
import sys
from dotenv import load_dotenv

# Load environment variables from .env file
env_path = os.path.join(os.path.dirname(__file__), '.env')
if os.path.exists(env_path):
    load_dotenv(env_path)
    print("✓ Loaded environment variables from .env")
else:
    print("⚠ Warning: .env file not found. Using default values.")
    print("  Create a .env file from env.example for proper configuration.")

# Check if required packages are installed
try:
    from app import create_app
    print("✓ All imports successful")
except ImportError as e:
    print(f"✗ Import error: {e}")
    print("  Please install requirements: pip install -r requirements.txt")
    sys.exit(1)

# Check database connection
try:
    from config import Config
    from extensions import db
    
    app = create_app()
    with app.app_context():
        # Try to connect to database
        db.engine.connect()
        print("✓ Database connection successful")
except Exception as e:
    print(f"⚠ Database connection warning: {e}")
    print("  Make sure MySQL is running and credentials in .env are correct")
    print("  You can still start the server, but database operations may fail.")

# Run the app
if __name__ == '__main__':
    app = create_app()
    print("\n" + "="*50)
    print("Starting Flask Backend Server")
    print("="*50)
    print(f"Server: http://localhost:5000")
    print(f"API Base: http://localhost:5000/api")
    print(f"Health Check: http://localhost:5000/api/health")
    print("="*50 + "\n")
    
    try:
        app.run(debug=True, host='0.0.0.0', port=5000)
    except KeyboardInterrupt:
        print("\n\nServer stopped by user")
    except Exception as e:
        print(f"\n✗ Server error: {e}")
        sys.exit(1)

