-- ============================================================================
-- SISTEMA DE VENTAS DE ELECTRODOMÉSTICOS
-- Base de Datos: PostgreSQL
-- Versión: 1.0
-- Descripción: Script completo de creación de base de datos
-- ============================================================================

-- Crear base de datos
CREATE DATABASE electrodomesticos_db
    WITH
    ENCODING = 'UTF8'
    LC_COLLATE = 'es_PE.UTF-8'
    LC_CTYPE = 'es_PE.UTF-8'
    TEMPLATE = template0;

\c electrodomesticos_db;

-- Habilitar extensiones
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";
CREATE EXTENSION IF NOT EXISTS "pg_trgm"; -- Para búsquedas full-text

-- ============================================================================
-- TABLAS PRINCIPALES
-- ============================================================================

-- ----------------------------------------------------------------------------
-- Tabla: users - Usuarios del sistema (clientes y administradores)
-- ----------------------------------------------------------------------------
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    lastname VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    role VARCHAR(20) DEFAULT 'client' CHECK (role IN ('client', 'admin')),
    phone VARCHAR(20),
    dni VARCHAR(20),
    status VARCHAR(20) DEFAULT 'active' CHECK (status IN ('active', 'inactive', 'blocked')),
    email_verified BOOLEAN DEFAULT false,
    reset_token VARCHAR(255),
    reset_token_expires TIMESTAMP,
    last_login TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Índices para users
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_users_role ON users(role);
CREATE INDEX idx_users_status ON users(status);

COMMENT ON TABLE users IS 'Almacena información de usuarios (clientes y administradores)';
COMMENT ON COLUMN users.role IS 'Rol del usuario: client (cliente) o admin (administrador)';
COMMENT ON COLUMN users.status IS 'Estado de la cuenta: active, inactive, blocked';

-- ----------------------------------------------------------------------------
-- Tabla: categories - Categorías de productos
-- ----------------------------------------------------------------------------
CREATE TABLE categories (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    slug VARCHAR(150) UNIQUE NOT NULL,
    description TEXT,
    icon VARCHAR(255),
    parent_id INTEGER REFERENCES categories(id) ON DELETE SET NULL,
    order_position INTEGER DEFAULT 0,
    status BOOLEAN DEFAULT true,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Índices para categories
CREATE INDEX idx_categories_slug ON categories(slug);
CREATE INDEX idx_categories_parent ON categories(parent_id);
CREATE INDEX idx_categories_status ON categories(status);

COMMENT ON TABLE categories IS 'Categorías y subcategorías de productos';
COMMENT ON COLUMN categories.parent_id IS 'Categoría padre para soportar subcategorías';

-- ----------------------------------------------------------------------------
-- Tabla: brands - Marcas de productos
-- ----------------------------------------------------------------------------
CREATE TABLE brands (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    slug VARCHAR(150) UNIQUE NOT NULL,
    logo VARCHAR(255),
    description TEXT,
    country VARCHAR(100),
    website VARCHAR(255),
    status BOOLEAN DEFAULT true,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Índices para brands
CREATE INDEX idx_brands_slug ON brands(slug);
CREATE INDEX idx_brands_status ON brands(status);

COMMENT ON TABLE brands IS 'Marcas de electrodomésticos (LG, Samsung, Whirlpool, etc.)';

-- ----------------------------------------------------------------------------
-- Tabla: products - Productos electrodomésticos
-- ----------------------------------------------------------------------------
CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    sku VARCHAR(50) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    slug VARCHAR(255) UNIQUE NOT NULL,
    brand_id INTEGER REFERENCES brands(id) ON DELETE RESTRICT,
    category_id INTEGER REFERENCES categories(id) ON DELETE RESTRICT,
    model VARCHAR(100),
    description TEXT,
    short_description VARCHAR(500),
    price DECIMAL(10,2) NOT NULL CHECK (price >= 0),
    discount_price DECIMAL(10,2) CHECK (discount_price >= 0),
    discount_percentage INTEGER,
    stock INTEGER DEFAULT 0 CHECK (stock >= 0),
    min_stock INTEGER DEFAULT 5 CHECK (min_stock >= 0),
    images JSONB, -- Array de URLs de imágenes
    specifications JSONB, -- Especificaciones técnicas dinámicas
    warranty_months INTEGER DEFAULT 12,
    featured BOOLEAN DEFAULT false,
    is_new BOOLEAN DEFAULT true,
    status VARCHAR(20) DEFAULT 'active' CHECK (status IN ('active', 'inactive', 'discontinued')),
    views INTEGER DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    created_by INTEGER REFERENCES users(id) ON DELETE SET NULL
);

-- Índices para products
CREATE INDEX idx_products_sku ON products(sku);
CREATE INDEX idx_products_slug ON products(slug);
CREATE INDEX idx_products_brand ON products(brand_id);
CREATE INDEX idx_products_category ON products(category_id);
CREATE INDEX idx_products_status ON products(status);
CREATE INDEX idx_products_price ON products(price);
CREATE INDEX idx_products_featured ON products(featured);
CREATE INDEX idx_products_name_search ON products USING gin(name gin_trgm_ops);

COMMENT ON TABLE products IS 'Catálogo de productos electrodomésticos';
COMMENT ON COLUMN products.images IS 'Array JSON con URLs de imágenes [url1, url2, ...]';
COMMENT ON COLUMN products.specifications IS 'JSON con especificaciones técnicas según tipo de producto';

-- ----------------------------------------------------------------------------
-- Tabla: addresses - Direcciones de envío de usuarios
-- ----------------------------------------------------------------------------
CREATE TABLE addresses (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id) ON DELETE CASCADE,
    label VARCHAR(50), -- 'Casa', 'Oficina', etc.
    street_address VARCHAR(255) NOT NULL,
    district VARCHAR(100) NOT NULL,
    city VARCHAR(100) NOT NULL,
    postal_code VARCHAR(20),
    reference VARCHAR(255),
    is_default BOOLEAN DEFAULT false,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Índices para addresses
CREATE INDEX idx_addresses_user ON addresses(user_id);
CREATE INDEX idx_addresses_default ON addresses(user_id, is_default);

COMMENT ON TABLE addresses IS 'Direcciones de envío de los usuarios';

-- ----------------------------------------------------------------------------
-- Tabla: coupons - Cupones de descuento
-- ----------------------------------------------------------------------------
CREATE TABLE coupons (
    id SERIAL PRIMARY KEY,
    code VARCHAR(50) UNIQUE NOT NULL,
    type VARCHAR(20) NOT NULL CHECK (type IN ('percentage', 'fixed')),
    value DECIMAL(10,2) NOT NULL CHECK (value > 0),
    min_purchase DECIMAL(10,2),
    max_discount DECIMAL(10,2),
    valid_from TIMESTAMP,
    valid_until TIMESTAMP,
    max_uses INTEGER,
    used_count INTEGER DEFAULT 0,
    status BOOLEAN DEFAULT true,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Índices para coupons
CREATE INDEX idx_coupons_code ON coupons(code);
CREATE INDEX idx_coupons_status ON coupons(status);

COMMENT ON TABLE coupons IS 'Cupones de descuento aplicables a pedidos';
COMMENT ON COLUMN coupons.type IS 'Tipo de descuento: percentage (porcentaje) o fixed (monto fijo)';

-- ----------------------------------------------------------------------------
-- Tabla: orders - Pedidos de compra
-- ----------------------------------------------------------------------------
CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    order_number VARCHAR(50) UNIQUE NOT NULL,
    user_id INTEGER REFERENCES users(id) ON DELETE RESTRICT,
    subtotal DECIMAL(10,2) NOT NULL CHECK (subtotal >= 0),
    discount DECIMAL(10,2) DEFAULT 0 CHECK (discount >= 0),
    shipping_cost DECIMAL(10,2) DEFAULT 0 CHECK (shipping_cost >= 0),
    tax DECIMAL(10,2) DEFAULT 0 CHECK (tax >= 0),
    total DECIMAL(10,2) NOT NULL CHECK (total >= 0),
    status VARCHAR(20) DEFAULT 'pending' CHECK (status IN ('pending', 'confirmed', 'preparing', 'shipped', 'delivered', 'cancelled')),
    payment_method VARCHAR(30) CHECK (payment_method IN ('card', 'transfer', 'cash_on_delivery')),
    payment_status VARCHAR(20) DEFAULT 'pending' CHECK (payment_status IN ('pending', 'paid', 'refunded', 'failed')),
    shipping_address JSONB NOT NULL, -- Dirección completa en JSON
    shipping_method VARCHAR(30) CHECK (shipping_method IN ('home_delivery', 'pickup')),
    tracking_number VARCHAR(100),
    courier VARCHAR(100),
    estimated_delivery DATE,
    delivered_at TIMESTAMP,
    notes TEXT,
    coupon_code VARCHAR(50),
    invoice_type VARCHAR(20) DEFAULT 'boleta' CHECK (invoice_type IN ('boleta', 'factura')),
    invoice_data JSONB, -- Datos para factura (RUC, razón social, etc.)
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Índices para orders
CREATE INDEX idx_orders_number ON orders(order_number);
CREATE INDEX idx_orders_user ON orders(user_id);
CREATE INDEX idx_orders_status ON orders(status);
CREATE INDEX idx_orders_created ON orders(created_at);

COMMENT ON TABLE orders IS 'Pedidos de compra realizados por usuarios';
COMMENT ON COLUMN orders.shipping_address IS 'Dirección de envío almacenada como JSON';
COMMENT ON COLUMN orders.status IS 'Estado: pending, confirmed, preparing, shipped, delivered, cancelled';

-- ----------------------------------------------------------------------------
-- Tabla: order_details - Detalle de productos en cada pedido
-- ----------------------------------------------------------------------------
CREATE TABLE order_details (
    id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(id) ON DELETE CASCADE,
    product_id INTEGER REFERENCES products(id) ON DELETE RESTRICT,
    product_name VARCHAR(255) NOT NULL, -- Snapshot del nombre
    product_sku VARCHAR(50), -- Snapshot del SKU
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    price DECIMAL(10,2) NOT NULL CHECK (price >= 0), -- Precio al momento de compra
    discount DECIMAL(10,2) DEFAULT 0 CHECK (discount >= 0),
    subtotal DECIMAL(10,2) NOT NULL CHECK (subtotal >= 0),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Índices para order_details
CREATE INDEX idx_order_details_order ON order_details(order_id);
CREATE INDEX idx_order_details_product ON order_details(product_id);

COMMENT ON TABLE order_details IS 'Detalle de productos incluidos en cada pedido';
COMMENT ON COLUMN order_details.product_name IS 'Nombre del producto al momento de la compra (snapshot)';

-- ----------------------------------------------------------------------------
-- Tabla: order_status_history - Historial de cambios de estado de pedidos
-- ----------------------------------------------------------------------------
CREATE TABLE order_status_history (
    id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(id) ON DELETE CASCADE,
    previous_status VARCHAR(20),
    new_status VARCHAR(20) NOT NULL,
    notes TEXT,
    changed_by INTEGER REFERENCES users(id) ON DELETE SET NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Índices para order_status_history
CREATE INDEX idx_order_history_order ON order_status_history(order_id);

COMMENT ON TABLE order_status_history IS 'Historial de cambios de estado de pedidos para auditoría';

-- ----------------------------------------------------------------------------
-- Tabla: reviews - Reseñas y calificaciones de productos
-- ----------------------------------------------------------------------------
CREATE TABLE reviews (
    id SERIAL PRIMARY KEY,
    product_id INTEGER REFERENCES products(id) ON DELETE CASCADE,
    user_id INTEGER REFERENCES users(id) ON DELETE CASCADE,
    rating INTEGER NOT NULL CHECK (rating >= 1 AND rating <= 5),
    title VARCHAR(200),
    comment TEXT,
    verified_purchase BOOLEAN DEFAULT false,
    status VARCHAR(20) DEFAULT 'pending' CHECK (status IN ('pending', 'approved', 'rejected')),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(product_id, user_id) -- Un usuario solo puede reseñar una vez por producto
);

-- Índices para reviews
CREATE INDEX idx_reviews_product ON reviews(product_id);
CREATE INDEX idx_reviews_user ON reviews(user_id);
CREATE INDEX idx_reviews_status ON reviews(status);
CREATE INDEX idx_reviews_rating ON reviews(rating);

COMMENT ON TABLE reviews IS 'Reseñas y calificaciones de productos por clientes';
COMMENT ON COLUMN reviews.verified_purchase IS 'Si el usuario compró realmente el producto';

-- ----------------------------------------------------------------------------
-- Tabla: stock_movements - Movimientos de inventario
-- ----------------------------------------------------------------------------
CREATE TABLE stock_movements (
    id SERIAL PRIMARY KEY,
    product_id INTEGER REFERENCES products(id) ON DELETE CASCADE,
    type VARCHAR(20) NOT NULL CHECK (type IN ('purchase', 'sale', 'return', 'adjustment', 'damage')),
    quantity INTEGER NOT NULL,
    previous_stock INTEGER NOT NULL,
    new_stock INTEGER NOT NULL,
    reason VARCHAR(255),
    notes TEXT,
    order_id INTEGER REFERENCES orders(id) ON DELETE SET NULL,
    user_id INTEGER REFERENCES users(id) ON DELETE SET NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Índices para stock_movements
CREATE INDEX idx_stock_product ON stock_movements(product_id);
CREATE INDEX idx_stock_type ON stock_movements(type);
CREATE INDEX idx_stock_created ON stock_movements(created_at);

COMMENT ON TABLE stock_movements IS 'Historial de todos los movimientos de inventario';
COMMENT ON COLUMN stock_movements.type IS 'Tipo: purchase, sale, return, adjustment, damage';

-- ----------------------------------------------------------------------------
-- Tabla: favorites - Productos favoritos de usuarios
-- ----------------------------------------------------------------------------
CREATE TABLE favorites (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id) ON DELETE CASCADE,
    product_id INTEGER REFERENCES products(id) ON DELETE CASCADE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(user_id, product_id)
);

-- Índices para favorites
CREATE INDEX idx_favorites_user ON favorites(user_id);
CREATE INDEX idx_favorites_product ON favorites(product_id);

COMMENT ON TABLE favorites IS 'Lista de productos favoritos de cada usuario';

-- ----------------------------------------------------------------------------
-- Tabla: notifications - Notificaciones de disponibilidad de productos
-- ----------------------------------------------------------------------------
CREATE TABLE notifications (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id) ON DELETE CASCADE,
    product_id INTEGER REFERENCES products(id) ON DELETE CASCADE,
    email VARCHAR(150) NOT NULL,
    notified BOOLEAN DEFAULT false,
    notified_at TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Índices para notifications
CREATE INDEX idx_notifications_user ON notifications(user_id);
CREATE INDEX idx_notifications_product ON notifications(product_id);
CREATE INDEX idx_notifications_notified ON notifications(notified);

COMMENT ON TABLE notifications IS 'Usuarios que quieren ser notificados cuando producto esté disponible';

-- ----------------------------------------------------------------------------
-- Tabla: audit_logs - Logs de auditoría
-- ----------------------------------------------------------------------------
CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id) ON DELETE SET NULL,
    action VARCHAR(100) NOT NULL,
    entity_type VARCHAR(50) NOT NULL,
    entity_id INTEGER,
    old_values JSONB,
    new_values JSONB,
    ip_address VARCHAR(45),
    user_agent TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Índices para audit_logs
CREATE INDEX idx_audit_user ON audit_logs(user_id);
CREATE INDEX idx_audit_entity ON audit_logs(entity_type, entity_id);
CREATE INDEX idx_audit_created ON audit_logs(created_at);

COMMENT ON TABLE audit_logs IS 'Registro de auditoría de acciones administrativas';

-- ----------------------------------------------------------------------------
-- Tabla: search_logs - Registro de búsquedas (para análisis)
-- ----------------------------------------------------------------------------
CREATE TABLE search_logs (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id) ON DELETE SET NULL,
    search_term VARCHAR(255) NOT NULL,
    results_count INTEGER DEFAULT 0,
    filters JSONB,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Índices para search_logs
CREATE INDEX idx_search_term ON search_logs(search_term);
CREATE INDEX idx_search_created ON search_logs(created_at);

COMMENT ON TABLE search_logs IS 'Registro de búsquedas para análisis y mejora';

-- ============================================================================
-- FUNCIONES Y TRIGGERS
-- ============================================================================

-- ----------------------------------------------------------------------------
-- Función: Actualizar updated_at automáticamente
-- ----------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Aplicar trigger a tablas relevantes
CREATE TRIGGER update_users_updated_at BEFORE UPDATE ON users
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_categories_updated_at BEFORE UPDATE ON categories
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_brands_updated_at BEFORE UPDATE ON brands
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_products_updated_at BEFORE UPDATE ON products
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_addresses_updated_at BEFORE UPDATE ON addresses
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_orders_updated_at BEFORE UPDATE ON orders
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_reviews_updated_at BEFORE UPDATE ON reviews
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

-- ----------------------------------------------------------------------------
-- Función: Calcular porcentaje de descuento automáticamente
-- ----------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION calculate_discount_percentage()
RETURNS TRIGGER AS $$
BEGIN
    IF NEW.discount_price IS NOT NULL AND NEW.discount_price < NEW.price THEN
        NEW.discount_percentage = ROUND(((NEW.price - NEW.discount_price) / NEW.price) * 100);
    ELSE
        NEW.discount_percentage = NULL;
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER calculate_product_discount BEFORE INSERT OR UPDATE ON products
    FOR EACH ROW EXECUTE FUNCTION calculate_discount_percentage();

-- ----------------------------------------------------------------------------
-- Función: Generar número de pedido único
-- ----------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION generate_order_number()
RETURNS TRIGGER AS $$
BEGIN
    IF NEW.order_number IS NULL OR NEW.order_number = '' THEN
        NEW.order_number = 'ORD-' || TO_CHAR(CURRENT_TIMESTAMP, 'YYYYMMDD') || '-' || LPAD(nextval('orders_id_seq')::TEXT, 6, '0');
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER set_order_number BEFORE INSERT ON orders
    FOR EACH ROW EXECUTE FUNCTION generate_order_number();

-- ----------------------------------------------------------------------------
-- Función: Registrar movimiento de stock al crear/cancelar pedido
-- ----------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION log_stock_movement_on_order()
RETURNS TRIGGER AS $$
DECLARE
    detail RECORD;
BEGIN
    IF TG_OP = 'UPDATE' THEN
        -- Si el pedido pasa a 'cancelled', restaurar stock
        IF OLD.status != 'cancelled' AND NEW.status = 'cancelled' THEN
            FOR detail IN SELECT * FROM order_details WHERE order_id = NEW.id LOOP
                UPDATE products
                SET stock = stock + detail.quantity
                WHERE id = detail.product_id;

                INSERT INTO stock_movements (product_id, type, quantity, previous_stock, new_stock, reason, order_id)
                SELECT detail.product_id, 'return', detail.quantity, stock - detail.quantity, stock, 'Order cancelled', NEW.id
                FROM products WHERE id = detail.product_id;
            END LOOP;
        END IF;
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER handle_order_stock AFTER UPDATE ON orders
    FOR EACH ROW EXECUTE FUNCTION log_stock_movement_on_order();

-- ============================================================================
-- VISTAS
-- ============================================================================

-- ----------------------------------------------------------------------------
-- Vista: Productos con información completa (incluye marca, categoría, rating)
-- ----------------------------------------------------------------------------
CREATE OR REPLACE VIEW products_full AS
SELECT
    p.id,
    p.sku,
    p.name,
    p.slug,
    p.model,
    p.description,
    p.short_description,
    p.price,
    p.discount_price,
    p.discount_percentage,
    p.stock,
    p.images,
    p.specifications,
    p.warranty_months,
    p.featured,
    p.is_new,
    p.status,
    p.views,
    p.created_at,
    b.name AS brand_name,
    b.slug AS brand_slug,
    b.logo AS brand_logo,
    c.name AS category_name,
    c.slug AS category_slug,
    COALESCE(AVG(r.rating), 0) AS avg_rating,
    COUNT(r.id) AS review_count
FROM products p
LEFT JOIN brands b ON p.brand_id = b.id
LEFT JOIN categories c ON p.category_id = c.id
LEFT JOIN reviews r ON p.id = r.product_id AND r.status = 'approved'
GROUP BY p.id, b.name, b.slug, b.logo, c.name, c.slug;

COMMENT ON VIEW products_full IS 'Vista completa de productos con marca, categoría y rating promedio';

-- ----------------------------------------------------------------------------
-- Vista: Dashboard de estadísticas
-- ----------------------------------------------------------------------------
CREATE OR REPLACE VIEW dashboard_stats AS
SELECT
    (SELECT COUNT(*) FROM orders WHERE DATE(created_at) = CURRENT_DATE) AS orders_today,
    (SELECT COALESCE(SUM(total), 0) FROM orders WHERE DATE(created_at) = CURRENT_DATE AND status != 'cancelled') AS sales_today,
    (SELECT COUNT(*) FROM orders WHERE created_at >= DATE_TRUNC('month', CURRENT_DATE)) AS orders_month,
    (SELECT COALESCE(SUM(total), 0) FROM orders WHERE created_at >= DATE_TRUNC('month', CURRENT_DATE) AND status != 'cancelled') AS sales_month,
    (SELECT COUNT(*) FROM products WHERE stock <= min_stock AND stock > 0) AS low_stock_products,
    (SELECT COUNT(*) FROM products WHERE stock = 0) AS out_of_stock_products,
    (SELECT COUNT(*) FROM users WHERE DATE(created_at) = CURRENT_DATE) AS new_users_today,
    (SELECT COUNT(*) FROM orders WHERE status = 'pending') AS pending_orders;

COMMENT ON VIEW dashboard_stats IS 'Estadísticas para el dashboard del administrador';

-- ============================================================================
-- DATOS INICIALES (SEEDS)
-- ============================================================================

-- Usuario administrador por defecto (contraseña: Admin123!)
-- NOTA: La contraseña debe ser hasheada en el backend, este es solo un ejemplo
INSERT INTO users (name, lastname, email, password, role, email_verified) VALUES
('Admin', 'Sistema', 'admin@electrodomesticos.com', '$2a$10$XQjH7J.yGKH9KqQxqxZqxO7J7J7J7J7J7J7J7J7J7J7J7J7J7J7J7', 'admin', true);

-- Categorías principales
INSERT INTO categories (name, slug, description, icon, order_position) VALUES
('Refrigeradoras', 'refrigeradoras', 'Refrigeradoras y congeladoras de todas las capacidades', '❄️', 1),
('Cocinas', 'cocinas', 'Cocinas a gas, eléctricas e inducción', '🔥', 2),
('Lavadoras', 'lavadoras', 'Lavadoras de carga frontal y superior', '🌀', 3),
('Televisores', 'televisores', 'Smart TV y televisores de todas las pulgadas', '📺', 4),
('Microondas', 'microondas', 'Hornos microondas de diferentes capacidades', '🍲', 5),
('Laptops y Tablets', 'laptops-tablets', 'Computadoras portátiles y tablets', '💻', 6),
('Equipos de Sonido', 'equipos-sonido', 'Equipos de audio y home theater', '🔊', 7),
('Pequeños Electrodomésticos', 'pequenos-electrodomesticos', 'Licuadoras, planchas, aspiradoras y más', '🔌', 8);

-- Subcategorías
INSERT INTO categories (name, slug, description, parent_id, order_position) VALUES
('Licuadoras', 'licuadoras', 'Licuadoras y procesadores de alimentos', 8, 1),
('Planchas', 'planchas', 'Planchas de ropa', 8, 2),
('Aspiradoras', 'aspiradoras', 'Aspiradoras de mano y robot', 8, 3);

-- Marcas principales
INSERT INTO brands (name, slug, country, status) VALUES
('LG', 'lg', 'Corea del Sur', true),
('Samsung', 'samsung', 'Corea del Sur', true),
('Whirlpool', 'whirlpool', 'Estados Unidos', true),
('Electrolux', 'electrolux', 'Suecia', true),
('Bosch', 'bosch', 'Alemania', true),
('Sony', 'sony', 'Japón', true),
('Panasonic', 'panasonic', 'Japón', true),
('Indurama', 'indurama', 'Ecuador', true),
('Mabe', 'mabe', 'México', true),
('Miray', 'miray', 'Perú', true),
('Oster', 'oster', 'Estados Unidos', true),
('Philips', 'philips', 'Países Bajos', true);

-- ============================================================================
-- PERMISOS Y SEGURIDAD
-- ============================================================================

-- Crear roles de base de datos (opcional)
-- CREATE ROLE app_user WITH LOGIN PASSWORD 'secure_password_here';
-- GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;
-- GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

-- ============================================================================
-- FIN DEL SCRIPT
-- ============================================================================

-- Verificar creación de tablas
SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public'
ORDER BY table_name;

COMMENT ON DATABASE electrodomesticos_db IS 'Base de datos del sistema de ventas de electrodomésticos';
