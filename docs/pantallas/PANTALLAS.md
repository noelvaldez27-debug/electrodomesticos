# DESCRIPCIONES DE PANTALLAS - SISTEMA DE VENTAS DE ELECTRODOMÉSTICOS

## ÍNDICE
1. [Pantallas del Cliente](#pantallas-del-cliente)
2. [Pantallas del Administrador](#pantallas-del-administrador)

---

## PANTALLAS DEL CLIENTE

### 1. Página de Inicio (Home)
**Ruta:** `/`

**Descripción:** Landing page principal de la tienda

**Elementos:**
- **Hero Section:** Banner grande con título, descripción y botón CTA "Ver Catálogo"
- **Categorías Destacadas:** Grid de 4-8 categorías principales con íconos
- **Productos Destacados:** Carrusel de productos más vendidos o nuevos
- **Beneficios:** Sección con envío gratis, garantía y pago seguro
- **Newsletter:** Formulario de suscripción

---

### 2. Login - Inicio de Sesión
**Ruta:** `/login`

**Elementos:**
- Formulario centrado con:
  - Campo: Correo electrónico (email)
  - Campo: Contraseña (password)
  - Checkbox: "Recordarme"
  - Botón: "Iniciar Sesión"
  - Link: "¿Olvidaste tu contraseña?"
  - Link: "¿No tienes cuenta? Regístrate"

---

### 3. Registro
**Ruta:** `/register`

**Elementos:**
- Formulario con campos:
  - Nombre y Apellido (2 columnas)
  - Correo electrónico
  - DNI y Teléfono (2 columnas)
  - Contraseña y Confirmar contraseña (2 columnas)
  - Checkbox: Aceptar términos y condiciones
  - Botón: "Registrarse"
  - Link: "¿Ya tienes cuenta? Inicia sesión"

---

### 4. Catálogo de Productos
**Ruta:** `/catalogo`

**Elementos:**
- **Header:**
  - Breadcrumb: Inicio > Catálogo
  - Título de la página
  - Número de productos encontrados

- **Sidebar (izquierda):**
  - Buscador
  - Filtros:
    * Categorías (checkboxes)
    * Marcas (checkboxes)
    * Rango de precio (slider)
    * Disponibilidad (en stock / todos)
    * Rating (estrellas)
  - Botón: "Limpiar filtros"

- **Área principal:**
  - Barra de herramientas:
    * Ordenar por: dropdown (precio, más vendidos, etc.)
    * Vista: íconos de cuadrícula/lista
  - Grid de productos (3-4 columnas):
    * Imagen del producto
    * Nombre del producto
    * Marca
    * Precio (tachado si hay descuento)
    * Precio de oferta
    * Badge de descuento (%)
    * Rating (estrellas)
    * Botón: "Agregar al carrito"
  - Paginación

---

### 5. Ficha Técnica del Producto
**Ruta:** `/productos/:id`

**Elementos:**
- **Sección superior (2 columnas):**

  **Columna izquierda:**
  - Galería de imágenes:
    * Imagen principal (grande)
    * Miniaturas (4-6 imágenes)
    * Zoom al hover

  **Columna derecha:**
  - Breadcrumb: Inicio > Categoría > Producto
  - Nombre del producto
  - SKU y Modelo
  - Rating promedio (estrellas) + número de reseñas
  - Precio regular (tachado si hay descuento)
  - Precio de oferta (grande, destacado)
  - Badge de descuento (%)
  - Stock disponible (número o "Agotado")
  - Selector de cantidad
  - Botón: "Agregar al carrito" (principal)
  - Botón: "Comprar ahora" (secundario)
  - Íconos de compartir (redes sociales)
  - Ícono de favoritos (corazón)

- **Tabs de información:**
  - **Descripción:** Texto descriptivo del producto
  - **Especificaciones Técnicas:**
    * Tabla con características (dimensiones, peso, capacidad, etc.)
  - **Garantía y Soporte:**
    * Tiempo de garantía
    * Información de servicio técnico
  - **Reseñas:**
    * Lista de comentarios de clientes
    * Calificación por estrellas
    * Botón: "Escribir reseña"

- **Sección inferior:**
  - Productos similares / También te puede interesar (carrusel)

---

### 6. Carrito de Compras
**Ruta:** `/carrito`

**Elementos:**
- **Tabla de productos:**
  - Columnas:
    * Imagen
    * Nombre del producto
    * Precio unitario
    * Cantidad (selector con +/-)
    * Subtotal
    * Eliminar (ícono X)

- **Sidebar derecho (Resumen):**
  - Subtotal
  - Descuentos (si aplican)
  - Envío (calculado o "Gratis")
  - Campo para cupón de descuento
  - Total (grande, destacado)
  - Botón: "Proceder al pago" (principal)
  - Botón: "Continuar comprando" (secundario)

---

### 7. Checkout - Proceso de Compra
**Ruta:** `/checkout`

**Estructura de pasos (wizard):**

**Paso 1 - Datos de Envío:**
- Formulario:
  * Dirección completa
  * Distrito / Ciudad
  * Referencia
  * Teléfono de contacto
- Opción: Seleccionar de direcciones guardadas
- Botón: "Continuar"

**Paso 2 - Método de Envío:**
- Opciones (radio buttons):
  * Envío a domicilio (+ costo)
  * Recojo en tienda (gratis)
- Fecha estimada de entrega
- Botón: "Continuar"

**Paso 3 - Método de Pago:**
- Opciones (radio buttons):
  * Tarjeta de crédito/débito
  * Transferencia bancaria
  * Pago contra entrega
- Si es tarjeta: campos (número, CVV, fecha exp., titular)
- Botón: "Confirmar compra"

**Sidebar derecho:**
- Resumen del pedido
- Productos (lista compacta)
- Subtotal, envío, total

---

### 8. Confirmación de Pedido
**Ruta:** `/pedido-confirmado/:id`

**Elementos:**
- Ícono de éxito (checkmark)
- Mensaje: "¡Tu pedido ha sido confirmado!"
- Número de pedido (grande)
- Resumen del pedido:
  * Productos
  * Dirección de envío
  * Método de pago
  * Total pagado
- Fecha estimada de entrega
- Botones:
  * "Descargar comprobante" (PDF)
  * "Rastrear pedido"
  * "Ver mis pedidos"

---

### 9. Historial de Compras
**Ruta:** `/perfil/pedidos`

**Elementos:**
- Título: "Mis Pedidos"
- Filtros:
  * Por estado (todos, pendiente, entregado, etc.)
  * Por fecha

- **Lista de pedidos (cards):**
  Cada card muestra:
  - Número de pedido
  - Fecha
  - Total
  - Estado (badge con color)
  - Miniatura del primer producto
  - Botón: "Ver detalles"
  - Botón: "Rastrear" (si aplica)

---

### 10. Detalle de Pedido
**Ruta:** `/perfil/pedidos/:id`

**Elementos:**
- Número de pedido (título)
- Timeline de estados (visual):
  * Pedido confirmado ✓
  * En preparación ✓
  * En camino ← (actual)
  * Entregado

- **Información del pedido:**
  - Fecha de compra
  - Estado actual
  - Fecha estimada de entrega
  - Dirección de envío
  - Método de pago

- **Lista de productos:**
  Tabla con: imagen, nombre, cantidad, precio, subtotal

- **Resumen:**
  - Subtotal
  - Envío
  - Descuentos
  - Total

- **Botones:**
  - "Descargar comprobante"
  - "Rastrear pedido"
  - "Cancelar pedido" (si aplica)

---

### 11. Rastrear Pedido
**Ruta:** `/rastrear/:numero` o `/rastrear` (con formulario)

**Elementos:**
- Buscador de número de pedido (si es vista pública)
- Número de pedido
- Timeline visual con estados y fechas
- Información del courier (si aplica)
- Número de guía de rastreo
- Mapa de ubicación (opcional)
- Botón: "Actualizar estado"

---

### 12. Mi Perfil
**Ruta:** `/perfil`

**Estructura con tabs:**

**Tab: Información Personal**
- Formulario editable:
  * Nombre, Apellido
  * Email (no editable)
  * DNI
  * Teléfono
- Botón: "Guardar cambios"
- Link: "Cambiar contraseña"

**Tab: Mis Direcciones**
- Lista de direcciones guardadas
- Cada dirección muestra:
  * Etiqueta (Casa, Oficina)
  * Dirección completa
  * Badge "Predeterminada"
  * Botones: Editar / Eliminar
- Botón: "Agregar nueva dirección"

**Tab: Cambiar Contraseña**
- Formulario:
  * Contraseña actual
  * Nueva contraseña
  * Confirmar nueva contraseña
- Botón: "Actualizar contraseña"

---

## PANTALLAS DEL ADMINISTRADOR

### 1. Login Administrador
**Ruta:** `/admin` o `/admin/login`

**Elementos:**
- Logo y título "Panel de Administración"
- Formulario:
  * Email
  * Contraseña
  * Checkbox: "Recordarme"
- Botón: "Iniciar Sesión"
- Nota: "Acceso solo para administradores"

---

### 2. Dashboard Principal
**Ruta:** `/admin/dashboard`

**Elementos:**

**Header:**
- Breadcrumb
- Saludo: "Hola, [Nombre Admin]"
- Selector de rango de fechas

**Tarjetas de métricas (4 cards):**
1. Ventas del día: S/ XXXX (+ % vs ayer)
2. Pedidos del día: XXX (+ % vs ayer)
3. Productos vendidos: XXX
4. Nuevos clientes: XX

**Gráficos:**
- Gráfico de líneas: Ventas de los últimos 30 días
- Gráfico de barras: Ventas por categoría
- Gráfico de torta: Métodos de pago más usados

**Tablas:**
- Pedidos pendientes (últimos 5)
- Productos con stock bajo
- Últimos clientes registrados

**Accesos rápidos:**
- Botones grandes a secciones principales

---

### 3. Gestión de Productos
**Ruta:** `/admin/productos`

**Elementos:**

**Header:**
- Título: "Gestión de Productos"
- Botón: "+ Agregar Producto"
- Buscador
- Filtros: Categoría, Marca, Estado

**Tabla de productos:**
Columnas:
- Imagen (thumbnail)
- SKU
- Nombre
- Categoría
- Marca
- Precio
- Stock
- Estado (badge)
- Acciones: Ver / Editar / Eliminar

**Paginación**

---

### 4. Formulario de Producto (Crear/Editar)
**Ruta:** `/admin/productos/nuevo` o `/admin/productos/editar/:id`

**Elementos:**

**Estructura en secciones:**

**Sección 1: Información Básica**
- SKU (auto-generado o manual)
- Nombre del producto
- Marca (selector)
- Categoría (selector)
- Modelo
- Descripción corta
- Descripción detallada (editor de texto)

**Sección 2: Precio y Stock**
- Precio regular
- Precio con descuento
- Stock inicial
- Stock mínimo (para alertas)

**Sección 3: Especificaciones Técnicas**
- Campos dinámicos según categoría:
  * Dimensiones (alto, ancho, profundidad)
  * Peso
  * Características específicas (pulgadas, litros, etc.)
  * Color
  * Material

**Sección 4: Garantía**
- Tiempo de garantía (meses)
- Tipo de garantía

**Sección 5: Imágenes**
- Imagen principal (obligatoria)
- Galería de imágenes (hasta 8)
- Drag & drop para ordenar

**Sección 6: Estado**
- Activo / Inactivo
- Destacado
- Nuevo

**Botones:**
- "Guardar producto"
- "Guardar y continuar editando"
- "Vista previa"
- "Cancelar"

---

### 5. Gestión de Pedidos
**Ruta:** `/admin/pedidos`

**Elementos:**

**Filtros:**
- Estado: Todos / Pendiente / En proceso / etc.
- Rango de fechas
- Monto mínimo/máximo
- Método de pago
- Botón: "Exportar a Excel"

**Tabla de pedidos:**
Columnas:
- Número de pedido
- Fecha
- Cliente
- Total
- Estado (badge con color)
- Método de pago
- Acciones: Ver detalles / Actualizar estado

**Paginación**

---

### 6. Detalle de Pedido (Admin)
**Ruta:** `/admin/pedidos/:id`

**Elementos:**

**Información del cliente:**
- Nombre completo
- Email
- Teléfono

**Información del pedido:**
- Número de pedido
- Fecha y hora
- Estado actual
- Timeline de cambios de estado

**Productos:**
Tabla con: imagen, nombre, cantidad, precio, subtotal

**Dirección de envío:**
- Dirección completa
- Referencia

**Resumen:**
- Subtotal, envío, descuentos, total
- Método de pago

**Acciones:**
- Botón: "Actualizar estado" (modal)
- Botón: "Imprimir pedido"
- Botón: "Enviar notificación al cliente"
- Botón: "Cancelar pedido"

---

### 7. Modal de Actualizar Estado
**Elementos:**
- Selector de nuevo estado (dropdown)
- Si es "En camino":
  * Campo: Courier
  * Campo: Número de guía
  * Campo: Fecha estimada de entrega
- Si es "Cancelado":
  * Campo: Motivo de cancelación
  * Checkbox: Procesar reembolso
- Notas adicionales (opcional)
- Botones: "Confirmar" / "Cancelar"

---

### 8. Gestión de Categorías
**Ruta:** `/admin/categorias`

**Elementos:**
- Botón: "+ Agregar Categoría"
- Tabla jerárquica (mostrando subcategorías indentadas):
  * Nombre
  * Slug
  * Número de productos
  * Orden
  * Estado
  * Acciones: Editar / Eliminar
- Función de drag & drop para reordenar

---

### 9. Gestión de Marcas
**Ruta:** `/admin/marcas`

**Elementos:**
- Botón: "+ Agregar Marca"
- Grid/Tabla de marcas:
  * Logo
  * Nombre
  * País
  * Número de productos
  * Estado
  * Acciones: Editar / Eliminar

---

### 10. Gestión de Stock
**Ruta:** `/admin/stock`

**Elementos:**

**Alertas:**
- Banner: "X productos con stock bajo"
- Banner: "Y productos agotados"

**Filtros:**
- Estado de stock: Todos / En stock / Stock bajo / Agotado
- Categoría
- Marca

**Tabla:**
Columnas:
- SKU
- Nombre
- Categoría
- Stock actual
- Stock mínimo
- Estado (badge con color)
- Última actualización
- Acciones: Actualizar stock / Historial

**Botón:** "Importar stock desde Excel"

---

### 11. Modal de Actualizar Stock
**Elementos:**
- Nombre del producto
- Stock actual (solo lectura)
- Opciones:
  * Radio: "Agregar cantidad"
  * Radio: "Establecer cantidad exacta"
- Campo numérico: Cantidad
- Selector: Motivo (Compra, Devolución, Ajuste, Daño)
- Campo: Notas adicionales
- Botones: "Confirmar" / "Cancelar"

---

### 12. Reportes
**Ruta:** `/admin/reportes`

**Elementos:**

**Selector de tipo de reporte:**
- Ventas por fecha
- Ventas por categoría
- Productos más vendidos
- Stock crítico
- Clientes frecuentes

**Filtros (dinámicos según tipo):**
- Rango de fechas
- Categoría
- Marca
- Top N productos

**Opciones de formato:**
- Radio buttons: PDF / Excel / CSV
- Radio buttons: Resumido / Detallado

**Vista previa (opcional):**
- Tabla o gráfico con preview

**Botones:**
- "Generar reporte"
- "Programar reporte automático"

---

### 13. Gestión de Usuarios
**Ruta:** `/admin/usuarios`

**Elementos:**

**Filtros:**
- Rol: Todos / Cliente / Admin
- Estado: Todos / Activo / Bloqueado
- Rango de fechas de registro

**Tabla:**
Columnas:
- Nombre completo
- Email
- Rol (badge)
- Fecha de registro
- Último acceso
- Estado
- Total gastado (si es cliente)
- Acciones: Ver / Editar / Bloquear / Eliminar

**Botón:** "+ Crear Administrador"

---

### 14. Detalle de Usuario (Admin)
**Ruta:** `/admin/usuarios/:id`

**Elementos:**

**Información personal:**
- Nombre, email, DNI, teléfono
- Rol, estado
- Fecha de registro, último acceso

**Si es cliente:**
- Historial de pedidos (tabla resumida)
- Total gastado
- Número de pedidos
- Botón: "Ver todos los pedidos"

**Acciones:**
- Botón: "Editar información"
- Botón: "Bloquear/Desbloquear cuenta"
- Botón: "Resetear contraseña"
- Botón: "Eliminar usuario"

---

## RESUMEN

El sistema cuenta con **26 pantallas principales** completamente definidas:

### Cliente: 12 pantallas
- Páginas públicas (5)
- Páginas de autenticación (2)
- Páginas privadas (5)

### Administrador: 14 pantallas
- Dashboard y métricas (1)
- Gestión de productos (3)
- Gestión de pedidos (2)
- Gestión de inventario (2)
- Gestión de categorías y marcas (2)
- Reportes (1)
- Gestión de usuarios (2)
- Modals (1)

Cada pantalla está diseñada con:
- ✅ Elementos UI específicos
- ✅ Funcionalidades claras
- ✅ Flujos de usuario intuitivos
- ✅ Diseño responsivo
- ✅ Accesibilidad
