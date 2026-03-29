"""
API Routes
"""
from app.routes.auth import auth_bp
from app.routes.vehicle import vehicle_bp
from app.routes.bookings import bookings_bp
from app.routes.oem import oem_bp
from app.routes.tracking import tracking_bp
from app.routes.health import health_bp

__all__ = ['auth_bp', 'vehicle_bp', 'bookings_bp', 'oem_bp', 'tracking_bp', 'health_bp']
