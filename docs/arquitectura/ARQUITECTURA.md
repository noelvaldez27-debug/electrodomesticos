# ARQUITECTURA DEL SISTEMA DE VENTAS DE ELECTRODOMÉSTICOS

## ÍNDICE
1. [Visión General](#visión-general)
2. [Arquitectura de Alto Nivel](#arquitectura-de-alto-nivel)
3. [Stack Tecnológico](#stack-tecnológico)
4. [Componentes del Sistema](#componentes-del-sistema)
5. [Modelo de Datos](#modelo-de-datos)
6. [Patrones de Diseño](#patrones-de-diseño)
7. [Seguridad](#seguridad)
8. [Escalabilidad](#escalabilidad)
9. [Despliegue](#despliegue)

---

## VISIÓN GENERAL

El sistema de ventas de electrodomésticos es una aplicación web e-commerce de arquitectura moderna basada en:

- **Frontend SPA (Single Page Application):** React + Redux/Context API
- **Backend API RESTful:** Node.js + Express
- **Base de Datos Relacional:** PostgreSQL
- **Autenticación:** JWT (JSON Web Tokens)
- **Almacenamiento de archivos:** Local/Cloud (AWS S3, Cloudinary)
- **Email:** Nodemailer + plantillas HTML

### Características Arquitectónicas

- ✅ **Separación de responsabilidades:** Frontend y Backend completamente desacoplados
- ✅ **Arquitectura por capas:** Controladores, Servicios, Modelos, Rutas
- ✅ **API RESTful:** Comunicación mediante HTTP/JSON
- ✅ **Stateless:** El servidor no mantiene estado de sesión
- ✅ **Escalable:** Diseñado para crecer horizontalmente
- ✅ **Mantenible:** Código modular y bien organizado

---

## ARQUITECTURA DE ALTO NIVEL

```
┌─────────────────────────────────────────────────────────────┐
│                        CLIENTE (BROWSER)                     │
│                                                              │
│  ┌────────────────────────────────────────────────────┐    │
│  │           REACT FRONTEND (SPA)                     │    │
│  │  - Components (UI)                                 │    │
│  │  - Pages (Routes)                                  │    │
│  │  - Context/Redux (State Management)                │    │
│  │  - Services (API Calls)                            │    │
│  └────────────────────────────────────────────────────┘    │
└──────────────────────┬───────────────────────────────────────┘
                       │ HTTPS / REST API
                       │ (JSON)
┌──────────────────────▼───────────────────────────────────────┐
│                    BACKEND (NODE.JS + EXPRESS)               │
│                                                              │
│  ┌────────────────────────────────────────────────────┐    │
│  │              CAPA DE PRESENTACIÓN                  │    │
│  │  - Routes (Endpoints)                              │    │
│  │  - Middlewares (Auth, Validation, Error Handling)  │    │
│  └────────────────────────────────────────────────────┘    │
│                           │                                  │
│  ┌────────────────────────▼────────────────────────────┐   │
│  │              CAPA DE LÓGICA DE NEGOCIO             │   │
│  │  - Controllers (Orquestación)                      │   │
│  │  - Services (Lógica de negocio)                    │   │
│  │  - Utils (Funciones auxiliares)                    │   │
│  └────────────────────────────────────────────────────┘   │
│                           │                                  │
│  ┌────────────────────────▼────────────────────────────┐   │
│  │              CAPA DE ACCESO A DATOS                │   │
│  │  - Models (Sequelize/TypeORM)                      │   │
│  │  - Repositories (Consultas)                        │   │
│  └────────────────────────────────────────────────────┘   │
└──────────────────────┬───────────────────────────────────────┘
                       │ SQL
                       │
┌──────────────────────▼───────────────────────────────────────┐
│                    BASE DE DATOS (PostgreSQL)                │
│  - Tablas normalizadas                                       │
│  - Índices optimizados                                       │
│  - Constraints e integridad referencial                      │
└──────────────────────────────────────────────────────────────┘

┌──────────────────────────────────────────────────────────────┐
│                    SERVICIOS EXTERNOS                         │
│  - Email Service (Nodemailer + SMTP)                         │
│  - File Storage (AWS S3 / Cloudinary / Local)                │
│  - Payment Gateway (Stripe/PayPal - opcional)                │
└──────────────────────────────────────────────────────────────┘
```

---

## STACK TECNOLÓGICO

### FRONTEND

#### Framework y Librerías Core
- **React 18.x:** Framework principal para UI
- **React Router 6.x:** Navegación y rutas
- **Axios:** Cliente HTTP para llamadas a API
- **React Hook Form:** Gestión de formularios
- **Yup:** Validación de esquemas

#### Gestión de Estado
- **Context API + useReducer:** State management nativo de React
- **Redux Toolkit (alternativa):** Si se requiere state global complejo

#### UI y Estilos
- **Tailwind CSS:** Framework de utilidades CSS
- **Styled Components (alternativa):** CSS-in-JS
- **Material-UI o Ant Design (opcional):** Componentes pre-construidos
- **React Icons:** Biblioteca de íconos
- **Swiper.js:** Carruseles de imágenes

#### Utilidades
- **date-fns:** Manejo de fechas
- **react-toastify:** Notificaciones toast
- **recharts:** Gráficos y estadísticas
- **react-table:** Tablas avanzadas

### BACKEND

#### Framework y Core
- **Node.js 18.x LTS:** Runtime de JavaScript
- **Express 4.x:** Framework web minimalista
- **TypeScript (opcional):** Tipado estático

#### ORM y Base de Datos
- **Sequelize 6.x:** ORM para PostgreSQL
- **pg:** Driver de PostgreSQL
- **PostgreSQL 14.x:** Base de datos relacional

#### Autenticación y Seguridad
- **jsonwebtoken:** Generación y validación de JWT
- **bcryptjs:** Encriptación de contraseñas
- **express-validator:** Validación de datos de entrada
- **helmet:** Headers de seguridad HTTP
- **cors:** Configuración de CORS
- **express-rate-limit:** Limitación de peticiones

#### Almacenamiento y Archivos
- **multer:** Upload de archivos
- **sharp:** Procesamiento de imágenes
- **aws-sdk (opcional):** Integración con AWS S3
- **cloudinary (opcional):** Gestión de imágenes en la nube

#### Email
- **nodemailer:** Envío de correos
- **handlebars:** Plantillas de email HTML

#### Testing
- **Jest:** Framework de testing
- **Supertest:** Testing de APIs HTTP
- **Mocha + Chai (alternativa):** Testing

#### Utilidades
- **dotenv:** Variables de entorno
- **morgan:** Logger de peticiones HTTP
- **winston:** Logger avanzado
- **moment/date-fns:** Manejo de fechas
- **joi:** Validación de esquemas

### INFRAESTRUCTURA

#### Contenedores
- **Docker:** Containerización de la aplicación
- **Docker Compose:** Orquestación de servicios

#### Control de Versiones
- **Git:** Sistema de control de versiones
- **GitHub/GitLab:** Repositorio remoto

#### CI/CD (Opcional)
- **GitHub Actions:** Integración continua
- **Jenkins:** Automatización de despliegues

---

## COMPONENTES DEL SISTEMA

### 1. FRONTEND - ESTRUCTURA DE CARPETAS

```
frontend/
├── public/
│   ├── index.html
│   ├── favicon.ico
│   └── assets/
│       └── images/
├── src/
│   ├── components/          # Componentes reutilizables
│   │   ├── common/         # Componentes comunes
│   │   │   ├── Button.jsx
│   │   │   ├── Input.jsx
│   │   │   ├── Modal.jsx
│   │   │   ├── Loading.jsx
│   │   │   ├── Pagination.jsx
│   │   │   └── Card.jsx
│   │   ├── layout/         # Layout components
│   │   │   ├── Header.jsx
│   │   │   ├── Footer.jsx
│   │   │   ├── Sidebar.jsx
│   │   │   └── Navbar.jsx
│   │   ├── client/         # Componentes del cliente
│   │   │   ├── ProductCard.jsx
│   │   │   ├── ProductDetail.jsx
│   │   │   ├── Cart.jsx
│   │   │   ├── CartItem.jsx
│   │   │   ├── Checkout.jsx
│   │   │   ├── OrderTracking.jsx
│   │   │   └── ProductFilters.jsx
│   │   └── admin/          # Componentes del admin
│   │       ├── Dashboard.jsx
│   │       ├── ProductForm.jsx
│   │       ├── OrderList.jsx
│   │       ├── UserList.jsx
│   │       ├── StockManager.jsx
│   │       └── ReportGenerator.jsx
│   ├── pages/              # Páginas principales
│   │   ├── client/
│   │   │   ├── HomePage.jsx
│   │   │   ├── LoginPage.jsx
│   │   │   ├── RegisterPage.jsx
│   │   │   ├── CatalogPage.jsx
│   │   │   ├── ProductDetailPage.jsx
│   │   │   ├── CartPage.jsx
│   │   │   ├── CheckoutPage.jsx
│   │   │   ├── OrderHistoryPage.jsx
│   │   │   ├── OrderDetailPage.jsx
│   │   │   ├── ProfilePage.jsx
│   │   │   └── TrackOrderPage.jsx
│   │   └── admin/
│   │       ├── AdminDashboard.jsx
│   │       ├── ProductsPage.jsx
│   │       ├── OrdersPage.jsx
│   │       ├── UsersPage.jsx
│   │       ├── CategoriesPage.jsx
│   │       ├── BrandsPage.jsx
│   │       ├── StockPage.jsx
│   │       └── ReportsPage.jsx
│   ├── context/            # Context API
│   │   ├── AuthContext.jsx
│   │   ├── CartContext.jsx
│   │   └── ThemeContext.jsx
│   ├── hooks/              # Custom hooks
│   │   ├── useAuth.js
│   │   ├── useCart.js
│   │   ├── useProducts.js
│   │   └── useOrders.js
│   ├── services/           # API calls
│   │   ├── api.js         # Axios instance
│   │   ├── authService.js
│   │   ├── productService.js
│   │   ├── orderService.js
│   │   ├── userService.js
│   │   └── reportService.js
│   ├── utils/              # Utilidades
│   │   ├── formatters.js
│   │   ├── validators.js
│   │   └── constants.js
│   ├── routes/             # Configuración de rutas
│   │   ├── AppRoutes.jsx
│   │   ├── PrivateRoute.jsx
│   │   └── AdminRoute.jsx
│   ├── assets/             # Assets estáticos
│   │   ├── styles/
│   │   └── images/
│   ├── App.jsx             # Componente principal
│   ├── index.jsx           # Entry point
│   └── config.js           # Configuración
```

### 2. BACKEND - ESTRUCTURA DE CARPETAS

```
backend/
├── src/
│   ├── config/             # Configuraciones
│   │   ├── database.js    # Configuración de BD
│   │   ├── jwt.js         # Configuración JWT
│   │   ├── multer.js      # Configuración upload
│   │   └── email.js       # Configuración email
│   ├── models/             # Modelos de BD (Sequelize)
│   │   ├── User.js
│   │   ├── Product.js
│   │   ├── Category.js
│   │   ├── Brand.js
│   │   ├── Order.js
│   │   ├── OrderDetail.js
│   │   ├── Review.js
│   │   ├── Coupon.js
│   │   └── index.js       # Asociaciones
│   ├── controllers/        # Controladores
│   │   ├── authController.js
│   │   ├── productController.js
│   │   ├── categoryController.js
│   │   ├── brandController.js
│   │   ├── orderController.js
│   │   ├── userController.js
│   │   ├── reportController.js
│   │   └── reviewController.js
│   ├── services/           # Lógica de negocio
│   │   ├── authService.js
│   │   ├── productService.js
│   │   ├── orderService.js
│   │   ├── emailService.js
│   │   ├── fileService.js
│   │   └── reportService.js
│   ├── routes/             # Rutas de API
│   │   ├── authRoutes.js
│   │   ├── productRoutes.js
│   │   ├── categoryRoutes.js
│   │   ├── brandRoutes.js
│   │   ├── orderRoutes.js
│   │   ├── userRoutes.js
│   │   ├── reportRoutes.js
│   │   └── index.js
│   ├── middlewares/        # Middlewares
│   │   ├── authMiddleware.js
│   │   ├── adminMiddleware.js
│   │   ├── validationMiddleware.js
│   │   ├── errorHandler.js
│   │   ├── uploadMiddleware.js
│   │   └── rateLimiter.js
│   ├── utils/              # Utilidades
│   │   ├── tokenUtils.js
│   │   ├── emailTemplates.js
│   │   ├── imageProcessor.js
│   │   ├── pdfGenerator.js
│   │   └── validators.js
│   ├── validators/         # Validaciones
│   │   ├── authValidator.js
│   │   ├── productValidator.js
│   │   └── orderValidator.js
│   ├── app.js              # Configuración Express
│   └── server.js           # Entry point
├── tests/                  # Tests
│   ├── unit/
│   └── integration/
├── uploads/                # Archivos subidos
├── logs/                   # Logs
├── .env.example            # Ejemplo de variables
├── package.json
└── Dockerfile
```

---

## MODELO DE DATOS

### Diagrama Entidad-Relación

```
┌─────────────┐         ┌──────────────┐         ┌─────────────┐
│    USER     │         │   PRODUCT    │         │  CATEGORY   │
├─────────────┤         ├──────────────┤         ├─────────────┤
│ id (PK)     │         │ id (PK)      │    ┌────│ id (PK)     │
│ name        │         │ name         │────┘    │ name        │
│ email       │         │ sku          │         │ description │
│ password    │         │ brand_id(FK) │         │ slug        │
│ role        │         │ category_id  │         │ icon        │
│ phone       │         │ price        │         │ parent_id   │
│ dni         │         │ discount     │         └─────────────┘
│ status      │         │ stock        │
└─────┬───────┘         │ description  │         ┌─────────────┐
      │                 │ images       │         │    BRAND    │
      │                 │ specs        │    ┌────├─────────────┤
      │                 │ status       │────┘    │ id (PK)     │
      │                 └──────┬───────┘         │ name        │
      │                        │                 │ logo        │
      │                        │                 │ country     │
      │                 ┌──────▼───────┐         │ website     │
      │                 │    REVIEW    │         └─────────────┘
      │            ┌────├──────────────┤
      │            │    │ id (PK)      │
      │            │    │ product_id   │
      │            │    │ user_id      │
      │            │    │ rating       │
      │            │    │ comment      │
      │            │    │ created_at   │
      │            │    └──────────────┘
      │            │
      │            │
┌─────▼──────┐   │    ┌──────────────┐
│   ORDER    │   │    │ ORDER_DETAIL │
├────────────┤   │    ├──────────────┤
│ id (PK)    │   │    │ id (PK)      │
│ user_id(FK)├───┘    │ order_id(FK) │─┐
│ order_num  │        │ product_id   │ │
│ total      │   ┌────│ quantity     │ │
│ subtotal   │   │    │ price        │ │
│ discount   │   │    │ subtotal     │ │
│ shipping   │   │    └──────────────┘ │
│ status     │   │                      │
│ payment    │   └──────────────────────┘
│ address    │
│ created_at │
└────────────┘

┌──────────────┐
│    COUPON    │
├──────────────┤
│ id (PK)      │
│ code         │
│ type         │
│ value        │
│ expires_at   │
│ max_uses     │
│ used_count   │
└──────────────┘
```

### Descripción de Tablas Principales

#### 1. **users** - Usuarios del sistema
```sql
id: UUID/SERIAL PRIMARY KEY
name: VARCHAR(100) NOT NULL
lastname: VARCHAR(100) NOT NULL
email: VARCHAR(150) UNIQUE NOT NULL
password: VARCHAR(255) NOT NULL (hashed)
role: ENUM('client', 'admin') DEFAULT 'client'
phone: VARCHAR(20)
dni: VARCHAR(20)
status: ENUM('active', 'inactive', 'blocked') DEFAULT 'active'
email_verified: BOOLEAN DEFAULT false
created_at: TIMESTAMP DEFAULT NOW()
updated_at: TIMESTAMP DEFAULT NOW()
last_login: TIMESTAMP
```

#### 2. **categories** - Categorías de productos
```sql
id: SERIAL PRIMARY KEY
name: VARCHAR(100) NOT NULL
slug: VARCHAR(150) UNIQUE NOT NULL
description: TEXT
icon: VARCHAR(255)
parent_id: INTEGER REFERENCES categories(id)
order: INTEGER DEFAULT 0
status: BOOLEAN DEFAULT true
created_at: TIMESTAMP DEFAULT NOW()
```

#### 3. **brands** - Marcas de productos
```sql
id: SERIAL PRIMARY KEY
name: VARCHAR(100) NOT NULL
slug: VARCHAR(150) UNIQUE NOT NULL
logo: VARCHAR(255)
description: TEXT
country: VARCHAR(100)
website: VARCHAR(255)
status: BOOLEAN DEFAULT true
created_at: TIMESTAMP DEFAULT NOW()
```

#### 4. **products** - Productos
```sql
id: SERIAL PRIMARY KEY
sku: VARCHAR(50) UNIQUE NOT NULL
name: VARCHAR(255) NOT NULL
slug: VARCHAR(255) UNIQUE NOT NULL
brand_id: INTEGER REFERENCES brands(id)
category_id: INTEGER REFERENCES categories(id)
model: VARCHAR(100)
description: TEXT
short_description: VARCHAR(500)
price: DECIMAL(10,2) NOT NULL
discount_price: DECIMAL(10,2)
discount_percentage: INTEGER
stock: INTEGER DEFAULT 0
min_stock: INTEGER DEFAULT 5
images: JSONB (array de URLs)
specifications: JSONB (objeto con specs técnicas)
warranty_months: INTEGER
featured: BOOLEAN DEFAULT false
is_new: BOOLEAN DEFAULT true
status: ENUM('active', 'inactive', 'discontinued')
views: INTEGER DEFAULT 0
created_at: TIMESTAMP DEFAULT NOW()
updated_at: TIMESTAMP DEFAULT NOW()
created_by: INTEGER REFERENCES users(id)
```

#### 5. **orders** - Pedidos
```sql
id: SERIAL PRIMARY KEY
order_number: VARCHAR(50) UNIQUE NOT NULL
user_id: INTEGER REFERENCES users(id)
subtotal: DECIMAL(10,2) NOT NULL
discount: DECIMAL(10,2) DEFAULT 0
shipping_cost: DECIMAL(10,2) DEFAULT 0
tax: DECIMAL(10,2) DEFAULT 0
total: DECIMAL(10,2) NOT NULL
status: ENUM('pending', 'confirmed', 'preparing', 'shipped', 'delivered', 'cancelled')
payment_method: ENUM('card', 'transfer', 'cash_on_delivery')
payment_status: ENUM('pending', 'paid', 'refunded')
shipping_address: JSONB (objeto con dirección completa)
shipping_method: ENUM('home_delivery', 'pickup')
tracking_number: VARCHAR(100)
courier: VARCHAR(100)
estimated_delivery: DATE
delivered_at: TIMESTAMP
notes: TEXT
coupon_code: VARCHAR(50)
created_at: TIMESTAMP DEFAULT NOW()
updated_at: TIMESTAMP DEFAULT NOW()
```

#### 6. **order_details** - Detalle de pedidos
```sql
id: SERIAL PRIMARY KEY
order_id: INTEGER REFERENCES orders(id) ON DELETE CASCADE
product_id: INTEGER REFERENCES products(id)
product_name: VARCHAR(255) NOT NULL
product_sku: VARCHAR(50)
quantity: INTEGER NOT NULL
price: DECIMAL(10,2) NOT NULL
discount: DECIMAL(10,2) DEFAULT 0
subtotal: DECIMAL(10,2) NOT NULL
created_at: TIMESTAMP DEFAULT NOW()
```

#### 7. **reviews** - Reseñas de productos
```sql
id: SERIAL PRIMARY KEY
product_id: INTEGER REFERENCES products(id) ON DELETE CASCADE
user_id: INTEGER REFERENCES users(id)
rating: INTEGER CHECK (rating >= 1 AND rating <= 5)
title: VARCHAR(200)
comment: TEXT
verified_purchase: BOOLEAN DEFAULT false
status: ENUM('pending', 'approved', 'rejected') DEFAULT 'pending'
created_at: TIMESTAMP DEFAULT NOW()
```

#### 8. **coupons** - Cupones de descuento
```sql
id: SERIAL PRIMARY KEY
code: VARCHAR(50) UNIQUE NOT NULL
type: ENUM('percentage', 'fixed') NOT NULL
value: DECIMAL(10,2) NOT NULL
min_purchase: DECIMAL(10,2)
max_discount: DECIMAL(10,2)
valid_from: TIMESTAMP
valid_until: TIMESTAMP
max_uses: INTEGER
used_count: INTEGER DEFAULT 0
status: BOOLEAN DEFAULT true
created_at: TIMESTAMP DEFAULT NOW()
```

#### 9. **stock_movements** - Movimientos de inventario
```sql
id: SERIAL PRIMARY KEY
product_id: INTEGER REFERENCES products(id)
type: ENUM('purchase', 'sale', 'return', 'adjustment', 'damage')
quantity: INTEGER NOT NULL
previous_stock: INTEGER NOT NULL
new_stock: INTEGER NOT NULL
reason: VARCHAR(255)
notes: TEXT
order_id: INTEGER REFERENCES orders(id)
user_id: INTEGER REFERENCES users(id)
created_at: TIMESTAMP DEFAULT NOW()
```

#### 10. **audit_logs** - Logs de auditoría
```sql
id: SERIAL PRIMARY KEY
user_id: INTEGER REFERENCES users(id)
action: VARCHAR(100) NOT NULL
entity_type: VARCHAR(50) NOT NULL
entity_id: INTEGER
old_values: JSONB
new_values: JSONB
ip_address: VARCHAR(45)
user_agent: TEXT
created_at: TIMESTAMP DEFAULT NOW()
```

---

## PATRONES DE DISEÑO

### 1. MVC (Model-View-Controller) Adaptado
- **Model:** Sequelize models (capa de datos)
- **Controller:** Controllers (orquestación de requests)
- **View:** React components (presentación)

### 2. Repository Pattern
- Separación de lógica de acceso a datos en servicios
- Facilita testing y cambio de ORM

### 3. Middleware Pattern
- Procesamiento de requests en cadena
- Separación de responsabilidades (auth, validation, logging)

### 4. Singleton Pattern
- Conexión a base de datos
- Configuración global

### 5. Factory Pattern
- Creación de objetos complejos (emails, reportes, PDFs)

---

## SEGURIDAD

### Autenticación JWT
```javascript
// Flujo de autenticación
1. Usuario envía credenciales (POST /api/auth/login)
2. Backend valida credenciales
3. Backend genera JWT con payload: { id, email, role }
4. Cliente almacena token en localStorage/sessionStorage
5. Cliente incluye token en header: Authorization: Bearer <token>
6. Backend valida token en cada request protegido
```

### Medidas de Seguridad Implementadas
- ✅ Contraseñas hasheadas con bcrypt (salt rounds: 10)
- ✅ JWT con expiración de 24 horas
- ✅ Validación de entrada con express-validator
- ✅ Sanitización de datos
- ✅ Headers de seguridad con Helmet
- ✅ CORS configurado
- ✅ Rate limiting para prevenir ataques de fuerza bruta
- ✅ SQL injection protection (ORM con prepared statements)
- ✅ XSS protection
- ✅ HTTPS obligatorio en producción

---

## ESCALABILIDAD

### Estrategias de Escalabilidad

#### Escalado Horizontal (Recomendado)
```
Load Balancer (Nginx)
    │
    ├──► Backend Instance 1
    ├──► Backend Instance 2
    └──► Backend Instance 3
         │
         ▼
    PostgreSQL (single/cluster)
```

#### Optimizaciones
- **Caché:** Redis para sesiones y consultas frecuentes
- **CDN:** Para archivos estáticos e imágenes
- **Índices:** En campos de búsqueda frecuente
- **Paginación:** Limitar resultados por página
- **Lazy Loading:** Cargar imágenes bajo demanda
- **Compression:** Gzip en respuestas HTTP

---

## DESPLIEGUE

### Entornos

#### Desarrollo (Local)
```bash
# Frontend
npm run dev (puerto 3000)

# Backend
npm run dev (puerto 5000)

# Base de datos
PostgreSQL local (puerto 5432)
```

#### Producción (Recomendado)

**Opción 1: VPS (DigitalOcean, Linode, AWS EC2)**
```
- Nginx como reverse proxy
- Node.js con PM2 para backend
- React build servido por Nginx
- PostgreSQL en el mismo servidor o RDS
- SSL con Let's Encrypt
```

**Opción 2: Plataformas PaaS**
- **Backend:** Heroku, Railway, Render
- **Frontend:** Vercel, Netlify
- **Base de datos:** Heroku Postgres, Supabase, AWS RDS

**Opción 3: Contenedores (Docker)**
```yaml
# docker-compose.yml
services:
  frontend:
    build: ./frontend
    ports: ["80:80"]

  backend:
    build: ./backend
    ports: ["5000:5000"]
    depends_on:
      - db

  db:
    image: postgres:14
    volumes:
      - pgdata:/var/lib/postgresql/data
```

### Variables de Entorno

#### Backend (.env)
```bash
NODE_ENV=production
PORT=5000
DATABASE_URL=postgresql://user:pass@host:5432/dbname
JWT_SECRET=your-super-secret-key-here
JWT_EXPIRES_IN=24h
SMTP_HOST=smtp.gmail.com
SMTP_PORT=587
SMTP_USER=your-email@gmail.com
SMTP_PASS=your-password
AWS_S3_BUCKET=your-bucket (opcional)
AWS_ACCESS_KEY_ID=xxx (opcional)
AWS_SECRET_ACCESS_KEY=xxx (opcional)
FRONTEND_URL=https://your-frontend.com
```

#### Frontend (.env)
```bash
REACT_APP_API_URL=https://api.your-backend.com
REACT_APP_ENVIRONMENT=production
```

---

## ESTRUCTURA DE API REST

### Base URL
```
https://api.electrodomesticos.com/api/v1
```

### Endpoints Principales

#### Autenticación
```
POST   /auth/register          - Registro de usuario
POST   /auth/login             - Inicio de sesión
POST   /auth/logout            - Cerrar sesión
POST   /auth/forgot-password   - Recuperar contraseña
POST   /auth/reset-password    - Resetear contraseña
GET    /auth/me                - Obtener usuario actual (requiere auth)
```

#### Productos
```
GET    /products               - Listar productos (público)
GET    /products/:id           - Obtener producto (público)
GET    /products/slug/:slug    - Obtener por slug (público)
POST   /products               - Crear producto (admin)
PUT    /products/:id           - Actualizar producto (admin)
DELETE /products/:id           - Eliminar producto (admin)
GET    /products/:id/reviews   - Obtener reseñas
POST   /products/:id/reviews   - Crear reseña (auth)
```

#### Categorías
```
GET    /categories             - Listar categorías
POST   /categories             - Crear categoría (admin)
PUT    /categories/:id         - Actualizar categoría (admin)
DELETE /categories/:id         - Eliminar categoría (admin)
```

#### Marcas
```
GET    /brands                 - Listar marcas
POST   /brands                 - Crear marca (admin)
PUT    /brands/:id             - Actualizar marca (admin)
DELETE /brands/:id             - Eliminar marca (admin)
```

#### Pedidos
```
GET    /orders                 - Listar pedidos del usuario (auth)
GET    /orders/:id             - Obtener pedido (auth)
POST   /orders                 - Crear pedido (auth)
PUT    /orders/:id/status      - Actualizar estado (admin)
DELETE /orders/:id             - Cancelar pedido (auth/admin)
GET    /orders/:id/invoice     - Descargar comprobante (auth)
GET    /orders/track/:number   - Rastrear pedido (público)
```

#### Usuarios (Admin)
```
GET    /users                  - Listar usuarios (admin)
GET    /users/:id              - Obtener usuario (admin)
PUT    /users/:id              - Actualizar usuario (admin)
DELETE /users/:id              - Eliminar usuario (admin)
PUT    /users/:id/block        - Bloquear usuario (admin)
PUT    /users/:id/unblock      - Desbloquear usuario (admin)
```

#### Reportes (Admin)
```
GET    /reports/sales          - Reporte de ventas (admin)
GET    /reports/products       - Reporte de productos (admin)
GET    /reports/stock          - Reporte de stock (admin)
GET    /reports/customers      - Reporte de clientes (admin)
```

---

## CONCLUSIÓN

Esta arquitectura proporciona:

✅ **Escalabilidad:** Diseñada para crecer
✅ **Mantenibilidad:** Código organizado y modular
✅ **Seguridad:** Múltiples capas de protección
✅ **Rendimiento:** Optimizaciones implementadas
✅ **Flexibilidad:** Fácil de extender y modificar
✅ **Profesionalismo:** Siguiendo best practices de la industria

El sistema está listo para ser desplegado en producción y soportar las necesidades de un e-commerce de electrodomésticos a escala empresarial.
