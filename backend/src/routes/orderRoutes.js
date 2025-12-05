/**
 * Order Routes
 */

const express = require('express');
const router = express.Router();
const { protect, isAdmin } = require('../middlewares/authMiddleware');

// Placeholder - implementar controlador completo
router.get('/', protect, (req, res) => {
  res.json({ success: true, message: 'Get user orders - TO IMPLEMENT' });
});

router.post('/', protect, (req, res) => {
  res.json({ success: true, message: 'Create order - TO IMPLEMENT' });
});

router.get('/admin/all', protect, isAdmin, (req, res) => {
  res.json({ success: true, message: 'Get all orders - TO IMPLEMENT' });
});

module.exports = router;
