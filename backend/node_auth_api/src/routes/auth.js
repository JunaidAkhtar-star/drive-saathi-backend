// src/routes/auth.js
const express = require('express');
const router = express.Router();

const { loginWithPhone, verifyOtp } = require('../controllers/authController');

router.post('/login', loginWithPhone);
router.post('/verify', verifyOtp);

module.exports = router;
