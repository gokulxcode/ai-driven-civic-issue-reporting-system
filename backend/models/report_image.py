from extensions import db
from datetime import datetime

class ReportImage(db.Model):
    __tablename__ = 'report_images'
    
    id = db.Column(db.Integer, primary_key=True)
    report_id = db.Column(db.Integer, db.ForeignKey('reports.id'), nullable=False)
    file_path = db.Column(db.String(500), nullable=False)
    created_at = db.Column(db.DateTime, default=datetime.utcnow, nullable=False)
    
    def __repr__(self):
        return f'<ReportImage {self.id}>'
    
    def to_dict(self):
        return {
            'id': self.id,
            'report_id': self.report_id,
            'file_path': self.file_path,
            'created_at': self.created_at.isoformat() if self.created_at else None
        }

