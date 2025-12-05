/**
 * Category Routes
 */

const express = require('express');
const router = express.Router();
const { protect, isAdmin } = require('../middlewares/authMiddleware');

// Placeholder - implementar controlador completo
router.get('/', (req, res) => {
  res.json({ success: true, message: 'Get categories - TO IMPLEMENT' });
});

router.post('/', protect, isAdmin, (req, res) => {
  res.json({ success: true, message: 'Create category - TO IMPLEMENT' });
});

module.exports = router;
