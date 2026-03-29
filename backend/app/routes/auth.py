"""
Authentication Routes
"""
from flask import Blueprint, request, jsonify
from flask_jwt_extended import create_access_token, jwt_required, get_jwt_identity
from app.models.user import User
from app.utils.sms import sms_service
from app import db

auth_bp = Blueprint('auth', __name__)

# In-memory OTP storage for development
otp_storage = {}


@auth_bp.route('/login', methods=['POST'])
def login():
    """Login with phone number and send OTP"""
    data = request.get_json()
    
    if not data or 'phone' not in data:
        return jsonify({'error': 'Phone number is required'}), 400
    
    phone = data['phone']
    
    # Validate phone format
    if len(phone) < 10:
        return jsonify({'error': 'Invalid phone number'}), 400
    
    # Find or create user
    user = User.query.filter_by(phone=phone).first()
    
    if not user:
        # Create new user
        user = User(phone=phone, is_verified=False)
        db.session.add(user)
        db.session.commit()
    
    # Generate and send OTP
    otp = sms_service.generate_otp()
    otp_storage[phone] = {'otp': otp, 'expires': 10 * 60}  # 10 minutes
    
    sms_service.send_otp(phone, otp)
    
    return jsonify({
        'message': 'OTP sent successfully',
        'user_id': user.id,
        'dev_otp': otp  # Include in dev mode
    }), 200


@auth_bp.route('/verify', methods=['POST'])
def verify_otp():
    """Verify OTP and return JWT token"""
    data = request.get_json()
    
    if not data or 'phone' not in data or 'otp' not in data:
        return jsonify({'error': 'Phone and OTP are required'}), 400
    
    phone = data['phone']
    otp = data['otp']
    
    # Check OTP
    stored_otp = otp_storage.get(phone)
    
    if not stored_otp:
        return jsonify({'error': 'OTP not generated or expired'}), 400
    
    if stored_otp['otp'] != otp:
        return jsonify({'error': 'Invalid OTP'}), 400
    
    # Get or create user
    user = User.query.filter_by(phone=phone).first()
    
    if not user:
        return jsonify({'error': 'User not found'}), 404
    
    # Update user verification status
    user.is_verified = True
    db.session.commit()
    
    # Create JWT token
    access_token = create_access_token(identity=user.id)
    
    # Remove used OTP
    otp_storage.pop(phone, None)
    
    return jsonify({
        'access_token': access_token,
        'user': user.to_dict()
    }), 200


@auth_bp.route('/profile', methods=['GET'])
@jwt_required()
def get_profile():
    """Get current user profile"""
    user_id = get_jwt_identity()
    user = User.query.get(user_id)
    
    if not user:
        return jsonify({'error': 'User not found'}), 404
    
    return jsonify(user.to_dict()), 200


@auth_bp.route('/profile', methods=['PUT'])
@jwt_required()
def update_profile():
    """Update user profile"""
    user_id = get_jwt_identity()
    user = User.query.get(user_id)
    
    if not user:
        return jsonify({'error': 'User not found'}), 404
    
    data = request.get_json()
    
    if 'name' in data:
        user.name = data['name']
    
    db.session.commit()
    
    return jsonify(user.to_dict()), 200


@auth_bp.route('/refresh', methods=['POST'])
@jwt_required()
def refresh_token():
    """Refresh JWT token"""
    user_id = get_jwt_identity()
    access_token = create_access_token(identity=user_id)
    
    return jsonify({'access_token': access_token}), 200
