"""
Vehicle Model
"""
from datetime import datetime
from app import db


class Vehicle(db.Model):
    """Vehicle model representing user's vehicle"""
    __tablename__ = 'vehicles'
    
    id = db.Column(db.Integer, primary_key=True)
    user_id = db.Column(db.Integer, db.ForeignKey('users.id'), nullable=False)
    brand = db.Column(db.String(50), nullable=False)  # Hero, Maruti, Mahindra
    model = db.Column(db.String(100), nullable=False)
    reg_no = db.Column(db.String(20), nullable=False)
    year = db.Column(db.Integer, nullable=True)
    created_at = db.Column(db.DateTime, default=datetime.utcnow)
    updated_at = db.Column(db.DateTime, default=datetime.utcnow, onupdate=datetime.utcnow)
    
    # Relationships
    bookings = db.relationship('Booking', backref='vehicle', lazy=True, cascade='all, delete-orphan')
    
    def to_dict(self):
        return {
            'id': self.id,
            'user_id': self.user_id,
            'brand': self.brand,
            'model': self.model,
            'reg_no': self.reg_no,
            'year': self.year,
            'created_at': self.created_at.isoformat() if self.created_at else None
        }
    
    def __repr__(self):
        return f'<Vehicle {self.brand} {self.model} - {self.reg_no}>'
