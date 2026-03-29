"""
Geolocation Utilities
"""
from geopy.distance import geodesic
from geopy.geocoders import Nominatim
from flask import current_app


def calculate_distance(lat1, lng1, lat2, lng2):
    """
    Calculate distance between two coordinates in kilometers.
    
    Args:
        lat1, lng1: First coordinate
        lat2, lng2: Second coordinate
    
    Returns:
        float: Distance in kilometers
    """
    location1 = (lat1, lng1)
    location2 = (lat2, lng2)
    
    return geodesic(location1, location2).kilometers


def get_address_from_coords(lat, lng):
    """
    Get address from coordinates using reverse geocoding.
    
    Args:
        lat: Latitude
        lng: Longitude
    
    Returns:
        str: Address string
    """
    try:
        geolocator = Nominatim(user_agent="drive_saathi")
        location = geolocator.reverse(f"{lat}, {lng}")
        return location.address if location else None
    except Exception as e:
        print(f"Geocoding error: {e}")
        return None


def is_within_range(lat1, lng1, lat2, lng2, max_distance_km):
    """
    Check if two coordinates are within a given distance.
    
    Args:
        lat1, lng1: First coordinate
        lat2, lng2: Second coordinate
        max_distance_km: Maximum distance in kilometers
    
    Returns:
        bool: True if within range
    """
    distance = calculate_distance(lat1, lng1, lat2, lng2)
    return distance <= max_distance_km


def format_distance(distance_km):
    """
    Format distance for display.
    
    Args:
        distance_km: Distance in kilometers
    
    Returns:
        str: Formatted distance string
    """
    if distance_km < 1:
        return f"{int(distance_km * 1000)} m"
    else:
        return f"{distance_km:.1f} km"


def validate_coordinates(lat, lng):
    """
    Validate latitude and longitude values.
    
    Args:
        lat: Latitude
        lng: Longitude
    
    Returns:
        bool: True if valid
    """
    try:
        lat = float(lat)
        lng = float(lng)
        return -90 <= lat <= 90 and -180 <= lng <= 180
    except (TypeError, ValueError):
        return False
