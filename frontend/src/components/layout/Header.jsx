import { Link } from 'react-router-dom';
import { FaShoppingCart, FaUser, FaSignOutAlt } from 'react-icons/fa';
import { useAuth } from '../../context/AuthContext';
import { useCart } from '../../context/CartContext';

const Header = () => {
  const { isAuthenticated, user, isAdmin, logout } = useAuth();
  const { getCartCount } = useCart();

  return (
    <header className="bg-primary-600 text-white shadow-lg">
      <div className="container mx-auto px-4">
        <div className="flex items-center justify-between py-4">
          {/* Logo */}
          <Link to="/" className="text-2xl font-bold">
            ⚡ ElectroStore
          </Link>

          {/* Navigation */}
          <nav className="hidden md:flex space-x-6">
            <Link to="/" className="hover:text-primary-200">
              Inicio
            </Link>
            <Link to="/catalogo" className="hover:text-primary-200">
              Catálogo
            </Link>
            <Link to="/ofertas" className="hover:text-primary-200">
              Ofertas
            </Link>
            <Link to="/contacto" className="hover:text-primary-200">
              Contacto
            </Link>
            {isAdmin && (
              <Link to="/admin/dashboard" className="hover:text-primary-200">
                Admin
              </Link>
            )}
          </nav>

          {/* Actions */}
          <div className="flex items-center space-x-4">
            {/* Cart */}
            <Link to="/carrito" className="relative">
              <FaShoppingCart className="text-2xl hover:text-primary-200" />
              {getCartCount() > 0 && (
                <span className="absolute -top-2 -right-2 bg-red-500 text-white text-xs rounded-full h-5 w-5 flex items-center justify-center">
                  {getCartCount()}
                </span>
              )}
            </Link>

            {/* User */}
            {isAuthenticated ? (
              <div className="flex items-center space-x-3">
                <Link to="/perfil" className="hover:text-primary-200">
                  <FaUser className="text-xl" />
                </Link>
                <span className="text-sm">{user?.name}</span>
                <button
                  onClick={logout}
                  className="hover:text-primary-200"
                  title="Cerrar sesión"
                >
                  <FaSignOutAlt className="text-xl" />
                </button>
              </div>
            ) : (
              <div className="space-x-2">
                <Link
                  to="/login"
                  className="px-4 py-2 hover:bg-primary-700 rounded"
                >
                  Iniciar Sesión
                </Link>
                <Link
                  to="/register"
                  className="px-4 py-2 bg-white text-primary-600 rounded hover:bg-primary-50"
                >
                  Registrarse
                </Link>
              </div>
            )}
          </div>
        </div>
      </div>
    </header>
  );
};

export default Header;
