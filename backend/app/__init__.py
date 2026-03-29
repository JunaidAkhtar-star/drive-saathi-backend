"""
Drive Saathi - Flask Application Factory
"""
from flask import Flask
from flask_cors import CORS
from flask_jwt_extended import JWTManager
from flask_sqlalchemy import SQLAlchemy

from app.config import config


db = SQLAlchemy()
jwt = JWTManager()


def create_app(config_name='default'):
    """Application factory"""
    app = Flask(__name__)
    app.config.from_object(config[config_name])
    
    # Initialize extensions
    db.init_app(app)
    jwt.init_app(app)
    CORS(app)
    
    # Register blueprints
    from app.routes.auth import auth_bp
    from app.routes.vehicle import vehicle_bp
    from app.routes.bookings import bookings_bp
    from app.routes.oem import oem_bp
    from app.routes.tracking import tracking_bp
    from app.routes.health import health_bp
    
    app.register_blueprint(auth_bp, url_prefix='/api/auth')
    app.register_blueprint(vehicle_bp, url_prefix='/api/vehicles')
    app.register_blueprint(bookings_bp, url_prefix='/api/bookings')
    app.register_blueprint(oem_bp, url_prefix='/api/oem')
    app.register_blueprint(tracking_bp, url_prefix='/api/tracking')
    app.register_blueprint(health_bp, url_prefix='/api/health')
    
    # Create tables
    with app.app_context():
        db.create_all()
        
        # Seed initial data
        from app.utils.seed_data import seed_data
        seed_data()
    
    @app.route('/api/health')
    def health_check():
        return {'status': 'ok', 'app': 'Drive Saathi'}
    
    return app
