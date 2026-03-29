"""
OEM Router - Find Nearest Authorized Garage
"""
from geopy.distance import geodesic
from app.models.garage import Garage
from app import db


def find_nearest_garage(vehicle_brand, user_lat, user_lng, max_distance_km=10):
    """
    Find the nearest OEM authorized garage based on user's location and vehicle brand.
    
    Args:
        vehicle_brand (str): Brand of the vehicle (Hero, Maruti, Mahindra)
        user_lat (float): User's latitude
        user_lng (float): User's longitude
        max_distance_km (int): Maximum distance in km to search
    
    Returns:
        Garage object or None
    """
    # Get all active garages for the brand
    garages = Garage.query.filter_by(
        brand=vehicle_brand,
        is_active=True
    ).all()
    
    if not garages:
        return None
    
    # Calculate distance for each garage and find the nearest
    nearest_garage = None
    min_distance = float('inf')
    
    user_location = (user_lat, user_lng)
    
    for garage in garages:
        garage_location = (garage.lat, garage.lng)
        distance = geodesic(user_location, garage_location).kilometers
        
        if distance <= max_distance_km and distance < min_distance:
            min_distance = distance
            nearest_garage = garage
    
    return nearest_garage


def calculate_eta(garage_lat, garage_lng, user_lat, user_lng, speed_kmh=30):
    """
    Calculate estimated time of arrival in minutes.
    
    Args:
        garage_lat (float): Garage latitude
        garage_lng (float): Garage longitude
        user_lat (float): User latitude
        user_lng (float): User longitude
        speed_kmh (float): Average speed in km/h
    
    Returns:
        int: ETA in minutes
    """
    garage_location = (garage_lat, garage_lng)
    user_location = (user_lat, user_lng)
    
    distance_km = geodesic(garage_location, user_location).kilometers
    eta_minutes = int((distance_km / speed_kmh) * 60)
    
    # Minimum 5 minutes
    return max(5, eta_minutes)


def get_garages_by_brand(brand, lat, lng, radius_km=50):
    """
    Get all garages for a brand within a radius.
    
    Args:
        brand (str): Vehicle brand
        lat (float): Latitude
        lng (float): Longitude
        radius_km (int): Search radius in km
    
    Returns:
        List of garages with distance
    """
    garages = Garage.query.filter_by(
        brand=brand,
        is_active=True
    ).all()
    
    user_location = (lat, lng)
    result = []
    
    for garage in garages:
        garage_location = (garage.lat, garage.lng)
        distance = geodesic(user_location, garage_location).kilometers
        
        if distance <= radius_km:
            garage_data = garage.to_dict()
            garage_data['distance_km'] = round(distance, 2)
            result.append(garage_data)
    
    # Sort by distance
    result.sort(key=lambda x: x['distance_km'])
    
    return result
