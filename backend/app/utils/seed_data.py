"""
Seed Data - Initial data for the database
"""
from app.models.garage import Garage
from app.models.service_type import ServiceType
from app import db


def seed_data():
    """Seed initial data if not present"""
    
    # Check if data already exists
    if Garage.query.first() is not None:
        return
    
    # Seed Garages (Odisha - Bhubaneswar area)
    garages = [
        # Hero Garages
        Garage(
            brand='Hero',
            name='Bajrang Hero Motors',
            address='Plot No-123, Kalpana Square, Bhubaneswar, Odisha',
            lat=20.2961,
            lng=85.8245,
            phone='9437000001',
            rating=4.5,
            is_active=True
        ),
        Garage(
            brand='Hero',
            name='Sahoo Hero Service Center',
            address='Near KIIT Square, Bhubaneswar, Odisha',
            lat=20.2700,
            lng=85.8500,
            phone='9437000002',
            rating=4.2,
            is_active=True
        ),
        Garage(
            brand='Hero',
            name='Hero Motors Cuttack',
            address='Mahanadi Road, Cuttack, Odisha',
            lat=20.4625,
            lng=85.8830,
            phone='9437000003',
            rating=4.0,
            is_active=True
        ),
        
        # Maruti Garages
        Garage(
            brand='Maruti',
            name='Padma Maruti Service',
            address='Jaydev Vihar, Bhubaneswar, Odisha',
            lat=20.2800,
            lng=85.8300,
            phone='9438000001',
            rating=4.7,
            is_active=True
        ),
        Garage(
            brand='Maruti',
            name='Maruti Authorized Service Station',
            address='Nayapalli, Bhubaneswar, Odisha',
            lat=20.3100,
            lng=85.8200,
            phone='9438000002',
            rating=4.4,
            is_active=True
        ),
        Garage(
            brand='Maruti',
            name='Ganguly Maruti',
            address='Cuttack Road, Cuttack, Odisha',
            lat=20.4800,
            lng=85.9000,
            phone='9438000003',
            rating=4.1,
            is_active=True
        ),
        
        # Mahindra Garages
        Garage(
            brand='Mahindra',
            name='Tractor World Bhubaneswar',
            address='Industrial Area, Bhubaneswar, Odisha',
            lat=20.2500,
            lng=85.8100,
            phone='9439000001',
            rating=4.3,
            is_active=True
        ),
        Garage(
            brand='Mahindra',
            name='Mahindra Farm Equipment',
            address='Sambalpur Road, Angul, Odisha',
            lat=20.8400,
            lng=85.1000,
            phone='9439000002',
            rating=4.0,
            is_active=True
        ),
        Garage(
            brand='Mahindra',
            name='Mahindra Motors Rourkela',
            address='Rourkela Industrial Estate, Odisha',
            lat=22.2600,
            lng=84.8500,
            phone='9439000003',
            rating=4.2,
            is_active=True
        ),
    ]
    
    for garage in garages:
        db.session.add(garage)
    
    # Seed Service Types
    service_types = [
        ServiceType(
            name='Oil Change',
            base_price=800.0,
            description='Engine oil replacement with premium oil',
            duration_minutes=30
        ),
        ServiceType(
            name='Tire Rotation',
            base_price=500.0,
            description='Tire rotation and balancing',
            duration_minutes=45
        ),
        ServiceType(
            name='Full Service',
            base_price=2500.0,
            description='Complete vehicle service including oil, filters, and inspection',
            duration_minutes=120
        ),
        ServiceType(
            name='Brake Service',
            base_price=1500.0,
            description='Brake pad replacement and inspection',
            duration_minutes=60
        ),
        ServiceType(
            name='Battery Replacement',
            base_price=3500.0,
            description='New battery installation',
            duration_minutes=30
        ),
        ServiceType(
            name='General Inspection',
            base_price=300.0,
            description='Vehicle health checkup',
            duration_minutes=20
        ),
        ServiceType(
            name='AC Service',
            base_price=1200.0,
            description='AC cooling check and refill',
            duration_minutes=60
        ),
    ]
    
    for service in service_types:
        db.session.add(service)
    
    db.session.commit()
    print("Seed data created successfully!")
