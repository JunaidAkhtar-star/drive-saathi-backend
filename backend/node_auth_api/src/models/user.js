// src/models/User.js
const mongoose = require('mongoose');

const userSchema = new mongoose.Schema(
  {
    phone: {
      type: String,
      required: true,
      unique: true,
    },
    lastOtp: {
      type: String,
      default: null,
    },
  },
  { timestamps: true } // createdAt, updatedAt
);

module.exports = mongoose.model('User', userSchema);// src/models/User.js
const mongoose = require('mongoose');

const userSchema = new mongoose.Schema(
  {
    phone: {
      type: String,
      required: true,
      unique: true,
    },
    lastOtp: {
      type: String,
      default: null,
    },
  },
  { timestamps: true } // createdAt, updatedAt
);

module.exports = mongoose.model('User', userSchema);