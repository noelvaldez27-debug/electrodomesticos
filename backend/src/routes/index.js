/**
 * API Routes Index
 * Agrupa todas las rutas de la API
 */

const express = require('express');
const router = express.Router();

// Importar rutas
const authRoutes = require('./authRoutes');
const productRoutes = require('./productRoutes');
const categoryRoutes = require('./categoryRoutes');
const brandRoutes = require('./brandRoutes');
const orderRoutes = require('./orderRoutes');
const userRoutes = require('./userRoutes');

// Usar rutas
router.use('/auth', authRoutes);
router.use('/products', productRoutes);
router.use('/categories', categoryRoutes);
router.use('/brands', brandRoutes);
router.use('/orders', orderRoutes);
router.use('/users', userRoutes);

module.exports = router;
