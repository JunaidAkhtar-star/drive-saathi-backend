"""
OEM Routes - OEM Garage Information
"""
from flask import Blueprint, request, jsonify
from app.models.garage import Garage
from app.utils.oem_router import get_garages_by_brand

oem_bp = Blueprint('oem', __name__)


@oem_bp.route('/garages', methods=['GET'])
def get_garages():
    """Get all garages with optional filters"""
    brand = request.args.get('brand')
    lat = request.args.get('lat', type=float)
    lng = request.args.get('lng', type=float)
    radius = request.args.get('radius', 50, type=float)
    
    if brand and lat and lng:
        # Return garages with distance
        garages = get_garages_by_brand(brand, lat, lng, radius)
        return jsonify(garages), 200
    else:
        # Return all garages
        query = Garage.query.filter_by(is_active=True)
        if brand:
            query = query.filter_by(brand=brand)
        garages = query.all()
        return jsonify([g.to_dict() for g in garages]), 200


@oem_bp.route('/garages/nearby', methods=['GET'])
def get_nearby_garages():
    """Get nearby garages for a brand"""
    brand = request.args.get('brand')
    lat = request.args.get('lat', type=float, default=20.27)
    lng = request.args.get('lng', type=float, default=85.84)
    radius = request.args.get('radius', 10, type=float)
    
    if not brand:
        return jsonify({'error': 'Brand is required'}), 400
    
    garages = get_garages_by_brand(brand, lat, lng, radius)
    return jsonify(garages), 200


@oem_bp.route('/garages/<int:garage_id>', methods=['GET'])
def get_garage(garage_id):
    """Get a specific garage"""
    garage = Garage.query.get(garage_id)
    
    if not garage:
        return jsonify({'error': 'Garage not found'}), 404
    
    return jsonify(garage.to_dict()), 200


@oem_bp.route('/brands', methods=['GET'])
def get_oem_brands():
    """Get available OEM brands"""
    return jsonify(['Hero', 'Maruti', 'Mahindra']), 200
