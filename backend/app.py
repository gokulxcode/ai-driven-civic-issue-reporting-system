from flask import Flask, request, jsonify, send_from_directory
from flask_cors import CORS
import os
from config import Config
from extensions import db
from models import Department, User, Report, ReportImage, StatusHistory
# Try to import TensorFlow for ML predictions (optional)
TENSORFLOW_AVAILABLE = False
try:
    import tensorflow as tf
    from predict import load_model, predict_image
    TENSORFLOW_AVAILABLE = True
    print("TensorFlow available - ML predictions enabled")
except ImportError:
    TENSORFLOW_AVAILABLE = False
    print("Note: TensorFlow not installed. ML predictions disabled.")
    print("You can still use the app - manually select categories when reporting.")
    # Create dummy functions so app doesn't crash
    def load_model(path):
        return None
    def predict_image(model, path):
        return {'label': 'Pothole', 'confidence': 0.5}
from utils import save_uploaded_file
from datetime import datetime

# Global model variable
ml_model = None

def create_app(config_class=Config):
    global ml_model
    app = Flask(__name__)
    app.config.from_object(config_class)
    
    # Initialize extensions
    db.init_app(app)
    CORS(app, resources={r"/api/*": {"origins": "*"}})
    
    # Create uploads directory if it doesn't exist
    os.makedirs(app.config['UPLOAD_FOLDER'], exist_ok=True)
    
    # Load ML model on startup (if TensorFlow is available)
    if TENSORFLOW_AVAILABLE:
        try:
            import tensorflow as tf
            print(f"TensorFlow version: {tf.__version__}")
            
            if os.path.exists(app.config['MODEL_PATH']):
                ml_model = load_model(app.config['MODEL_PATH'])
                print(f"ML model loaded successfully from {app.config['MODEL_PATH']}")
            else:
                print(f"Warning: Model path does not exist: {app.config['MODEL_PATH']}")
                print("Model will need to be placed in the specified path for predictions to work.")
                print("For now, you can still submit reports - category can be selected manually.")
                ml_model = None
        except Exception as e:
            print(f"Warning: Could not load ML model: {e}")
            print("You can still use the application - category selection will be manual.")
            ml_model = None
    else:
        print("TensorFlow not available. ML predictions disabled.")
        print("Install with: pip install tensorflow>=2.20.0")
        print("Or use app without ML - all other features work normally.")
        ml_model = None
    
    # Create database tables
    with app.app_context():
        db.create_all()
    
    @app.route('/api/health', methods=['GET'])
    def health_check():
        return jsonify({
            'status': 'healthy',
            'model_loaded': ml_model is not None
        }), 200
    
    @app.route('/api/predict', methods=['POST'])
    def predict():
        try:
            # Check if image file is present
            if 'image' not in request.files:
                return jsonify({'error': 'No image file provided'}), 400
            
            image_file = request.files['image']
            if image_file.filename == '':
                return jsonify({'error': 'No image file selected'}), 400
            
            # Get form data
            latitude = request.form.get('latitude')
            longitude = request.form.get('longitude')
            description = request.form.get('description', '')
            user_id = request.form.get('user_id')
            
            # Validate required fields
            if not latitude or not longitude:
                return jsonify({'error': 'Latitude and longitude are required'}), 400
            
            try:
                latitude = float(latitude)
                longitude = float(longitude)
            except ValueError:
                return jsonify({'error': 'Invalid latitude or longitude format'}), 400
            
            # Save uploaded image
            filename = save_uploaded_file(image_file, app.config['UPLOAD_FOLDER'])
            file_path = os.path.join(app.config['UPLOAD_FOLDER'], filename)
            
            # Perform ML prediction (if model available) or use manual selection
            global ml_model
            
            # Get label from form or use ML prediction
            label = request.form.get('label')
            confidence = 0.5
            
            if TENSORFLOW_AVAILABLE and ml_model is not None:
                # Try ML prediction
                try:
                    prediction_result = predict_image(ml_model, file_path)
                    label = prediction_result['label']
                    confidence = prediction_result['confidence']
                    print(f"ML Prediction: {label} ({confidence:.2f})")
                except Exception as e:
                    print(f"Prediction failed: {e}, using manual label")
                    if not label:
                        label = 'Pothole'  # Default fallback
            else:
                # No ML available - use manual label from form
                if not label:
                    label = request.form.get('category') or 'Pothole'  # Fallback to category
                print(f"Using manual label: {label} (ML not available)")
            
            # Ensure label is set
            if not label or label not in ['Pothole', 'Garbage', 'Sewage', 'StreetLight', 'FallenTree']:
                label = 'Pothole'  # Safe default
            
            # Get department based on label
            from utils import get_department_by_label
            department = get_department_by_label(label)
            
            # Create user if user_id provided and doesn't exist
            user = None
            if user_id:
                user = User.query.get(user_id)
                if not user:
                    # Create a basic user record
                    user = User(
                        id=user_id,
                        name='Anonymous',
                        email='',
                        phone='',
                        role='citizen'
                    )
                    db.session.add(user)
                    db.session.commit()
            
            # Create report
            report = Report(
                user_id=user_id if user_id else None,
                department_id=department.id,
                label=label,
                description=description,
                latitude=latitude,
                longitude=longitude,
                status='pending',
                confidence=confidence
            )
            db.session.add(report)
            db.session.commit()
            
            # Save report image (use relative path for storage)
            relative_path = os.path.join('uploads', filename).replace('\\', '/')
            report_image = ReportImage(
                report_id=report.id,
                file_path=relative_path
            )
            db.session.add(report_image)
            
            # Create initial status history
            status_history = StatusHistory(
                report_id=report.id,
                old_status=None,
                new_status='pending',
                changed_by=user_id if user_id else None,
                note='Report created'
            )
            db.session.add(status_history)
            
            db.session.commit()
            
            return jsonify({
                'label': label,
                'confidence': float(confidence),
                'department': department.name,
                'report_id': report.id
            }), 200
            
        except Exception as e:
            db.session.rollback()
            return jsonify({'error': str(e)}), 500
    
    @app.route('/api/reports', methods=['GET'])
    def get_reports():
        try:
            user_id = request.args.get('user_id')
            reports = Report.query.filter_by(user_id=user_id).all() if user_id else Report.query.all()
            
            result = []
            for report in reports:
                department = Department.query.get(report.department_id)
                images = ReportImage.query.filter_by(report_id=report.id).all()
                
                # Build image URLs (relative paths)
                image_urls = []
                for img in images:
                    image_urls.append(img.file_path.replace('\\', '/'))
                
                result.append({
                    'id': report.id,
                    'user_id': report.user_id,
                    'department': department.name if department else None,
                    'label': report.label,
                    'description': report.description,
                    'latitude': report.latitude,
                    'longitude': report.longitude,
                    'status': report.status,
                    'confidence': report.confidence,
                    'created_at': report.created_at.isoformat() if report.created_at else None,
                    'updated_at': report.updated_at.isoformat() if report.updated_at else None,
                    'images': image_urls
                })
            
            return jsonify(result), 200
        except Exception as e:
            return jsonify({'error': str(e)}), 500
    
    @app.route('/api/reports/<int:report_id>', methods=['GET'])
    def get_report(report_id):
        try:
            report = Report.query.get_or_404(report_id)
            department = Department.query.get(report.department_id)
            images = ReportImage.query.filter_by(report_id=report.id).all()
            status_history = StatusHistory.query.filter_by(report_id=report.id).order_by(StatusHistory.created_at).all()
            
            # Build image URLs (relative paths that can be served statically)
            image_urls = []
            for img in images:
                # Return relative path - frontend will prepend server URL
                image_urls.append(img.file_path.replace('\\', '/'))
            
            return jsonify({
                'id': report.id,
                'user_id': report.user_id,
                'department': department.name if department else None,
                'label': report.label,
                'description': report.description,
                'latitude': report.latitude,
                'longitude': report.longitude,
                'status': report.status,
                'confidence': report.confidence,
                'created_at': report.created_at.isoformat() if report.created_at else None,
                'updated_at': report.updated_at.isoformat() if report.updated_at else None,
                'images': image_urls,
                'status_history': [{
                    'id': sh.id,
                    'old_status': sh.old_status,
                    'new_status': sh.new_status,
                    'changed_by': sh.changed_by,
                    'note': sh.note,
                    'created_at': sh.created_at.isoformat() if sh.created_at else None
                } for sh in status_history]
            }), 200
        except Exception as e:
            return jsonify({'error': str(e)}), 500
    
    # Serve uploaded images
    @app.route('/uploads/<path:filename>')
    def uploaded_file(filename):
        return send_from_directory(app.config['UPLOAD_FOLDER'], filename)
    
    return app


if __name__ == '__main__':
    app = create_app()
    app.run(debug=True, host='0.0.0.0', port=5000)

