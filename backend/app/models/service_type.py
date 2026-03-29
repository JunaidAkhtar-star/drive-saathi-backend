"""
Service Type Model
"""
from datetime import datetime
from app import db


class ServiceType(db.Model):
    """Service type model representing available services"""
    __tablename__ = 'service_types'
    
    id = db.Column(db.Integer, primary_key=True)
    name = db.Column(db.String(100), nullable=False)  # Oil Change, Tire Rotation, etc.
    base_price = db.Column(db.Float, nullable=False)
    description = db.Column(db.Text, nullable=True)
    duration_minutes = db.Column(db.Integer, default=60)
    created_at = db.Column(db.DateTime, default=datetime.utcnow)
    
    # Relationships
    bookings = db.relationship('Booking', backref='service_type', lazy=True)
    
    def to_dict(self):
        return {
            'id': self.id,
            'name': self.name,
            'base_price': self.base_price,
            'description': self.description,
            'duration_minutes': self.duration_minutes
        }
    
    def __repr__(self):
        return f'<ServiceType {self.name}>'
