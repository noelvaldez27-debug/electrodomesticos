/**
 * Rate Limiter Middleware
 * Limita el número de peticiones por IP
 */

const rateLimit = require('express-rate-limit');

// Rate limiter general
const rateLimiter = rateLimit({
  windowMs: parseInt(process.env.RATE_LIMIT_WINDOW_MS) || 15 * 60 * 1000, // 15 minutos
  max: parseInt(process.env.RATE_LIMIT_MAX_REQUESTS) || 100,
  message: {
    success: false,
    message: 'Demasiadas peticiones, intenta nuevamente más tarde',
  },
  standardHeaders: true,
  legacyHeaders: false,
});

// Rate limiter estricto para auth
const authLimiter = rateLimit({
  windowMs: 15 * 60 * 1000, // 15 minutos
  max: 5, // 5 intentos
  message: {
    success: false,
    message: 'Demasiados intentos de inicio de sesión, intenta en 15 minutos',
  },
  skipSuccessfulRequests: true,
});

// Rate limiter para creación de recursos
const createLimiter = rateLimit({
  windowMs: 60 * 1000, // 1 minuto
  max: 10,
  message: {
    success: false,
    message: 'Demasiadas operaciones, espera un momento',
  },
});

module.exports = {
  rateLimiter,
  authLimiter,
  createLimiter,
};
