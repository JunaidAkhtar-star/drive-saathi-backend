// src/controllers/authController.js
const jwt = require('jsonwebtoken');
const User = require('../models/User');
// const smsClient = ... // Twilio / other SMS SDK

function generateOtp() {
  return Math.floor(100000 + Math.random() * 900000).toString();
}

// POST /auth/login
async function loginWithPhone(req, res) {
  try {
    const { phone } = req.body;
    if (!phone) {
      return res.status(400).json({ error: 'Phone is required' });
    }

    const otp = generateOtp();

    let user = await User.findOne({ phone });
    if (!user) {
      user = await User.create({ phone, lastOtp: otp });
    } else {
      user.lastOtp = otp;
      await user.save();
    }

    // TODO: send OTP via SMS provider here
    // await smsClient.sendOtp(phone, otp);

    console.log(`OTP sent to ${phone}`); // no OTP logged or returned in prod

    return res.json({ message: 'OTP sent' });
  } catch (err) {
    console.error('loginWithPhone error:', err);
    return res.status(500).json({ error: 'Internal server error' });
  }
}

// POST /auth/verify
async function verifyOtp(req, res) {
  try {
    const { phone, otp } = req.body;
    if (!phone || !otp) {
      return res.status(400).json({ error: 'Phone and OTP are required' });
    }

    const user = await User.findOne({ phone });
    if (!user || !user.lastOtp || user.lastOtp !== otp) {
      return res.status(400).json({ error: 'Invalid OTP' });
    }

    user.lastOtp = null;
    await user.save();

    const token = jwt.sign(
      { phone: user.phone },
      process.env.JWT_SECRET,
      { expiresIn: '7d' }
    );

    return res.json({ message: 'OTP verified', token });
  } catch (err) {
    console.error('verifyOtp error:', err);
    return res.status(500).json({ error: 'Internal server error' });
  }
}

module.exports = { loginWithPhone, verifyOtp };