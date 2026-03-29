"""
Booking Routes - OEM Service Booking
"""
from flask import Blueprint, request, jsonify
from flask_jwt_extended import jwt_required, get_jwt_identity
from app.models.booking import Booking
from app.models.vehicle import Vehicle
from app.models.service_type import ServiceType
from app.models.garage import Garage
from app.models.user import User
from app.utils.oem_router import find_nearest_garage, calculate_eta
from app.utils.sms import sms_service
from app import db

bookings_bp = Blueprint('bookings', __name__)


@bookings_bp.route('', methods=['GET'])
@jwt_required()
def get_bookings():
    """Get all bookings for current user"""
    user_id = get_jwt_identity()
    bookings = Booking.query.filter_by(user_id=user_id).order_by(Booking.created_at.desc()).all()
    
    return jsonify([b.to_dict() for b in bookings]), 200


@bookings_bp.route('/<int:booking_id>', methods=['GET'])
@jwt_required()
def get_booking(booking_id):
    """Get a specific booking"""
    user_id = get_jwt_identity()
    booking = Booking.query.filter_by(id=booking_id, user_id=user_id).first()
    
    if not booking:
        return jsonify({'error': 'Booking not found'}), 404
    
    return jsonify(booking.to_dict()), 200


@bookings_bp.route('/oem-route', methods=['POST'])
@jwt_required()
def oem_route_booking():
    """
    Create booking using OEM route - automatic garage assignment.
    This is the main booking endpoint that:
    1. Takes vehicle_id, service_type_id, and user location
    2. Finds nearest OEM authorized garage
    3. Auto-assigns the garage to booking
    """
    user_id = get_jwt_identity()
    data = request.get_json()
    
    # Validate required fields
    required_fields = ['vehicle_id', 'service_type_id', 'lat', 'lng']
    for field in required_fields:
        if field not in data:
            return jsonify({'error': f'{field} is required'}), 400
    
    # Get vehicle
    vehicle = Vehicle.query.filter_by(id=data['vehicle_id'], user_id=user_id).first()
    if not vehicle:
        return jsonify({'error': 'Vehicle not found'}), 404
    
    # Get service type
    service_type = ServiceType.query.get(data['service_type_id'])
    if not service_type:
        return jsonify({'error': 'Service type not found'}), 404
    
    # Find nearest OEM garage
    nearest_garage = find_nearest_garage(
        vehicle_brand=vehicle.brand,
        user_lat=data['lat'],
        user_lng=data['lng'],
        max_distance_km=10
    )
    
    if not nearest_garage:
        return jsonify({
            'error': 'No OEM authorized garage found within 10km',
            'brand': vehicle.brand
        }), 404
    
    # Calculate ETA
    eta = calculate_eta(
        garage_lat=nearest_garage.lat,
        garage_lng=nearest_garage.lng,
        user_lat=data['lat'],
        user_lng=data['lng']
    )
    
    # Calculate price (base price)
    price = service_type.base_price
    
    # Create booking
    booking = Booking(
        user_id=user_id,
        vehicle_id=vehicle.id,
        service_type_id=service_type.id,
        oem_garage_id=nearest_garage.id,
        status='assigned',
        price=price,
        user_lat=data['lat'],
        user_lng=data['lng'],
        eta_minutes=eta,
        garage_lat=nearest_garage.lat,
        garage_lng=nearest_garage.lng
    )
    
    db.session.add(booking)
    db.session.commit()
    
    # Send SMS notification
    user = User.query.get(user_id)
    if user:
        sms_service.send_booking_confirmation(
            phone=user.phone,
            booking_details={
                'garage_name': nearest_garage.name,
                'service_type': service_type.name,
                'price': price
            }
        )
    
    return jsonify(booking.to_dict()), 201


@bookings_bp.route('/<int:booking_id>/status', methods=['PUT'])
@jwt_required()
def update_booking_status(booking_id):
    """Update booking status"""
    user_id = get_jwt_identity()
    booking = Booking.query.filter_by(id=booking_id, user_id=user_id).first()
    
    if not booking:
        return jsonify({'error': 'Booking not found'}), 404
    
    data = request.get_json()
    
    if 'status' not in data:
        return jsonify({'error': 'Status is required'}), 400
    
    valid_statuses = ['pending', 'assigned', 'in_progress', 'completed', 'cancelled']
    if data['status'] not in valid_statuses:
        return jsonify({'error': f'Invalid status. Must be one of: {", ".join(valid_statuses)}'}), 400
    
    old_status = booking.status
    booking.status = data['status']
    
    # If completed, set completed_at timestamp
    if data['status'] == 'completed':
        from datetime import datetime
        booking.completed_at = datetime.utcnow()
        
        # Send completion SMS
        user = User.query.get(user_id)
        if user and booking.garage:
            sms_service.send_service_complete(user.phone, booking.garage.name)
    
    db.session.commit()
    
    return jsonify(booking.to_dict()), 200


@bookings_bp.route('/<int:booking_id>/cancel', methods=['POST'])
@jwt_required()
def cancel_booking(booking_id):
    """Cancel a booking"""
    user_id = get_jwt_identity()
    booking = Booking.query.filter_by(id=booking_id, user_id=user_id).first()
    
    if not booking:
        return jsonify({'error': 'Booking not found'}), 404
    
    # Can only cancel pending or assigned bookings
    if booking.status not in ['pending', 'assigned']:
        return jsonify({'error': 'Cannot cancel booking in current status'}), 400
    
    booking.status = 'cancelled'
    db.session.commit()
    
    return jsonify(booking.to_dict()), 200


@bookings_bp.route('/active', methods=['GET'])
@jwt_required()
def get_active_booking():
    """Get the current active booking if any"""
    user_id = get_jwt_identity()
    booking = Booking.query.filter(
        Booking.user_id == user_id,
        Booking.status.in_(['pending', 'assigned', 'in_progress'])
    ).order_by(Booking.created_at.desc()).first()
    
    if not booking:
        return jsonify({'error': 'No active booking'}), 404
    
    return jsonify(booking.to_dict()), 200


@bookings_bp.route('/service-types', methods=['GET'])
def get_service_types():
    """Get all available service types"""
    service_types = ServiceType.query.all()
    return jsonify([s.to_dict() for s in service_types]), 200
