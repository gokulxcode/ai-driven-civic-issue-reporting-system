import os
import uuid
from werkzeug.utils import secure_filename
from datetime import datetime

def allowed_file(filename, allowed_extensions):
    """Check if file extension is allowed"""
    return '.' in filename and \
           filename.rsplit('.', 1)[1].lower() in allowed_extensions

def save_uploaded_file(file, upload_folder):
    """
    Save uploaded file to the uploads folder.
    
    Args:
        file: File object from request
        upload_folder: Path to upload folder
        
    Returns:
        Filename of saved file
    """
    if file and file.filename:
        # Generate unique filename
        file_ext = file.filename.rsplit('.', 1)[1].lower() if '.' in file.filename else 'jpg'
        filename = f"{uuid.uuid4().hex}.{file_ext}"
        
        # Ensure filename is secure
        filename = secure_filename(filename)
        
        # Save file
        file_path = os.path.join(upload_folder, filename)
        file.save(file_path)
        
        return filename
    else:
        raise ValueError("Invalid file")

def get_department_by_label(label):
    """
    Get or create department based on label.
    
    Args:
        label: Issue label (e.g., 'Pothole', 'Garbage')
        
    Returns:
        Department object or None
    """
    # Map label to department name
    department_mapping = {
        'Pothole': 'Road Authority',
        'Garbage': 'Sanitation Department',
        'Sewage': 'Water & Sewage Board',
        'StreetLight': 'Electrical Department',
        'FallenTree': 'Parks & Horticulture'
    }
    
    department_name = department_mapping.get(label, 'General Department')
    
    # Query or create department
    from extensions import db
    from models import Department
    department = Department.query.filter_by(name=department_name).first()
    
    if not department:
        department = Department(
            name=department_name,
            contact=''
        )
        db.session.add(department)
        db.session.commit()
    
    return department

