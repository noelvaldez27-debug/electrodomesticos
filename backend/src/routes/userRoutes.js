/**
 * User Routes (Admin)
 */

const express = require('express');
const router = express.Router();
const { protect, isAdmin } = require('../middlewares/authMiddleware');

// Todas las rutas requieren admin
router.use(protect, isAdmin);

// Placeholder - implementar controlador completo
router.get('/', (req, res) => {
  res.json({ success: true, message: 'Get all users - TO IMPLEMENT' });
});

router.get('/:id', (req, res) => {
  res.json({ success: true, message: 'Get user by ID - TO IMPLEMENT' });
});

router.put('/:id', (req, res) => {
  res.json({ success: true, message: 'Update user - TO IMPLEMENT' });
});

router.delete('/:id', (req, res) => {
  res.json({ success: true, message: 'Delete user - TO IMPLEMENT' });
});

module.exports = router;
