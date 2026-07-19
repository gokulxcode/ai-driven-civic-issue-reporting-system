#!/usr/bin/env python
"""
Quick test script to verify database connection and basic setup
"""

import os
import sys
from dotenv import load_dotenv

# Load environment variables
env_path = os.path.join(os.path.dirname(__file__), '.env')
if os.path.exists(env_path):
    load_dotenv(env_path)

def test_imports():
    """Test if all required packages are installed"""
    print("Testing imports...")
    try:
        from flask import Flask
        from flask_cors import CORS
        from flask_sqlalchemy import SQLAlchemy
        import pymysql
        import tensorflow as tf
        from PIL import Image
        import numpy as np
        print("✓ All imports successful")
        return True
    except ImportError as e:
        print(f"✗ Import error: {e}")
        print("  Run: pip install -r requirements.txt")
        return False

def test_database_connection():
    """Test database connection"""
    print("\nTesting database connection...")
    try:
        from config import Config
        from extensions import db
        from app import create_app
        
        app = create_app()
        with app.app_context():
            # Try to connect
            db.engine.connect()
            print("✓ Database connection successful")
            
            # Check if tables exist
            from sqlalchemy import inspect
            inspector = inspect(db.engine)
            tables = inspector.get_table_names()
            
            expected_tables = ['departments', 'users', 'reports', 'report_images', 'status_history']
            missing_tables = [t for t in expected_tables if t not in tables]
            
            if missing_tables:
                print(f"⚠ Missing tables: {', '.join(missing_tables)}")
                print("  Run schema.sql in MySQL Workbench or let SQLAlchemy create them")
            else:
                print(f"✓ All tables exist: {', '.join(tables)}")
            
            return True
    except Exception as e:
        print(f"✗ Database connection failed: {e}")
        print("  Check:")
        print("  1. MySQL is running")
        print("  2. Database 'civic_issues' exists")
        print("  3. Credentials in .env are correct")
        return False

def test_file_structure():
    """Test if required directories exist"""
    print("\nTesting file structure...")
    try:
        backend_dir = os.path.dirname(__file__)
        
        # Check uploads directory
        uploads_dir = os.path.join(backend_dir, 'uploads')
        if not os.path.exists(uploads_dir):
            os.makedirs(uploads_dir)
            print("✓ Created uploads directory")
        else:
            print("✓ Uploads directory exists")
        
        # Check models directory
        models_dir = os.path.join(backend_dir, 'models')
        if not os.path.exists(models_dir):
            os.makedirs(models_dir)
            print("✓ Created models directory")
        else:
            print("✓ Models directory exists")
        
        # Check for model
        model_path = os.path.join(models_dir, 'saved_model')
        if os.path.exists(model_path):
            print("✓ Model directory found")
        else:
            print("⚠ Model directory not found (predictions will fail until model is added)")
        
        return True
    except Exception as e:
        print(f"✗ File structure error: {e}")
        return False

def test_config():
    """Test configuration"""
    print("\nTesting configuration...")
    try:
        from config import Config
        
        print(f"  Database: {Config.MYSQL_DATABASE}")
        print(f"  Host: {Config.MYSQL_HOST}:{Config.MYSQL_PORT}")
        print(f"  User: {Config.MYSQL_USER}")
        print(f"  Upload folder: {Config.UPLOAD_FOLDER}")
        print(f"  Model path: {Config.MODEL_PATH}")
        print("✓ Configuration loaded")
        return True
    except Exception as e:
        print(f"✗ Configuration error: {e}")
        return False

def main():
    print("="*50)
    print("Civic Issue Reporting System - Connection Test")
    print("="*50)
    
    results = []
    results.append(("Imports", test_imports()))
    results.append(("Configuration", test_config()))
    results.append(("File Structure", test_file_structure()))
    results.append(("Database", test_database_connection()))
    
    print("\n" + "="*50)
    print("Test Summary")
    print("="*50)
    
    for name, result in results:
        status = "✓ PASS" if result else "✗ FAIL"
        print(f"{status} - {name}")
    
    all_passed = all(result for _, result in results)
    
    if all_passed:
        print("\n✓ All tests passed! You can start the server.")
        print("  Run: python app.py or python run_server.py")
    else:
        print("\n⚠ Some tests failed. Please fix the issues above.")
        sys.exit(1)

if __name__ == '__main__':
    main()

