"""
Tracking Routes - Live Tracking for Bookings
"""
from flask import Blueprint, request, jsonify
from flask_jwt_extended import jwt_required, get_jwt_identity
from app.models.booking import Booking
from app.models.garage import Garage
from app.utils.oem_router import calculate_eta

tracking_bp = Blueprint('tracking', __name__)


@tracking_bp.route('/booking/<int:booking_id>', methods=['GET'])
@jwt_required()
def track_booking(booking_id):
    """Track a booking - get live garage location and ETA"""
    user_id = get_jwt_identity()
    booking = Booking.query.filter_by(id=booking_id, user_id=user_id).first()
    
    if not booking:
        return jsonify({'error': 'Booking not found'}), 404
    
    # If booking is completed, return final status
    if booking.status == 'completed':
        return jsonify({
            'booking_id': booking.id,
            'status': booking.status,
            'completed': True,
            'completed_at': booking.completed_at.isoformat() if booking.completed_at else None,
            'garage': booking.garage.to_dict() if booking.garage else None,
            'message': 'Service completed'
        }), 200
    
    # Calculate current ETA if garage is assigned
    eta = booking.eta_minutes
    if booking.garage_lat and booking.garage_lng and booking.user_lat and booking.user_lng:
        eta = calculate_eta(
            garage_lat=booking.garage_lat,
            garage_lng=booking.garage_lng,
            user_lat=booking.user_lat,
            user_lng=booking.user_lng
        )
    
    return jsonify({
        'booking_id': booking.id,
        'status': booking.status,
        'eta_minutes': eta,
        'garage_location': {
            'lat': booking.garage_lat,
            'lng': booking.garage_lng
        } if booking.garage_lat and booking.garage_lng else None,
        'user_location': {
            'lat': booking.user_lat,
            'lng': booking.user_lng
        } if booking.user_lat and booking.user_lng else None,
        'garage': booking.garage.to_dict() if booking.garage else None,
        'service_type': booking.service_type.to_dict() if booking.service_type else None,
        'vehicle': booking.vehicle.to_dict() if booking.vehicle else None,
        'price': booking.price,
        'created_at': booking.created_at.isoformat() if booking.created_at else None
    }), 200


@tracking_bp.route('/booking/<int:booking_id>/location', methods=['PUT'])
@jwt_required()
def update_garage_location(booking_id):
    """
    Update garage location (in production, this would come from garage app)
    """
    user_id = get_jwt_identity()
    booking = Booking.query.filter_by(id=booking_id, user_id=user_id).first()
    
    if not booking:
        return jsonify({'error': 'Booking not found'}), 404
    
    data = request.get_json()
    
    if 'lat' in data:
        booking.garage_lat = data['lat']
    if 'lng' in data:
        booking.garage_lng = data['lng']
    
    # Recalculate ETA
    if booking.garage_lat and booking.garage_lng and booking.user_lat and booking.user_lng:
        booking.eta_minutes = calculate_eta(
            garage_lat=booking.garage_lat,
            garage_lng=booking.garage_lng,
            user_lat=booking.user_lat,
            user_lng=booking.user_lng
        )
    
    from app import db
    db.session.commit()
    
    return jsonify(booking.to_dict()), 200


@tracking_bp.route('/active', methods=['GET'])
@jwt_required()
def get_active_tracking():
    """Get tracking for the current active booking"""
    user_id = get_jwt_identity()
    booking = Booking.query.filter(
        Booking.user_id == user_id,
        Booking.status.in_(['assigned', 'in_progress'])
    ).order_by(Booking.created_at.desc()).first()
    
    if not booking:
        return jsonify({'error': 'No active booking to track'}), 404
    
    return jsonify({
        'booking_id': booking.id,
        'status': booking.status,
        'eta_minutes': booking.eta_minutes,
        'garage_location': {
            'lat': booking.garage_lat,
            'lng': booking.garage_lng
        } if booking.garage_lat and booking.garage_lng else None,
        'garage': booking.garage.to_dict() if booking.garage else None
    }), 200
