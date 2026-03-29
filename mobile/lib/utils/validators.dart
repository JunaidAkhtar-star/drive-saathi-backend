class Validators {
  static String? phone(String? value) {
    if (value == null || value.isEmpty) {
      return 'Phone number is required';
    }
    if (value.length != 10) {
      return 'Enter 10 digit phone number';
    }
    if (!RegExp(r'^[0-9]+$').hasMatch(value)) {
      return 'Enter valid phone number';
    }
    return null;
  }

  static String? otp(String? value) {
    if (value == null || value.isEmpty) {
      return 'OTP is required';
    }
    if (value.length != 6) {
      return 'Enter 6 digit OTP';
    }
    return null;
  }

  static String? required(String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return '$fieldName is required';
    }
    return null;
  }

  static String? regNo(String? value) {
    if (value == null || value.isEmpty) {
      return 'Registration number is required';
    }
    if (value.length < 4) {
      return 'Enter valid registration number';
    }
    return null;
  }
}
