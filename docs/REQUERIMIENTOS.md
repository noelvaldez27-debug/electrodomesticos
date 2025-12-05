# REQUERIMIENTOS DEL SISTEMA DE VENTAS DE ELECTRODOMÉSTICOS

## ÍNDICE
1. [Requerimientos Funcionales](#requerimientos-funcionales)
2. [Requerimientos No Funcionales](#requerimientos-no-funcionales)

---

## REQUERIMIENTOS FUNCIONALES

### RF01 - Gestión de Usuarios

#### RF01.1 - Registro de clientes
- El sistema debe permitir a nuevos usuarios registrarse proporcionando: nombre, apellido, correo electrónico, contraseña, DNI y teléfono
- El sistema debe validar que el correo electrónico sea único
- El sistema debe validar formato de correo electrónico
- El sistema debe requerir contraseña con mínimo 8 caracteres, al menos una mayúscula, un número y un carácter especial
- El sistema debe encriptar las contraseñas usando bcrypt con salt rounds de 10
- El sistema debe enviar correo de confirmación de registro

#### RF01.2 - Autenticación
- El sistema debe permitir inicio de sesión con correo y contraseña
- El sistema debe generar tokens JWT con expiración de 24 horas
- El sistema debe bloquear cuentas después de 5 intentos fallidos de inicio de sesión
- El sistema debe permitir recuperación de contraseña mediante correo electrónico
- El sistema debe mantener sesiones activas mediante refresh tokens

#### RF01.3 - Gestión de perfil
- El sistema debe permitir a los usuarios actualizar su información personal
- El sistema debe permitir cambio de contraseña con validación de contraseña actual
- El sistema debe permitir gestionar múltiples direcciones de envío
- El sistema debe permitir establecer una dirección como predeterminada

#### RF01.4 - Roles y permisos
- El sistema debe soportar dos roles: Cliente y Administrador
- El sistema debe restringir acceso al panel de administración solo a usuarios con rol Administrador
- El sistema debe validar permisos en cada operación sensible

---

### RF02 - Catálogo de Productos

#### RF02.1 - Gestión de categorías
- El sistema debe permitir crear, editar y eliminar categorías
- El sistema debe soportar hasta 2 niveles de categorización (categoría y subcategoría)
- El sistema debe permitir asignar ícono o imagen a cada categoría
- El sistema debe generar URLs amigables (slugs) automáticamente
- El sistema debe validar que no se eliminen categorías con productos asociados

#### RF02.2 - Gestión de marcas
- El sistema debe permitir crear, editar y eliminar marcas
- El sistema debe permitir subir logo de marca en formato PNG, JPG (máximo 2MB)
- El sistema debe almacenar información adicional: país de origen, sitio web oficial
- El sistema debe validar que no se eliminen marcas con productos asociados

#### RF02.3 - Gestión de productos
- El sistema debe permitir registrar productos con: nombre, SKU, marca, categoría, modelo, descripción, precio, stock
- El sistema debe validar que el SKU sea único
- El sistema debe permitir subir hasta 8 imágenes por producto
- El sistema debe procesar imágenes automáticamente (resize, optimización)
- El sistema debe permitir definir especificaciones técnicas dinámicas según categoría
- El sistema debe permitir configurar descuentos con precio regular y precio de oferta
- El sistema debe calcular porcentaje de descuento automáticamente
- El sistema debe permitir activar/desactivar productos sin eliminarlos

#### RF02.4 - Especificaciones técnicas por categoría
El sistema debe permitir registrar características específicas según tipo de producto:

**Refrigeradoras:**
- Capacidad en litros
- Tipo (side by side, top freezer, bottom freezer, french door)
- Número de puertas
- Eficiencia energética (A+, A++, A+++)
- Tecnología (inverter, frost, no frost)

**Televisores:**
- Tamaño en pulgadas
- Resolución (HD, Full HD, 4K, 8K)
- Tipo de pantalla (LED, OLED, QLED)
- Smart TV (sí/no)
- Sistema operativo (Android TV, webOS, Tizen, etc.)
- Puertos HDMI, USB

**Lavadoras:**
- Capacidad en kg
- Tipo (carga frontal, carga superior)
- Revoluciones por minuto (RPM)
- Programas de lavado
- Eficiencia energética

**Cocinas:**
- Número de hornillas
- Tipo de hornillas (gas, eléctrica, inducción)
- Capacidad del horno en litros
- Tipo de horno (gas, eléctrico)
- Parrilla, luz interna

**Laptops y Tablets:**
- Procesador
- RAM
- Almacenamiento
- Tamaño de pantalla
- Sistema operativo
- Tarjeta gráfica

---

### RF03 - Búsqueda y Filtros

#### RF03.1 - Búsqueda
- El sistema debe permitir búsqueda de productos por nombre, marca, modelo, categoría
- El sistema debe mostrar sugerencias mientras el usuario escribe (autocompletado)
- El sistema debe mostrar resultados ordenados por relevancia
- El sistema debe resaltar términos de búsqueda en los resultados
- El sistema debe registrar búsquedas para análisis

#### RF03.2 - Filtros
- El sistema debe permitir filtrar productos por:
  - Rango de precio (mínimo - máximo)
  - Marca (selección múltiple)
  - Categoría (selección múltiple)
  - Disponibilidad (en stock, agotado)
  - Rating (1-5 estrellas)
  - Características técnicas específicas
- El sistema debe actualizar resultados dinámicamente al aplicar filtros
- El sistema debe mostrar cantidad de productos que cumplen cada filtro
- El sistema debe permitir limpiar todos los filtros con un solo clic

#### RF03.3 - Ordenamiento
- El sistema debe permitir ordenar productos por:
  - Precio: menor a mayor
  - Precio: mayor a menor
  - Más vendidos
  - Mejor calificados
  - Más recientes
  - Nombre (A-Z)

---

### RF04 - Carrito de Compras

#### RF04.1 - Gestión del carrito
- El sistema debe permitir agregar productos al carrito
- El sistema debe validar stock disponible antes de agregar
- El sistema debe permitir modificar cantidad de productos en el carrito
- El sistema debe permitir eliminar productos del carrito
- El sistema debe calcular subtotal por producto y total general automáticamente
- El sistema debe mostrar contador de productos en el header
- El sistema debe mantener carrito en localStorage para usuarios no autenticados
- El sistema debe sincronizar carrito al iniciar sesión

#### RF04.2 - Validaciones
- El sistema debe validar que la cantidad solicitada no supere el stock disponible
- El sistema debe actualizar precios si cambian después de agregar al carrito
- El sistema debe notificar si un producto del carrito ya no está disponible
- El sistema debe permitir guardar carrito para compra posterior

---

### RF05 - Proceso de Compra

#### RF05.1 - Checkout
- El sistema debe solicitar datos de envío: dirección completa, distrito, ciudad, referencia, teléfono
- El sistema debe permitir seleccionar de direcciones guardadas
- El sistema debe calcular costo de envío según ubicación
- El sistema debe ofrecer opciones de envío: domicilio o recojo en tienda
- El sistema debe permitir métodos de pago: tarjeta crédito/débito, transferencia, pago contra entrega
- El sistema debe validar datos de tarjeta si se selecciona ese método
- El sistema debe mostrar resumen completo antes de confirmar

#### RF05.2 - Procesamiento de pedido
- El sistema debe generar número de pedido único
- El sistema debe crear registro de pedido con estado "Pendiente"
- El sistema debe reducir stock de productos comprados
- El sistema debe generar comprobante (boleta o factura)
- El sistema debe enviar correo de confirmación con detalles del pedido
- El sistema debe limpiar el carrito después de compra exitosa
- El sistema debe permitir aplicar cupones de descuento válidos

#### RF05.3 - Comprobantes
- El sistema debe generar boletas para personas naturales
- El sistema debe generar facturas para personas jurídicas (requiere RUC)
- El sistema debe incluir en comprobantes: logo empresa, datos fiscales, detalle productos, subtotal, IGV, total
- El sistema debe permitir descargar comprobantes en formato PDF
- El sistema debe almacenar comprobantes para futuras consultas

---

### RF06 - Gestión de Pedidos

#### RF06.1 - Estados de pedido
El sistema debe manejar los siguientes estados:
- **Pendiente:** Pedido creado, pago pendiente
- **Confirmado:** Pago verificado
- **En preparación:** Productos siendo preparados
- **En camino:** Pedido despachado
- **Entregado:** Pedido recibido por cliente
- **Cancelado:** Pedido cancelado

#### RF06.2 - Seguimiento
- El sistema debe permitir a clientes rastrear estado de sus pedidos
- El sistema debe mostrar timeline visual con estados
- El sistema debe mostrar fecha estimada de entrega
- El sistema debe permitir rastreo por número de pedido (sin login)
- El sistema debe enviar notificaciones por correo en cada cambio de estado

#### RF06.3 - Administración de pedidos
- El sistema debe permitir a administradores ver todos los pedidos
- El sistema debe permitir filtrar pedidos por estado, fecha, cliente, monto
- El sistema debe permitir actualizar estado de pedidos
- El sistema debe solicitar información adicional según estado (guía de rastreo para "En camino")
- El sistema debe permitir cancelar pedidos con opción de reembolso
- El sistema debe registrar historial de cambios de estado

---

### RF07 - Inventario

#### RF07.1 - Control de stock
- El sistema debe mantener registro actualizado de stock de cada producto
- El sistema debe permitir configurar stock mínimo por producto
- El sistema debe generar alertas cuando stock esté por debajo del mínimo
- El sistema debe mostrar visualmente productos con stock bajo o agotados
- El sistema debe actualizar stock automáticamente al confirmar pedidos
- El sistema debe restaurar stock si un pedido es cancelado

#### RF07.2 - Movimientos de inventario
- El sistema debe registrar todos los movimientos de stock con:
  - Fecha y hora
  - Tipo de movimiento (compra, venta, devolución, ajuste, daño)
  - Cantidad anterior y nueva
  - Usuario que realizó el movimiento
  - Motivo o notas
- El sistema debe permitir consultar historial de movimientos por producto
- El sistema debe permitir importación masiva de stock mediante CSV/Excel

---

### RF08 - Reportes y Estadísticas

#### RF08.1 - Reportes de ventas
- El sistema debe generar reporte de ventas por rango de fechas
- El sistema debe generar reporte de ventas por categoría
- El sistema debe generar reporte de ventas por marca
- El sistema debe mostrar métricas: número de pedidos, cantidad de productos, subtotal, descuentos, total
- El sistema debe incluir gráficos visuales (líneas, barras, torta)

#### RF08.2 - Reportes de productos
- El sistema debe generar reporte de productos más vendidos
- El sistema debe generar reporte de productos menos vendidos
- El sistema debe generar reporte de stock actual
- El sistema debe generar reporte de productos con stock crítico
- El sistema debe generar reporte de productos inactivos

#### RF08.3 - Reportes de clientes
- El sistema debe generar reporte de clientes más frecuentes
- El sistema debe mostrar total gastado por cliente
- El sistema debe mostrar número de pedidos por cliente

#### RF08.4 - Exportación
- El sistema debe permitir exportar reportes en formato PDF
- El sistema debe permitir exportar reportes en formato Excel
- El sistema debe permitir exportar reportes en formato CSV
- El sistema debe incluir en reportes: logo, título, parámetros, fecha de generación

#### RF08.5 - Programación
- El sistema debe permitir programar reportes automáticos (diario, semanal, mensual)
- El sistema debe enviar reportes programados por correo

---

### RF09 - Dashboard

#### RF09.1 - Dashboard del administrador
El sistema debe mostrar:
- Total de ventas del día, semana, mes
- Número de pedidos del día, semana, mes
- Productos vendidos del día, semana, mes
- Gráfico de ventas de los últimos 30 días
- Pedidos pendientes de atención
- Productos con stock bajo
- Nuevos clientes registrados
- Comparativa con período anterior (% de crecimiento/decrecimiento)
- Productos más vendidos (top 5)
- Categorías más vendidas

---

### RF10 - Gestión de Usuarios (Administrador)

#### RF10.1 - Visualización de usuarios
- El sistema debe mostrar lista de todos los usuarios
- El sistema debe permitir filtrar por rol (cliente, administrador)
- El sistema debe permitir filtrar por estado (activo, inactivo, bloqueado)
- El sistema debe mostrar información: nombre, correo, fecha de registro, último acceso

#### RF10.2 - Administración de usuarios
- El sistema debe permitir crear cuentas de administrador
- El sistema debe permitir editar información de usuarios
- El sistema debe permitir bloquear/desbloquear usuarios
- El sistema debe permitir resetear contraseñas de usuarios
- El sistema debe permitir eliminar usuarios (si no tienen pedidos)
- El sistema debe permitir ver historial de pedidos de un cliente
- El sistema debe permitir ver actividad de un usuario

---

### RF11 - Notificaciones

#### RF11.1 - Correos electrónicos
El sistema debe enviar correos en los siguientes eventos:
- Confirmación de registro
- Recuperación de contraseña
- Confirmación de pedido
- Cambio de estado de pedido
- Pedido entregado (solicitud de reseña)
- Recordatorio de carrito abandonado (opcional)
- Notificación de producto disponible (si se suscribió)
- Promociones y ofertas (opcional, con opción de desuscripción)

#### RF11.2 - Contenido de correos
- Los correos deben incluir logo de la empresa
- Los correos deben estar en formato HTML responsivo
- Los correos deben incluir enlaces a acciones relevantes
- Los correos deben incluir información de contacto

---

### RF12 - Funcionalidades Adicionales

#### RF12.1 - Comparador de productos
- El sistema debe permitir agregar productos a lista de comparación
- El sistema debe permitir comparar hasta 4 productos simultáneamente
- El sistema debe mostrar comparación lado a lado de especificaciones

#### RF12.2 - Lista de favoritos
- El sistema debe permitir agregar productos a favoritos
- El sistema debe permitir ver todos los favoritos
- El sistema debe notificar si producto favorito tiene descuento

#### RF12.3 - Reseñas y calificaciones
- El sistema debe permitir a clientes calificar productos (1-5 estrellas)
- El sistema debe permitir escribir reseña textual
- El sistema debe validar que solo clientes que compraron puedan reseñar
- El sistema debe calcular rating promedio por producto
- El sistema debe mostrar cantidad de reseñas
- El sistema debe permitir a administradores moderar reseñas

#### RF12.4 - Cupones de descuento
- El sistema debe permitir crear cupones con código único
- El sistema debe permitir configurar: porcentaje o monto fijo, fecha de vigencia, número de usos
- El sistema debe validar cupones al aplicar
- El sistema debe aplicar descuento al total del pedido
- El sistema debe registrar uso de cupones

---

## REQUERIMIENTOS NO FUNCIONALES

### RNF01 - Seguridad

#### RNF01.1 - Autenticación y autorización
- El sistema debe implementar autenticación mediante JWT (JSON Web Tokens)
- Los tokens deben expirar en 24 horas máximo
- Las contraseñas deben estar encriptadas con bcrypt (salt rounds: 10)
- El sistema debe implementar protección contra ataques de fuerza bruta
- El sistema debe bloquear cuentas después de 5 intentos fallidos consecutivos

#### RNF01.2 - Protección de datos
- El sistema debe usar HTTPS para todas las comunicaciones
- El sistema debe validar y sanitizar todas las entradas de usuario
- El sistema debe implementar protección contra SQL Injection
- El sistema debe implementar protección contra XSS (Cross-Site Scripting)
- El sistema debe implementar protección contra CSRF (Cross-Site Request Forgery)
- El sistema no debe exponer información sensible en logs o mensajes de error

#### RNF01.3 - Privacidad
- El sistema debe cumplir con ley de protección de datos personales
- El sistema debe permitir a usuarios eliminar sus datos (derecho al olvido)
- El sistema no debe compartir datos personales con terceros sin consentimiento
- El sistema debe almacenar información de pago de forma segura (PCI DSS si aplica)

#### RNF01.4 - Auditoría
- El sistema debe registrar todas las operaciones administrativas en logs de auditoría
- Los logs deben incluir: usuario, acción, fecha/hora, IP, datos modificados
- Los logs deben ser inmutables y no editables
- El sistema debe mantener logs por mínimo 1 año

---

### RNF02 - Rendimiento

#### RNF02.1 - Tiempos de respuesta
- Las páginas del catálogo deben cargar en menos de 2 segundos
- Las búsquedas deben retornar resultados en menos de 1 segundo
- El proceso de checkout debe completarse en menos de 3 segundos por paso
- Las consultas a base de datos deben ejecutarse en menos de 500ms promedio
- La generación de reportes simples debe tomar menos de 5 segundos

#### RNF02.2 - Capacidad
- El sistema debe soportar hasta 1000 usuarios concurrentes sin degradación
- El sistema debe soportar catálogo de hasta 10,000 productos
- El sistema debe procesar hasta 100 pedidos por hora en horario pico
- La base de datos debe soportar hasta 100,000 registros de pedidos

#### RNF02.3 - Optimización
- Las imágenes de productos deben estar optimizadas (compresión, lazy loading)
- El sistema debe implementar caché en endpoints de alta demanda
- El sistema debe usar paginación en listados con más de 12 elementos
- El sistema debe minimizar y comprimir archivos CSS y JavaScript

---

### RNF03 - Disponibilidad

#### RNF03.1 - Uptime
- El sistema debe tener disponibilidad del 99% mensual
- El sistema debe tener plan de mantenimiento programado fuera de horarios pico
- Los mantenimientos programados deben notificarse con 24 horas de anticipación

#### RNF03.2 - Recuperación
- El sistema debe implementar backups automáticos diarios de base de datos
- Los backups deben mantenerse por mínimo 30 días
- El sistema debe poder recuperarse de fallas en menos de 4 horas
- El sistema debe tener plan de recuperación ante desastres documentado

---

### RNF04 - Usabilidad

#### RNF04.1 - Interfaz de usuario
- La interfaz debe ser intuitiva y fácil de usar
- El sistema debe ser responsivo (compatible con desktop, tablet, móvil)
- El sistema debe funcionar correctamente en navegadores modernos (Chrome, Firefox, Safari, Edge)
- Los formularios deben mostrar validaciones en tiempo real
- Los mensajes de error deben ser claros y orientar al usuario

#### RNF04.2 - Accesibilidad
- El sistema debe cumplir con estándares WCAG 2.1 nivel AA
- El sistema debe soportar navegación por teclado
- Los elementos interactivos deben tener etiquetas descriptivas
- Los colores deben tener contraste adecuado para legibilidad

#### RNF04.3 - Experiencia de usuario
- El proceso de compra debe requerir máximo 4 pasos
- El sistema debe mostrar indicadores de progreso en procesos largos
- El sistema debe confirmar acciones importantes antes de ejecutarlas
- El sistema debe proveer mensajes de feedback para todas las acciones

---

### RNF05 - Mantenibilidad

#### RNF05.1 - Código
- El código debe seguir estándares de codificación (ESLint, Prettier)
- El código debe estar documentado con comentarios donde sea necesario
- El código debe seguir principios SOLID
- El código debe tener estructura modular y reutilizable

#### RNF05.2 - Versionamiento
- El código fuente debe estar en sistema de control de versiones (Git)
- Se debe usar estrategia de branching (GitFlow o similar)
- Cada commit debe tener mensaje descriptivo
- Se deben crear tags para cada versión release

#### RNF05.3 - Testing
- El sistema debe tener cobertura de tests unitarios mínima del 70%
- Se deben implementar tests de integración para flujos críticos
- Se debe ejecutar suite de tests antes de cada deploy
- Se deben implementar tests end-to-end para proceso de compra

---

### RNF06 - Escalabilidad

#### RNF06.1 - Arquitectura
- El sistema debe usar arquitectura modular separando frontend y backend
- El backend debe exponer API REST para permitir múltiples clientes
- El sistema debe permitir escalado horizontal (agregar más servidores)
- El sistema debe usar balanceador de carga si hay múltiples instancias

#### RNF06.2 - Base de datos
- La base de datos debe tener índices en campos de búsqueda frecuente
- Las consultas complejas deben estar optimizadas
- Se debe implementar particionamiento de tablas grandes si es necesario
- Se debe considerar caché de consultas frecuentes (Redis)

---

### RNF07 - Portabilidad

#### RNF07.1 - Compatibilidad
- El sistema debe funcionar en Windows, Linux y macOS
- El sistema debe usar Docker para facilitar despliegue
- El sistema no debe depender de software propietario
- El sistema debe usar variables de entorno para configuración

---

### RNF08 - Cumplimiento Legal

#### RNF08.1 - Normativa comercial
- El sistema debe generar comprobantes fiscales válidos (boletas, facturas)
- Los comprobantes deben cumplir con requisitos de SUNAT (Perú) o entidad fiscal local
- El sistema debe calcular IGV correctamente
- El sistema debe mantener registro de transacciones para auditoría

#### RNF08.2 - Términos y condiciones
- El sistema debe mostrar términos y condiciones claros
- El sistema debe requerir aceptación explícita de términos en registro
- El sistema debe tener política de privacidad publicada
- El sistema debe tener política de devoluciones y garantías

---

### RNF09 - Documentación

#### RNF09.1 - Documentación técnica
- El sistema debe tener documentación de arquitectura
- El sistema debe tener documentación de API (Swagger/OpenAPI)
- El sistema debe tener guía de instalación y configuración
- El sistema debe tener diagramas de base de datos

#### RNF09.2 - Documentación de usuario
- El sistema debe tener manual de usuario para clientes
- El sistema debe tener manual de administración
- El sistema debe tener sección de preguntas frecuentes (FAQ)
- El sistema debe tener información de contacto y soporte

---

### RNF10 - Respaldo

#### RNF10.1 - Backups
- El sistema debe realizar backup automático diario de base de datos
- Los backups deben almacenarse en ubicación externa al servidor principal
- Los backups deben probarse mensualmente para verificar integridad
- Se deben mantener backups incrementales y completos
- Los backups deben estar encriptados

#### RNF10.2 - Recuperación
- El sistema debe tener procedimiento documentado de restauración
- La recuperación de backups debe poder completarse en menos de 2 horas
- Se debe tener plan de contingencia ante pérdida de datos

---

## RESUMEN DE REQUERIMIENTOS

### Requerimientos Funcionales: 12 módulos principales
- ✅ RF01: Gestión de Usuarios (4 sub-requerimientos)
- ✅ RF02: Catálogo de Productos (4 sub-requerimientos)
- ✅ RF03: Búsqueda y Filtros (3 sub-requerimientos)
- ✅ RF04: Carrito de Compras (2 sub-requerimientos)
- ✅ RF05: Proceso de Compra (3 sub-requerimientos)
- ✅ RF06: Gestión de Pedidos (3 sub-requerimientos)
- ✅ RF07: Inventario (2 sub-requerimientos)
- ✅ RF08: Reportes y Estadísticas (5 sub-requerimientos)
- ✅ RF09: Dashboard (1 sub-requerimiento)
- ✅ RF10: Gestión de Usuarios Admin (2 sub-requerimientos)
- ✅ RF11: Notificaciones (2 sub-requerimientos)
- ✅ RF12: Funcionalidades Adicionales (4 sub-requerimientos)

**Total: 35 sub-requerimientos funcionales detallados**

### Requerimientos No Funcionales: 10 categorías
- ✅ RNF01: Seguridad (4 sub-requerimientos)
- ✅ RNF02: Rendimiento (3 sub-requerimientos)
- ✅ RNF03: Disponibilidad (2 sub-requerimientos)
- ✅ RNF04: Usabilidad (3 sub-requerimientos)
- ✅ RNF05: Mantenibilidad (3 sub-requerimientos)
- ✅ RNF06: Escalabilidad (2 sub-requerimientos)
- ✅ RNF07: Portabilidad (1 sub-requerimiento)
- ✅ RNF08: Cumplimiento Legal (2 sub-requerimientos)
- ✅ RNF09: Documentación (2 sub-requerimientos)
- ✅ RNF10: Respaldo (2 sub-requerimientos)

**Total: 24 sub-requerimientos no funcionales detallados**

---

Estos requerimientos definen completamente el alcance y características del sistema, asegurando calidad, seguridad, rendimiento y una excelente experiencia de usuario.
