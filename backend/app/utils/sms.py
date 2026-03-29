"""
SMS Utility - Twilio Integration for OTP and Notifications
"""
import random
import os
from datetime import datetime, timedelta


class SMSService:
    """SMS service for sending OTPs and notifications"""
    
    def __init__(self):
        self.account_sid = os.environ.get('TWILIO_ACCOUNT_SID', '')
        self.auth_token = os.environ.get('TWILIO_AUTH_TOKEN', '')
        self.phone_number = os.environ.get('TWILIO_PHONE_NUMBER', '')
        self.isConfigured = bool(self.account_sid and self.auth_token)
    
    def generate_otp(self, length=6):
        """Generate a random OTP"""
        return ''.join([str(random.randint(0, 9)) for _ in range(length)])
    
    def send_otp(self, phone, otp):
        """
        Send OTP to phone number.
 production, this would        
        In use Twilio. For development,
        we'll log the OTP and return success.
        """
        if self.isConfigured:
            try:
                from twilio.rest import Client
                client = Client(self.account_sid, self.auth_token)
                
                message = client.messages.create(
                    body=f'Your Drive Saathi OTP is: {otp}. Valid for 10 minutes.',
                    from_=self.phone_number,
                    to=phone
                )
                return {'success': True, 'message_id': message.sid}
            except Exception as e:
                print(f"Twilio Error: {e}")
                return {'success': False, 'error': str(e)}
        else:
            # Development mode - just log the OTP
            print(f"[DEV MODE] OTP for {phone}: {otp}")
            return {'success': True, 'dev_mode': True, 'otp': otp}
    
    def send_booking_confirmation(self, phone, booking_details):
        """Send booking confirmation SMS"""
        message = f"Drive Saathi: Your service booking is confirmed! " \
                  f"Garage: {booking_details.get('garage_name')}, " \
                  f"Service: {booking_details.get('service_type')}"
        
        if self.isConfigured:
            try:
                from twilio.rest import Client
                client = Client(self.account_sid, self.auth_token)
                
                message = client.messages.create(
                    body=message,
                    from_=self.phone_number,
                    to=phone
                )
                return {'success': True, 'message_id': message.sid}
            except Exception as e:
                return {'success': False, 'error': str(e)}
        else:
            print(f"[DEV MODE] Booking confirmation: {message}")
            return {'success': True, 'dev_mode': True}
    
    def send_service_complete(self, phone, garage_name):
        """Send service completion notification"""
        message = f"Drive Saathi: Service completed at {garage_name}. " \
                  f"Thank you for using Drive Saathi!"
        
        if self.isConfigured:
            try:
                from twilio.rest import Client
                client = Client(self.account_sid, self.auth_token)
                
                message = client.messages.create(
                    body=message,
                    from_=self.phone_number,
                    to=phone
                )
                return {'success': True, 'message_id': message.sid}
            except Exception as e:
                return {'success': False, 'error': str(e)}
        else:
            print(f"[DEV MODE] Service complete: {message}")
            return {'success': True, 'dev_mode': True}


# Singleton instance
sms_service = SMSService()
