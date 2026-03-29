"""
Booking Model
"""
from datetime import datetime
from app import db


class Booking(db.Model):
    """Booking model representing service appointments"""
    __tablename__ = 'bookings'
    
    id = db.Column(db.Integer, primary_key=True)
    user_id = db.Column(db.Integer, db.ForeignKey('users.id'), nullable=False)
    vehicle_id = db.Column(db.Integer, db.ForeignKey('vehicles.id'), nullable=False)
    service_type_id = db.Column(db.Integer, db.ForeignKey('service_types.id'), nullable=False)
    oem_garage_id = db.Column(db.Integer, db.ForeignKey('garages.id'), nullable=True)
    
    # Booking details
    status = db.Column(db.String(20), default='pending')  # pending, assigned, in_progress, completed, cancelled
    price = db.Column(db.Float, nullable=True)
    scheduled_date = db.Column(db.DateTime, nullable=True)
    scheduled_time = db.Column(db.String(10), nullable=True)
    
    # Location
    user_lat = db.Column(db.Float, nullable=True)
    user_lng = db.Column(db.Float, nullable=True)
    
    # Tracking
    eta_minutes = db.Column(db.Integer, nullable=True)
    garage_lat = db.Column(db.Float, nullable=True)
    garage_lng = db.Column(db.Float, nullable=True)
    
    # Timestamps
    created_at = db.Column(db.DateTime, default=datetime.utcnow)
    updated_at = db.Column(db.DateTime, default=datetime.utcnow, onupdate=datetime.utcnow)
    completed_at = db.Column(db.DateTime, nullable=True)
    
    # Notes
    notes = db.Column(db.Text, nullable=True)
    
    def to_dict(self):
        return {
            'id': self.id,
            'user_id': self.user_id,
            'vehicle_id': self.vehicle_id,
            'vehicle': self.vehicle.to_dict() if self.vehicle else None,
            'service_type_id': self.service_type_id,
            'service_type': self.service_type.to_dict() if self.service_type else None,
            'oem_garage_id': self.oem_garage_id,
            'garage': self.garage.to_dict() if self.garage else None,
            'status': self.status,
            'price': self.price,
            'scheduled_date': self.scheduled_date.isoformat() if self.scheduled_date else None,
            'scheduled_time': self.scheduled_time,
            'user_lat': self.user_lat,
            'user_lng': self.user_lng,
            'eta_minutes': self.eta_minutes,
            'garage_lat': self.garage_lat,
            'garage_lng': self.garage_lng,
            'created_at': self.created_at.isoformat() if self.created_at else None,
            'completed_at': self.completed_at.isoformat() if self.completed_at else None,
            'notes': self.notes
        }
    
    def __repr__(self):
        return f'<Booking {self.id} - {self.status}>'
