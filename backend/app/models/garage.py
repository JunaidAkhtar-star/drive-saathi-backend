"""
Garage Model - OEM Authorized Garages
"""
from datetime import datetime
from app import db


class Garage(db.Model):
    """Garage model representing OEM authorized service centers"""
    __tablename__ = 'garages'
    
    id = db.Column(db.Integer, primary_key=True)
    brand = db.Column(db.String(50), nullable=False)  # Hero, Maruti, Mahindra
    name = db.Column(db.String(200), nullable=False)
    address = db.Column(db.Text, nullable=False)
    lat = db.Column(db.Float, nullable=False)
    lng = db.Column(db.Float, nullable=False)
    phone = db.Column(db.String(20), nullable=True)
    rating = db.Column(db.Float, default=4.0)
    is_active = db.Column(db.Boolean, default=True)
    created_at = db.Column(db.DateTime, default=datetime.utcnow)
    updated_at = db.Column(db.DateTime, default=datetime.utcnow, onupdate=datetime.utcnow)
    
    # Relationships
    bookings = db.relationship('Booking', backref='garage', lazy=True)
    
    def to_dict(self):
        return {
            'id': self.id,
            'brand': self.brand,
            'name': self.name,
            'address': self.address,
            'lat': self.lat,
            'lng': self.lng,
            'phone': self.phone,
            'rating': self.rating,
            'is_active': self.is_active
        }
    
    def __repr__(self):
        return f'<Garage {self.brand} - {self.name}>'
