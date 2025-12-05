import { Link } from 'react-router-dom';

const HomePage = () => {
  return (
    <div>
      {/* Hero Section */}
      <section className="bg-gradient-to-r from-primary-600 to-primary-800 text-white py-20">
        <div className="container mx-auto px-4 text-center">
          <h1 className="text-5xl font-bold mb-4">
            Bienvenido a ElectroStore
          </h1>
          <p className="text-xl mb-8">
            Las mejores marcas de electrodomésticos al mejor precio
          </p>
          <Link
            to="/catalogo"
            className="bg-white text-primary-600 px-8 py-3 rounded-lg font-semibold hover:bg-primary-50 transition"
          >
            Ver Catálogo
          </Link>
        </div>
      </section>

      {/* Categories */}
      <section className="py-16">
        <div className="container mx-auto px-4">
          <h2 className="text-3xl font-bold text-center mb-12">
            Categorías Destacadas
          </h2>
          <div className="grid grid-cols-2 md:grid-cols-4 gap-6">
            {[
              { name: 'Refrigeradoras', icon: '❄️' },
              { name: 'Cocinas', icon: '🔥' },
              { name: 'Lavadoras', icon: '🌀' },
              { name: 'Televisores', icon: '📺' },
            ].map((category) => (
              <Link
                key={category.name}
                to={`/catalogo?categoria=${category.name.toLowerCase()}`}
                className="bg-white p-8 rounded-lg shadow-md hover:shadow-xl transition text-center"
              >
                <div className="text-6xl mb-4">{category.icon}</div>
                <h3 className="text-xl font-semibold">{category.name}</h3>
              </Link>
            ))}
          </div>
        </div>
      </section>

      {/* Features */}
      <section className="bg-gray-100 py-16">
        <div className="container mx-auto px-4">
          <div className="grid grid-cols-1 md:grid-cols-3 gap-8">
            <div className="text-center">
              <div className="text-4xl mb-4">🚚</div>
              <h3 className="text-xl font-semibold mb-2">Envío Gratis</h3>
              <p className="text-gray-600">
                En compras mayores a S/ 500
              </p>
            </div>
            <div className="text-center">
              <div className="text-4xl mb-4">✅</div>
              <h3 className="text-xl font-semibold mb-2">Garantía Oficial</h3>
              <p className="text-gray-600">
                Productos 100% originales
              </p>
            </div>
            <div className="text-center">
              <div className="text-4xl mb-4">💳</div>
              <h3 className="text-xl font-semibold mb-2">Pago Seguro</h3>
              <p className="text-gray-600">
                Múltiples métodos de pago
              </p>
            </div>
          </div>
        </div>
      </section>
    </div>
  );
};

export default HomePage;
