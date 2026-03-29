"""
Vehicle Routes
"""
from flask import Blueprint, request, jsonify
from flask_jwt_extended import jwt_required, get_jwt_identity
from app.models.vehicle import Vehicle
from app.models.user import User
from app import db

vehicle_bp = Blueprint('vehicle', __name__)


@vehicle_bp.route('', methods=['GET'])
@jwt_required()
def get_vehicles():
    """Get all vehicles for current user"""
    user_id = get_jwt_identity()
    vehicles = Vehicle.query.filter_by(user_id=user_id).all()
    
    return jsonify([v.to_dict() for v in vehicles]), 200


@vehicle_bp.route('', methods=['POST'])
@jwt_required()
def add_vehicle():
    """Add a new vehicle for the user"""
    user_id = get_jwt_identity()
    data = request.get_json()
    
    # Validate required fields
    required_fields = ['brand', 'model', 'reg_no']
    for field in required_fields:
        if field not in data:
            return jsonify({'error': f'{field} is required'}), 400
    
    # Validate brand
    valid_brands = ['Hero', 'Maruti', 'Mahindra']
    if data['brand'] not in valid_brands:
        return jsonify({'error': f'Brand must be one of: {", ".join(valid_brands)}'}), 400
    
    # Check if registration number already exists for this user
    existing = Vehicle.query.filter_by(
        user_id=user_id,
        reg_no=data['reg_no']
    ).first()
    
    if existing:
        return jsonify({'error': 'Vehicle with this registration number already exists'}), 400
    
    # Create new vehicle
    vehicle = Vehicle(
        user_id=user_id,
        brand=data['brand'],
        model=data['model'],
        reg_no=data['reg_no'],
        year=data.get('year')
    )
    
    db.session.add(vehicle)
    db.session.commit()
    
    return jsonify(vehicle.to_dict()), 201


@vehicle_bp.route('/<int:vehicle_id>', methods=['GET'])
@jwt_required()
def get_vehicle(vehicle_id):
    """Get a specific vehicle"""
    user_id = get_jwt_identity()
    vehicle = Vehicle.query.filter_by(id=vehicle_id, user_id=user_id).first()
    
    if not vehicle:
        return jsonify({'error': 'Vehicle not found'}), 404
    
    return jsonify(vehicle.to_dict()), 200


@vehicle_bp.route('/<int:vehicle_id>', methods=['PUT'])
@jwt_required()
def update_vehicle(vehicle_id):
    """Update a vehicle"""
    user_id = get_jwt_identity()
    vehicle = Vehicle.query.filter_by(id=vehicle_id, user_id=user_id).first()
    
    if not vehicle:
        return jsonify({'error': 'Vehicle not found'}), 404
    
    data = request.get_json()
    
    if 'model' in data:
        vehicle.model = data['model']
    if 'reg_no' in data:
        vehicle.reg_no = data['reg_no']
    if 'year' in data:
        vehicle.year = data['year']
    
    db.session.commit()
    
    return jsonify(vehicle.to_dict()), 200


@vehicle_bp.route('/<int:vehicle_id>', methods=['DELETE'])
@jwt_required()
def delete_vehicle(vehicle_id):
    """Delete a vehicle"""
    user_id = get_jwt_identity()
    vehicle = Vehicle.query.filter_by(id=vehicle_id, user_id=user_id).first()
    
    if not vehicle:
        return jsonify({'error': 'Vehicle not found'}), 404
    
    db.session.delete(vehicle)
    db.session.commit()
    
    return jsonify({'message': 'Vehicle deleted successfully'}), 200


@vehicle_bp.route('/brands', methods=['GET'])
def get_brands():
    """Get available vehicle brands"""
    return jsonify(['Hero', 'Maruti', 'Mahindra']), 200
