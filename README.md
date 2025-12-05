# 🛒 Sistema de Ventas de Electrodomésticos - E-Commerce Profesional

[![Node.js](https://img.shields.io/badge/Node.js-18.x-green.svg)](https://nodejs.org/)
[![React](https://img.shields.io/badge/React-18.x-blue.svg)](https://reactjs.org/)
[![PostgreSQL](https://img.shields.io/badge/PostgreSQL-14.x-blue.svg)](https://www.postgresql.org/)
[![License](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

Sistema web completo de comercio electrónico especializado en electrodomésticos, similar a tiendas como Curacao, Hiraoka, Electra y Tottus. Incluye gestión completa de productos, pedidos, inventario, reportes y dashboard administrativo.

---

## 📋 Tabla de Contenidos

- [Características](#-características)
- [Tecnologías](#-tecnologías)
- [Requisitos Previos](#-requisitos-previos)
- [Instalación](#-instalación)
- [Configuración](#-configuración)
- [Uso](#-uso)
- [Documentación](#-documentación)
- [API Endpoints](#-api-endpoints)
- [Estructura del Proyecto](#-estructura-del-proyecto)
- [Contribuir](#-contribuir)
- [Licencia](#-licencia)

---

## ✨ Características

### 👥 Módulo Cliente
- ✅ Registro e inicio de sesión con JWT
- ✅ Exploración de catálogo con filtros avanzados
- ✅ Búsqueda inteligente de productos
- ✅ Carrito de compras persistente
- ✅ Proceso de checkout completo
- ✅ Historial de pedidos con rastreo
- ✅ Descarga de comprobantes (boletas/facturas)
- ✅ Gestión de perfil y direcciones
- ✅ Sistema de reseñas y calificaciones
- ✅ Lista de favoritos

### 👨‍💼 Módulo Administrador
- ✅ Dashboard con métricas en tiempo real
- ✅ Gestión completa de productos (CRUD)
- ✅ Control de inventario y stock
- ✅ Administración de pedidos y estados
- ✅ Gestión de categorías y marcas
- ✅ Sistema de reportes avanzados:
  - Ventas por fecha/categoría/marca
  - Productos más vendidos
  - Stock crítico
  - Clientes frecuentes
- ✅ Gestión de usuarios
- ✅ Exportación de datos (PDF, Excel, CSV)

### 🔧 Funcionalidades Técnicas
- ✅ Autenticación segura con JWT
- ✅ Encriptación de contraseñas con bcrypt
- ✅ Rate limiting para prevenir ataques
- ✅ Validación de datos en cliente y servidor
- ✅ Manejo de errores centralizado
- ✅ Logs de auditoría
- ✅ Responsive design (móvil, tablet, desktop)
- ✅ Notificaciones por correo electrónico
- ✅ Búsqueda full-text
- ✅ Paginación optimizada

---

## 🚀 Tecnologías

### Backend
- **Node.js 18.x** - Runtime de JavaScript
- **Express 4.x** - Framework web
- **PostgreSQL 14.x** - Base de datos relacional
- **Sequelize 6.x** - ORM
- **JWT** - Autenticación
- **Bcrypt** - Encriptación de contraseñas
- **Nodemailer** - Envío de correos
- **Multer** - Upload de archivos
- **Sharp** - Procesamiento de imágenes

### Frontend
- **React 18.x** - Biblioteca UI
- **Vite** - Build tool
- **React Router 6.x** - Navegación
- **Axios** - Cliente HTTP
- **Tailwind CSS** - Framework CSS
- **React Hook Form** - Gestión de formularios
- **React Toastify** - Notificaciones
- **Recharts** - Gráficos

### DevOps
- **Docker** - Containerización
- **Git** - Control de versiones

---

## 📦 Requisitos Previos

Antes de comenzar, asegúrate de tener instalado:

- **Node.js** >= 18.0.0
- **npm** >= 9.0.0
- **PostgreSQL** >= 14.0
- **Git**

---

## 🔧 Instalación

### 1. Clonar el repositorio

```bash
git clone https://github.com/tu-usuario/electrodomesticos.git
cd electrodomesticos
```

### 2. Instalar dependencias del backend

```bash
cd backend
npm install
```

### 3. Instalar dependencias del frontend

```bash
cd ../frontend
npm install
```

### 4. Configurar base de datos

```bash
# Crear base de datos PostgreSQL
psql -U postgres
CREATE DATABASE electrodomesticos_db;
\q

# Ejecutar script SQL de creación de tablas
psql -U postgres -d electrodomesticos_db -f ../database/scripts/schema.sql
```

---

## ⚙️ Configuración

### Backend

Crear archivo `.env` en la carpeta `backend/`:

```bash
cd backend
cp .env.example .env
```

Editar `.env` con tus configuraciones:

```env
NODE_ENV=development
PORT=5000

# Database
DB_HOST=localhost
DB_PORT=5432
DB_NAME=electrodomesticos_db
DB_USER=postgres
DB_PASSWORD=tu_password

# JWT
JWT_SECRET=tu_clave_secreta_muy_segura
JWT_EXPIRES_IN=24h

# Email (Gmail example)
SMTP_HOST=smtp.gmail.com
SMTP_PORT=587
SMTP_USER=tu_email@gmail.com
SMTP_PASS=tu_password_de_app
EMAIL_FROM=noreply@electrodomesticos.com

# Frontend URL
FRONTEND_URL=http://localhost:3000
```

### Frontend

Crear archivo `.env` en la carpeta `frontend/`:

```bash
cd frontend
echo "VITE_API_URL=http://localhost:5000/api/v1" > .env
```

---

## 🎮 Uso

### Modo Desarrollo

#### Terminal 1 - Backend
```bash
cd backend
npm run dev
```
El servidor estará disponible en: `http://localhost:5000`

#### Terminal 2 - Frontend
```bash
cd frontend
npm run dev
```
La aplicación estará disponible en: `http://localhost:3000`

### Credenciales por Defecto

**Administrador:**
- Email: `admin@electrodomesticos.com`
- Password: `Admin123!`

> ⚠️ **IMPORTANTE:** Cambia estas credenciales en producción

---

## 📚 Documentación

El proyecto incluye documentación completa en la carpeta `docs/`:

### Documentación de Negocio
- **[Casos de Uso](docs/casos-uso/CASOS_DE_USO.md)** - 23 casos de uso detallados
- **[Requerimientos](docs/REQUERIMIENTOS.md)** - RF y RNF completos
- **[Pantallas](docs/pantallas/PANTALLAS.md)** - Descripción de 26 pantallas

### Documentación Técnica
- **[Arquitectura](docs/arquitectura/ARQUITECTURA.md)** - Arquitectura del sistema
- **[Base de Datos](database/scripts/schema.sql)** - Modelo de datos completo

---

## 🔌 API Endpoints

### Autenticación
```
POST   /api/v1/auth/register      - Registrar usuario
POST   /api/v1/auth/login         - Iniciar sesión
GET    /api/v1/auth/me            - Obtener usuario actual
PUT    /api/v1/auth/profile       - Actualizar perfil
PUT    /api/v1/auth/change-password - Cambiar contraseña
```

### Productos
```
GET    /api/v1/products           - Listar productos
GET    /api/v1/products/:id       - Obtener producto
POST   /api/v1/products           - Crear producto (admin)
PUT    /api/v1/products/:id       - Actualizar producto (admin)
DELETE /api/v1/products/:id       - Eliminar producto (admin)
```

### Categorías
```
GET    /api/v1/categories         - Listar categorías
POST   /api/v1/categories         - Crear categoría (admin)
PUT    /api/v1/categories/:id     - Actualizar categoría (admin)
DELETE /api/v1/categories/:id     - Eliminar categoría (admin)
```

### Marcas
```
GET    /api/v1/brands             - Listar marcas
POST   /api/v1/brands             - Crear marca (admin)
PUT    /api/v1/brands/:id         - Actualizar marca (admin)
DELETE /api/v1/brands/:id         - Eliminar marca (admin)
```

### Pedidos
```
GET    /api/v1/orders             - Listar pedidos del usuario
GET    /api/v1/orders/:id         - Obtener pedido
POST   /api/v1/orders             - Crear pedido
PUT    /api/v1/orders/:id/status  - Actualizar estado (admin)
GET    /api/v1/orders/track/:num  - Rastrear pedido
```

### Usuarios (Admin)
```
GET    /api/v1/users              - Listar usuarios
GET    /api/v1/users/:id          - Obtener usuario
PUT    /api/v1/users/:id          - Actualizar usuario
DELETE /api/v1/users/:id          - Eliminar usuario
```

### Reportes (Admin)
```
GET    /api/v1/reports/sales      - Reporte de ventas
GET    /api/v1/reports/products   - Reporte de productos
GET    /api/v1/reports/stock      - Reporte de stock
```

Documentación completa de la API: `/api/v1/docs` (Swagger - próximamente)

---

## 📁 Estructura del Proyecto

```
electrodomesticos/
├── backend/
│   ├── src/
│   │   ├── config/           # Configuraciones
│   │   ├── controllers/      # Controladores
│   │   ├── middlewares/      # Middlewares
│   │   ├── models/           # Modelos Sequelize
│   │   ├── routes/           # Rutas de API
│   │   ├── services/         # Lógica de negocio
│   │   ├── utils/            # Utilidades
│   │   ├── app.js            # Configuración Express
│   │   └── server.js         # Entry point
│   ├── tests/                # Tests
│   ├── uploads/              # Archivos subidos
│   ├── .env                  # Variables de entorno
│   └── package.json
├── frontend/
│   ├── public/               # Assets públicos
│   ├── src/
│   │   ├── components/       # Componentes React
│   │   │   ├── admin/        # Componentes admin
│   │   │   ├── client/       # Componentes cliente
│   │   │   ├── common/       # Componentes comunes
│   │   │   └── layout/       # Layout components
│   │   ├── context/          # Context API
│   │   ├── hooks/            # Custom hooks
│   │   ├── pages/            # Páginas
│   │   │   ├── admin/        # Páginas admin
│   │   │   └── client/       # Páginas cliente
│   │   ├── routes/           # Configuración de rutas
│   │   ├── services/         # Servicios API
│   │   ├── utils/            # Utilidades
│   │   ├── App.jsx           # Componente principal
│   │   └── main.jsx          # Entry point
│   ├── .env                  # Variables de entorno
│   └── package.json
├── database/
│   ├── migrations/           # Migraciones
│   ├── seeds/                # Seeds
│   └── scripts/              # Scripts SQL
│       └── schema.sql        # Schema completo
├── docs/
│   ├── casos-uso/            # Documentación de casos de uso
│   ├── arquitectura/         # Documentación técnica
│   ├── pantallas/            # Descripciones de pantallas
│   └── REQUERIMIENTOS.md     # RF y RNF
├── .gitignore
└── README.md
```

---

## 🧪 Testing

### Backend

```bash
cd backend
npm test                 # Ejecutar tests
npm run test:watch       # Modo watch
npm run test:coverage    # Coverage
```

### Frontend

```bash
cd frontend
npm test
```

---

## 📊 Base de Datos

### Modelo Entidad-Relación

El sistema utiliza PostgreSQL con las siguientes tablas principales:

- **users** - Usuarios (clientes y administradores)
- **categories** - Categorías de productos
- **brands** - Marcas de productos
- **products** - Catálogo de productos
- **orders** - Pedidos de compra
- **order_details** - Detalle de productos en pedidos
- **reviews** - Reseñas y calificaciones
- **addresses** - Direcciones de envío
- **coupons** - Cupones de descuento
- **stock_movements** - Historial de inventario
- **audit_logs** - Logs de auditoría

**Script completo:** [database/scripts/schema.sql](database/scripts/schema.sql)

---

## 🐳 Docker

### Ejecutar con Docker Compose

```bash
# Construir y ejecutar
docker-compose up -d

# Ver logs
docker-compose logs -f

# Detener
docker-compose down
```

---

## 🔐 Seguridad

El sistema implementa las siguientes medidas de seguridad:

- ✅ Autenticación JWT con tokens que expiran
- ✅ Contraseñas encriptadas con bcrypt
- ✅ Rate limiting para prevenir ataques de fuerza bruta
- ✅ Validación y sanitización de datos de entrada
- ✅ Protección contra SQL Injection (ORM)
- ✅ Protección contra XSS
- ✅ Headers de seguridad con Helmet
- ✅ CORS configurado
- ✅ HTTPS en producción

---

## 📈 Próximas Funcionalidades

- [ ] Integración con pasarelas de pago (Stripe, PayPal, Mercado Pago)
- [ ] Sistema de cupones y promociones avanzado
- [ ] Comparador de productos
- [ ] Chat en vivo con clientes
- [ ] Sistema de puntos y recompensas
- [ ] Recomendaciones personalizadas con ML
- [ ] App móvil (React Native)
- [ ] Marketplace multi-vendor

---

## 🤝 Contribuir

Las contribuciones son bienvenidas. Por favor:

1. Fork el proyecto
2. Crea una rama para tu feature (`git checkout -b feature/AmazingFeature`)
3. Commit tus cambios (`git commit -m 'Add: amazing feature'`)
4. Push a la rama (`git push origin feature/AmazingFeature`)
5. Abre un Pull Request

---

## 📝 Convenciones de Código

### Commits
Seguimos [Conventional Commits](https://www.conventionalcommits.org/):

```
feat: nueva funcionalidad
fix: corrección de bug
docs: cambios en documentación
style: formateo, punto y coma faltante, etc
refactor: refactorización de código
test: agregar tests
chore: actualizar tareas de build, configs, etc
```

### Code Style
- Backend: ESLint + Prettier
- Frontend: ESLint + Prettier
- Indentación: 2 espacios

---

## 📄 Licencia

Este proyecto está bajo la Licencia MIT. Ver el archivo [LICENSE](LICENSE) para más detalles.

---

## 👨‍💻 Autor

**Tu Nombre**
- GitHub: [@tu-usuario](https://github.com/tu-usuario)
- LinkedIn: [Tu Perfil](https://linkedin.com/in/tu-perfil)
- Email: tu@email.com

---

## 🙏 Agradecimientos

- A todos los contribuidores que ayudaron con este proyecto
- Inspirado en plataformas líderes de e-commerce
- Comunidad de Node.js y React

---

## 📞 Soporte

Si tienes alguna pregunta o problema:

1. Revisa la [documentación](docs/)
2. Busca en [Issues](https://github.com/tu-usuario/electrodomesticos/issues)
3. Crea un nuevo issue si es necesario

---

## 📸 Screenshots

### Cliente
![Home Page](docs/screenshots/home.png)
![Catálogo](docs/screenshots/catalog.png)
![Producto](docs/screenshots/product.png)

### Administrador
![Dashboard](docs/screenshots/admin-dashboard.png)
![Productos](docs/screenshots/admin-products.png)
![Pedidos](docs/screenshots/admin-orders.png)

---

<div align="center">

**⭐ Si este proyecto te fue útil, considera darle una estrella ⭐**

Hecho con ❤️ para la comunidad

</div>
