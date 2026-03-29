"""
Health Routes - Digital Vehicle Health Records
"""
from flask import Blueprint, request, jsonify
from flask_jwt_extended import jwt_required, get_jwt_identity
from app.models.booking import Booking
from app.models.vehicle import Vehicle
from app import db

health_bp = Blueprint('health', __name__)


@health_bp.route('/<int:vehicle_id>', methods=['GET'])
@jwt_required()
def get_vehicle_health(vehicle_id):
    """Get service history for a vehicle"""
    user_id = get_jwt_identity()
    
    # Verify vehicle belongs to user
    vehicle = Vehicle.query.filter_by(id=vehicle_id, user_id=user_id).first()
    if not vehicle:
        return jsonify({'error': 'Vehicle not found'}), 404
    
    # Get completed bookings for this vehicle
    bookings = Booking.query.filter_by(
        vehicle_id=vehicle_id,
        status='completed'
    ).order_by(Booking.completed_at.desc()).all()
    
    # Build service history
    service_history = []
    for booking in bookings:
        service_history.append({
            'id': booking.id,
            'service_type': booking.service_type.name if booking.service_type else None,
            'garage': booking.garage.name if booking.garage else None,
            'garage_address': booking.garage.address if booking.garage else None,
            'price': booking.price,
            'completed_at': booking.completed_at.isoformat() if booking.completed_at else None,
            'notes': booking.notes
        })
    
    return jsonify({
        'vehicle': vehicle.to_dict(),
        'service_history': service_history,
        'total_services': len(service_history),
        'total_spent': sum(b['price'] for b in service_history if b['price'])
    }), 200


@health_bp.route('/<int:vehicle_id>/summary', methods=['GET'])
@jwt_required()
def get_vehicle_health_summary(vehicle_id):
    """Get a summary of vehicle health"""
    user_id = get_jwt_identity()
    
    vehicle = Vehicle.query.filter_by(id=vehicle_id, user_id=user_id).first()
    if not vehicle:
        return jsonify({'error': 'Vehicle not found'}), 404
    
    # Get all completed bookings
    completed_bookings = Booking.query.filter_by(
        vehicle_id=vehicle_id,
        status='completed'
    ).all()
    
    # Get last service
    last_service = None
    if completed_bookings:
        sorted_bookings = sorted(completed_bookings, key=lambda x: x.completed_at, reverse=True)
        last = sorted_bookings[0]
        last_service = {
            'service_type': last.service_type.name if last.service_type else None,
            'garage': last.garage.name if last.garage else None,
            'date': last.completed_at.isoformat() if last.completed_at else None
        }
    
    # Count services by type
    service_counts = {}
    for booking in completed_bookings:
        if booking.service_type:
            name = booking.service_type.name
            service_counts[name] = service_counts.get(name, 0) + 1
    
    return jsonify({
        'vehicle': vehicle.to_dict(),
        'total_services': len(completed_bookings),
        'last_service': last_service,
        'services_by_type': service_counts
    }), 200


@health_bp.route('/all', methods=['GET'])
@jwt_required()
def get_all_vehicles_health():
    """Get health records for all user vehicles"""
    user_id = get_jwt_identity()
    
    vehicles = Vehicle.query.filter_by(user_id=user_id).all()
    
    result = []
    for vehicle in vehicles:
        completed_count = Booking.query.filter_by(
            vehicle_id=vehicle.id,
            status='completed'
        ).count()
        
        last_service = None
        last_booking = Booking.query.filter_by(
            vehicle_id=vehicle.id,
            status='completed'
        ).order_by(Booking.completed_at.desc()).first()
        
        if last_booking:
            last_service = {
                'service_type': last_booking.service_type.name if last_booking.service_type else None,
                'garage': last_booking.garage.name if last_booking.garage else None,
                'date': last_booking.completed_at.isoformat() if last_booking.completed_at else None
            }
        
        result.append({
            'vehicle': vehicle.to_dict(),
            'total_services': completed_count,
            'last_service': last_service
        })
    
    return jsonify(result), 200
