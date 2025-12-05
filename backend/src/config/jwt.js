/**
 * JWT Configuration
 * Configuración para JSON Web Tokens
 */

module.exports = {
  secret: process.env.JWT_SECRET || 'your-super-secret-key',
  expiresIn: process.env.JWT_EXPIRES_IN || '24h',
  refreshExpiresIn: process.env.JWT_REFRESH_EXPIRES_IN || '7d',

  // Opciones para generar tokens
  signOptions: {
    algorithm: 'HS256',
  },

  // Opciones para verificar tokens
  verifyOptions: {
    algorithms: ['HS256'],
  },
};
