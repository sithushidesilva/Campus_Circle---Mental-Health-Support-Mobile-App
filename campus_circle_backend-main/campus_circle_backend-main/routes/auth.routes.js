const express = require('express');
const router = express.Router();
const { body } = require('express-validator');
const authController = require('../controllers/auth.controller');
const authMiddleware = require('../middleware/auth.middleware');

// Register new user
router.post('/register', [
    body('email').isEmail().withMessage('Enter a valid email'),
    body('password').isLength({ min: 6 }).withMessage('Password must be at least 6 characters'),
    body('name').notEmpty().withMessage('Name is required')
], authController.register);

// Login user
router.post('/login', [
    body('email').isEmail().withMessage('Enter a valid email'),
    body('password').notEmpty().withMessage('Password is required')
], authController.login);

// Get user profile (protected route)
router.get('/profile', authMiddleware.verifyToken, authController.getProfile);

// Update user profile (protected route)
router.put('/profile', authMiddleware.verifyToken, authController.updateProfile);

// Refresh token
router.post('/refresh-token', authController.refreshToken);

module.exports = router;