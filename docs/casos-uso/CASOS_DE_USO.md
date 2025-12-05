# CASOS DE USO - SISTEMA DE VENTAS DE ELECTRODOMÉSTICOS

## Índice de Casos de Uso

### Módulo Cliente
- UC01 - Registrarse
- UC02 - Iniciar sesión
- UC03 - Ver catálogo de electrodomésticos
- UC04 - Buscar productos
- UC05 - Filtrar productos
- UC06 - Ver ficha técnica del producto
- UC07 - Agregar al carrito
- UC08 - Realizar compra
- UC09 - Ver historial de compras
- UC10 - Descargar comprobante
- UC11 - Rastrear pedido
- UC12 - Actualizar perfil

### Módulo Administrador
- UC13 - Iniciar sesión admin
- UC14 - Registrar electrodoméstico
- UC15 - Actualizar electrodoméstico
- UC16 - Eliminar electrodoméstico
- UC17 - Gestionar categorías
- UC18 - Gestionar marcas
- UC19 - Gestionar stock
- UC20 - Ver pedidos
- UC21 - Actualizar estado del pedido
- UC22 - Generar reportes
- UC23 - Gestionar usuarios

---

## CASOS DE USO DEL CLIENTE

### UC01 - Registrarse

**Actor:** Cliente

**Descripción:** El cliente crea una cuenta nueva en el sistema para poder realizar compras y acceder a funcionalidades personalizadas.

**Precondiciones:**
- El cliente no debe tener una cuenta registrada con el mismo correo electrónico
- El sistema debe estar disponible

**Flujo Principal:**
1. El cliente accede a la página de registro
2. El sistema muestra el formulario de registro con campos: nombre, apellido, correo electrónico, contraseña, teléfono, DNI/documento
3. El cliente completa todos los campos requeridos
4. El cliente acepta los términos y condiciones
5. El cliente hace clic en "Registrarse"
6. El sistema valida que todos los campos estén completos y correctos
7. El sistema verifica que el correo electrónico no esté registrado previamente
8. El sistema encripta la contraseña
9. El sistema crea la cuenta del cliente
10. El sistema envía un correo de confirmación al cliente
11. El sistema redirige al cliente a la página de inicio de sesión con un mensaje de éxito

**Flujos Alternos:**

**FA01 - Correo ya registrado:**
- En el paso 7, si el correo ya existe en el sistema:
  - El sistema muestra mensaje "Este correo ya está registrado"
  - El sistema sugiere recuperar contraseña o usar otro correo
  - Retorna al paso 2

**FA02 - Datos inválidos:**
- En el paso 6, si los datos no cumplen las validaciones:
  - El sistema muestra mensajes de error específicos (formato de correo, contraseña débil, DNI inválido)
  - El cliente corrige los datos
  - Retorna al paso 5

**FA03 - Términos no aceptados:**
- En el paso 4, si el cliente no acepta los términos:
  - El sistema no permite continuar
  - El sistema muestra mensaje indicando que debe aceptar los términos
  - Retorna al paso 4

**Postcondiciones:**
- El cliente queda registrado en el sistema
- Se envía correo de confirmación
- El cliente puede iniciar sesión con sus credenciales

---

### UC02 - Iniciar sesión

**Actor:** Cliente

**Descripción:** El cliente accede al sistema con sus credenciales para realizar compras y gestionar su perfil.

**Precondiciones:**
- El cliente debe tener una cuenta registrada
- El sistema debe estar disponible

**Flujo Principal:**
1. El cliente accede a la página de inicio de sesión
2. El sistema muestra formulario con campos: correo electrónico y contraseña
3. El cliente ingresa sus credenciales
4. El cliente hace clic en "Iniciar sesión"
5. El sistema valida las credenciales
6. El sistema genera un token JWT
7. El sistema registra la sesión
8. El sistema redirige al cliente a la página principal con sesión activa

**Flujos Alternos:**

**FA01 - Credenciales incorrectas:**
- En el paso 5, si las credenciales no coinciden:
  - El sistema muestra mensaje "Correo o contraseña incorrectos"
  - El sistema registra el intento fallido
  - Retorna al paso 2

**FA02 - Cuenta bloqueada:**
- En el paso 5, si la cuenta está bloqueada por múltiples intentos fallidos:
  - El sistema muestra mensaje "Cuenta temporalmente bloqueada"
  - El sistema sugiere recuperar contraseña
  - Termina el caso de uso

**FA03 - Recuperar contraseña:**
- En el paso 2, el cliente hace clic en "¿Olvidaste tu contraseña?"
  - El sistema solicita el correo electrónico
  - El sistema envía enlace de recuperación
  - Termina el caso de uso

**Postcondiciones:**
- El cliente queda autenticado en el sistema
- Se genera un token JWT válido
- Se registra la sesión activa

---

### UC03 - Ver catálogo de electrodomésticos

**Actor:** Cliente

**Descripción:** El cliente explora el catálogo completo de electrodomésticos disponibles en la tienda, organizados por categorías.

**Precondiciones:**
- El sistema debe tener productos registrados
- El sistema debe estar disponible

**Flujo Principal:**
1. El cliente accede a la página principal o de catálogo
2. El sistema muestra las categorías principales: Refrigeradoras, Cocinas, Lavadoras, Televisores, Microondas, Laptops y tablets, Equipos de sonido, Pequeños electrodomésticos
3. El cliente selecciona una categoría
4. El sistema muestra todos los productos de esa categoría con: imagen, nombre, marca, precio, descuento (si aplica), rating promedio
5. El sistema muestra paginación si hay más de 12 productos
6. El cliente puede navegar entre páginas
7. El cliente visualiza los productos disponibles

**Flujos Alternos:**

**FA01 - Categoría sin productos:**
- En el paso 4, si la categoría no tiene productos:
  - El sistema muestra mensaje "No hay productos disponibles en esta categoría"
  - El sistema sugiere explorar otras categorías
  - Retorna al paso 2

**FA02 - Ver todos los productos:**
- En el paso 3, el cliente elige "Ver todos"
  - El sistema muestra todos los productos de todas las categorías
  - Continúa en paso 5

**FA03 - Cambiar vista:**
- En el paso 4, el cliente puede cambiar entre vista de cuadrícula o lista
  - El sistema actualiza la visualización
  - Continúa en paso 5

**Postcondiciones:**
- El cliente visualiza el catálogo de productos
- El sistema registra la navegación para análisis

---

### UC04 - Buscar productos

**Actor:** Cliente

**Descripción:** El cliente busca electrodomésticos específicos utilizando palabras clave, marca o modelo.

**Precondiciones:**
- El sistema debe tener productos registrados
- El sistema debe estar disponible

**Flujo Principal:**
1. El cliente ingresa términos de búsqueda en el buscador (ubicado en el header)
2. El cliente presiona Enter o hace clic en el botón de búsqueda
3. El sistema busca coincidencias en: nombre del producto, marca, modelo, categoría, descripción
4. El sistema muestra resultados ordenados por relevancia
5. El sistema muestra número total de resultados encontrados
6. El cliente visualiza los productos que coinciden con su búsqueda

**Flujos Alternos:**

**FA01 - Sin resultados:**
- En el paso 4, si no se encuentran coincidencias:
  - El sistema muestra mensaje "No se encontraron resultados para '[término]'"
  - El sistema sugiere términos relacionados o populares
  - El sistema muestra productos destacados o más vendidos
  - Termina el caso de uso

**FA02 - Búsqueda con filtros:**
- En el paso 4, el cliente aplica filtros adicionales
  - Ejecuta UC05 - Filtrar productos
  - Continúa en paso 5

**FA03 - Autocompletado:**
- En el paso 1, mientras el cliente escribe:
  - El sistema muestra sugerencias en tiempo real
  - El cliente puede seleccionar una sugerencia
  - Continúa en paso 3

**Postcondiciones:**
- El sistema muestra resultados de búsqueda
- El sistema registra el término buscado para análisis

---

### UC05 - Filtrar productos

**Actor:** Cliente

**Descripción:** El cliente aplica filtros específicos para refinar los resultados del catálogo o búsqueda según sus necesidades.

**Precondiciones:**
- Debe existir un listado de productos (catálogo o resultados de búsqueda)
- El sistema debe estar disponible

**Flujo Principal:**
1. El cliente visualiza productos en el catálogo o resultados de búsqueda
2. El sistema muestra panel de filtros lateral con opciones:
   - Rango de precio (mínimo - máximo)
   - Marca (checkbox múltiple)
   - Categoría (checkbox múltiple)
   - Disponibilidad (en stock, agotado)
   - Rating (estrellas)
   - Características técnicas específicas (pulgadas, litros, potencia, eficiencia energética, etc.)
3. El cliente selecciona uno o varios filtros
4. El cliente hace clic en "Aplicar filtros"
5. El sistema filtra los productos según criterios seleccionados
6. El sistema actualiza el listado de productos
7. El sistema muestra cantidad de productos filtrados
8. El cliente visualiza resultados filtrados

**Flujos Alternos:**

**FA01 - Sin resultados con filtros:**
- En el paso 6, si no hay productos que cumplan los filtros:
  - El sistema muestra mensaje "No se encontraron productos con estos filtros"
  - El sistema sugiere ampliar los criterios
  - El cliente puede quitar algunos filtros
  - Retorna al paso 3

**FA02 - Limpiar filtros:**
- En cualquier momento, el cliente hace clic en "Limpiar filtros"
  - El sistema remueve todos los filtros aplicados
  - El sistema muestra el listado completo original
  - Retorna al paso 2

**FA03 - Filtros dinámicos:**
- En el paso 3, al seleccionar un filtro:
  - El sistema actualiza automáticamente sin necesidad de hacer clic en "Aplicar"
  - Continúa en paso 6

**FA04 - Ordenar resultados:**
- En el paso 7, el cliente selecciona ordenamiento:
  - Menor a mayor precio
  - Mayor a menor precio
  - Más vendidos
  - Mejor calificados
  - Más recientes
  - El sistema reordena los resultados
  - Continúa en paso 8

**Postcondiciones:**
- Los productos se muestran filtrados según criterios
- El sistema mantiene los filtros activos durante la navegación
- Se registran los filtros usados para análisis

---

### UC06 - Ver ficha técnica del producto

**Actor:** Cliente

**Descripción:** El cliente accede a la información detallada de un electrodoméstico específico, incluyendo especificaciones técnicas, imágenes, precio, disponibilidad y reseñas.

**Precondiciones:**
- El producto debe existir en el sistema
- El sistema debe estar disponible

**Flujo Principal:**
1. El cliente hace clic en un producto desde el catálogo o búsqueda
2. El sistema muestra la página de detalle del producto con:
   - Galería de imágenes (principal + miniaturas)
   - Nombre del producto
   - Marca
   - Modelo
   - Precio actual
   - Precio anterior (si hay descuento)
   - Porcentaje de descuento
   - Stock disponible
   - Rating promedio y número de reseñas
   - Botón "Agregar al carrito"
   - Botón "Comprar ahora"
3. El sistema muestra tabs con información adicional:
   - **Especificaciones técnicas**: dimensiones, peso, capacidad, potencia, voltaje, eficiencia energética, color, material, etc.
   - **Descripción**: características principales y beneficios
   - **Garantía y soporte**: tiempo de garantía, centros de servicio
   - **Reseñas**: comentarios y calificaciones de otros clientes
4. El cliente puede navegar entre las diferentes pestañas
5. El cliente puede hacer zoom en las imágenes
6. El cliente visualiza toda la información del producto

**Flujos Alternos:**

**FA01 - Producto sin stock:**
- En el paso 2, si el producto no tiene stock:
  - El sistema muestra "Agotado" en lugar del botón de agregar al carrito
  - El sistema ofrece botón "Notificarme cuando esté disponible"
  - El cliente puede registrar su correo para notificación
  - Continúa en paso 3

**FA02 - Ver productos similares:**
- En el paso 6, el cliente hace scroll hacia abajo
  - El sistema muestra sección "Productos similares" o "También te puede interesar"
  - El cliente puede hacer clic en otro producto
  - Retorna al paso 1 con el nuevo producto

**FA03 - Compartir producto:**
- En el paso 2, el cliente hace clic en "Compartir"
  - El sistema muestra opciones de redes sociales
  - El cliente comparte el enlace del producto
  - Continúa en paso 3

**FA04 - Agregar a favoritos:**
- En el paso 2, el cliente hace clic en el ícono de corazón
  - El sistema guarda el producto en favoritos del cliente (requiere sesión)
  - Continúa en paso 3

**Postcondiciones:**
- El cliente visualiza información completa del producto
- El sistema registra la visualización para análisis
- El producto queda en el historial de navegación del cliente

---

### UC07 - Agregar al carrito

**Actor:** Cliente

**Descripción:** El cliente añade un electrodoméstico al carrito de compras para posteriormente proceder con la compra.

**Precondiciones:**
- El producto debe estar disponible
- El sistema debe estar disponible

**Flujo Principal:**
1. El cliente visualiza un producto (desde catálogo o ficha técnica)
2. El cliente hace clic en "Agregar al carrito"
3. El sistema valida disponibilidad del producto
4. El sistema agrega el producto al carrito con cantidad 1
5. El sistema muestra notificación "Producto agregado al carrito"
6. El sistema actualiza el contador del carrito en el header
7. El sistema muestra opciones: "Seguir comprando" o "Ir al carrito"
8. El carrito se actualiza exitosamente

**Flujos Alternos:**

**FA01 - Producto sin stock:**
- En el paso 3, si el producto no tiene stock:
  - El sistema muestra mensaje "Producto agotado"
  - El sistema ofrece opción de notificación cuando esté disponible
  - Termina el caso de uso

**FA02 - Agregar cantidad mayor:**
- En el paso 2, el cliente selecciona cantidad deseada (2, 3, etc.)
  - El sistema valida que haya stock suficiente
  - El sistema agrega la cantidad especificada
  - Continúa en paso 5

**FA03 - Stock insuficiente:**
- En el paso 3, si la cantidad solicitada supera el stock:
  - El sistema muestra mensaje "Stock insuficiente. Disponibles: [cantidad]"
  - El sistema sugiere agregar la cantidad disponible
  - El cliente decide si agregar cantidad disponible o cancelar
  - Si acepta, continúa en paso 4 con cantidad ajustada

**FA04 - Producto ya en carrito:**
- En el paso 4, si el producto ya está en el carrito:
  - El sistema incrementa la cantidad en 1
  - El sistema valida que no supere el stock
  - Continúa en paso 5

**FA05 - Usuario no autenticado:**
- En el paso 4, si el usuario no ha iniciado sesión:
  - El sistema guarda el carrito en localStorage/sesión temporal
  - Continúa en paso 5
  - El carrito se preserva hasta que inicie sesión o por 7 días

**Postcondiciones:**
- El producto se agrega al carrito
- El contador del carrito se actualiza
- Se registra la acción para análisis

---

### UC08 - Realizar compra

**Actor:** Cliente

**Descripción:** El cliente completa el proceso de compra de los productos en su carrito, proporcionando datos de envío y pago.

**Precondiciones:**
- El cliente debe tener productos en el carrito
- El cliente debe tener sesión iniciada
- Los productos deben tener stock disponible

**Flujo Principal:**
1. El cliente accede al carrito de compras
2. El sistema muestra resumen del carrito con:
   - Lista de productos (imagen, nombre, precio, cantidad)
   - Subtotal por producto
   - Total general
   - Botones para modificar cantidad o eliminar productos
3. El cliente hace clic en "Proceder al pago"
4. El sistema muestra página de checkout con 3 pasos:

   **Paso 1 - Datos de envío:**
   - El sistema muestra formulario con: dirección, distrito, ciudad, referencia, teléfono de contacto
   - El cliente completa o confirma los datos
   - El cliente hace clic en "Continuar"

   **Paso 2 - Método de envío:**
   - El sistema muestra opciones: envío a domicilio, recojo en tienda
   - El sistema calcula costo de envío según dirección
   - El cliente selecciona método preferido
   - El cliente hace clic en "Continuar"

   **Paso 3 - Método de pago:**
   - El sistema muestra opciones: tarjeta de crédito/débito, transferencia bancaria, pago contra entrega
   - El cliente selecciona método de pago
   - Si es tarjeta: el cliente ingresa datos (número, CVV, fecha exp., titular)
   - El cliente hace clic en "Confirmar compra"

5. El sistema valida todos los datos ingresados
6. El sistema verifica stock de todos los productos nuevamente
7. El sistema procesa el pago (si aplica)
8. El sistema crea el pedido con estado "Pendiente"
9. El sistema reduce el stock de los productos
10. El sistema genera número de pedido único
11. El sistema genera comprobante (boleta o factura)
12. El sistema envía correo de confirmación con detalles del pedido
13. El sistema limpia el carrito
14. El sistema muestra página de confirmación con:
    - Número de pedido
    - Resumen de la compra
    - Datos de envío
    - Tiempo estimado de entrega
    - Opción de descargar comprobante
    - Opción de rastrear pedido

**Flujos Alternos:**

**FA01 - Stock insuficiente al confirmar:**
- En el paso 6, si algún producto no tiene stock:
  - El sistema muestra mensaje "El producto [nombre] no tiene stock suficiente"
  - El sistema actualiza el carrito eliminando o ajustando cantidad
  - El sistema recalcula el total
  - Retorna al paso 2

**FA02 - Pago rechazado:**
- En el paso 7, si el pago es rechazado:
  - El sistema muestra mensaje "Pago rechazado. Intenta con otro método"
  - El sistema no crea el pedido
  - El sistema mantiene los productos en el carrito
  - Retorna al paso 4 (Paso 3 - Método de pago)

**FA03 - Usuario abandona el proceso:**
- En cualquier paso, el cliente cierra o abandona:
  - El sistema guarda el estado del proceso (datos ingresados)
  - El sistema mantiene los productos en el carrito
  - El sistema puede enviar correo de recuperación de carrito abandonado

**FA04 - Aplicar cupón de descuento:**
- En el paso 2, el cliente ingresa código de cupón
  - El sistema valida el cupón
  - Si es válido: aplica descuento y recalcula total
  - Si es inválido: muestra mensaje de error
  - Continúa en paso 3

**FA05 - Modificar carrito durante checkout:**
- En el paso 4, el cliente hace clic en "Editar carrito"
  - El sistema retorna al carrito
  - El cliente puede modificar productos
  - Retorna al paso 1

**Postcondiciones:**
- Se crea el pedido en el sistema
- Se reduce el stock de productos
- Se genera comprobante
- Se envía correo de confirmación
- El carrito queda vacío
- El cliente puede rastrear su pedido

---

### UC09 - Ver historial de compras

**Actor:** Cliente

**Descripción:** El cliente accede al historial de todos sus pedidos realizados, con información detallada de cada uno.

**Precondiciones:**
- El cliente debe tener sesión iniciada
- El sistema debe estar disponible

**Flujo Principal:**
1. El cliente accede a "Mi cuenta" desde el menú de usuario
2. El cliente selecciona opción "Mis pedidos" o "Historial de compras"
3. El sistema muestra lista de todos los pedidos del cliente ordenados por fecha (más reciente primero)
4. El sistema muestra por cada pedido:
   - Número de pedido
   - Fecha de compra
   - Estado (Pendiente, En proceso, En camino, Entregado, Cancelado)
   - Total pagado
   - Cantidad de productos
   - Miniatura del primer producto
5. El cliente puede hacer clic en un pedido para ver detalles
6. El sistema muestra página de detalle del pedido con:
   - Información completa del pedido
   - Lista de productos con precio y cantidad
   - Dirección de envío
   - Método de pago utilizado
   - Fecha estimada de entrega
   - Botón para descargar comprobante
   - Botón para rastrear pedido (si aplica)
   - Historial de estados del pedido
7. El cliente visualiza su historial de compras

**Flujos Alternos:**

**FA01 - Sin pedidos realizados:**
- En el paso 3, si el cliente no tiene pedidos:
  - El sistema muestra mensaje "Aún no has realizado ninguna compra"
  - El sistema muestra botón "Explorar productos"
  - Termina el caso de uso

**FA02 - Filtrar pedidos:**
- En el paso 4, el cliente aplica filtros:
  - Por estado (Pendiente, Entregado, etc.)
  - Por rango de fechas
  - Por rango de monto
  - El sistema actualiza el listado filtrado
  - Continúa en paso 5

**FA03 - Buscar pedido específico:**
- En el paso 4, el cliente ingresa número de pedido en buscador
  - El sistema busca y muestra el pedido específico
  - Continúa en paso 6

**FA04 - Solicitar cancelación:**
- En el paso 6, si el pedido está en estado "Pendiente" o "En proceso":
  - El cliente hace clic en "Cancelar pedido"
  - El sistema solicita confirmación y motivo
  - El cliente confirma cancelación
  - El sistema actualiza estado a "Cancelado"
  - El sistema procesa devolución de pago (si aplica)
  - El sistema envía correo de confirmación de cancelación

**FA05 - Solicitar ayuda:**
- En el paso 6, el cliente hace clic en "Necesito ayuda con este pedido"
  - El sistema muestra formulario de contacto pre-lleno con datos del pedido
  - El cliente describe su problema
  - El sistema envía ticket de soporte
  - Termina el caso de uso

**Postcondiciones:**
- El cliente visualiza su historial completo de compras
- El sistema registra la consulta

---

### UC10 - Descargar comprobante

**Actor:** Cliente

**Descripción:** El cliente descarga el comprobante de pago (boleta o factura) de un pedido realizado en formato PDF.

**Precondiciones:**
- El cliente debe tener sesión iniciada
- El pedido debe existir y estar confirmado
- El comprobante debe estar generado

**Flujo Principal:**
1. El cliente accede al detalle de un pedido (desde historial de compras)
2. El sistema muestra información del pedido con botón "Descargar comprobante"
3. El cliente hace clic en "Descargar comprobante"
4. El sistema genera o recupera el comprobante en formato PDF
5. El comprobante incluye:
   - Logo de la empresa
   - Datos fiscales de la empresa
   - Número de comprobante (boleta o factura)
   - Fecha de emisión
   - Datos del cliente (nombre, DNI, dirección)
   - Detalle de productos (descripción, cantidad, precio unitario, subtotal)
   - Subtotal
   - IGV (si aplica)
   - Total
   - Método de pago
   - Código QR (si aplica según legislación)
6. El sistema descarga el archivo PDF en el dispositivo del cliente
7. El cliente obtiene su comprobante

**Flujos Alternos:**

**FA01 - Comprobante no disponible:**
- En el paso 4, si el comprobante aún no está generado:
  - El sistema muestra mensaje "El comprobante se está generando. Por favor intenta en unos minutos"
  - El sistema genera el comprobante en background
  - Termina el caso de uso

**FA02 - Solicitar factura:**
- En el paso 2, si el cliente compró con boleta pero necesita factura:
  - El cliente hace clic en "Solicitar factura"
  - El sistema muestra formulario con datos fiscales (RUC, razón social, dirección fiscal)
  - El cliente completa los datos
  - El sistema valida RUC
  - El sistema genera factura en lugar de boleta
  - Continúa en paso 4

**FA03 - Reenviar por correo:**
- En el paso 3, el cliente selecciona "Enviar por correo"
  - El sistema envía el comprobante PDF al correo registrado del cliente
  - El sistema muestra mensaje "Comprobante enviado a [correo]"
  - Termina el caso de uso

**FA04 - Error al generar PDF:**
- En el paso 4, si hay error al generar PDF:
  - El sistema muestra mensaje "Error al generar comprobante. Intenta nuevamente"
  - El sistema registra el error
  - El sistema envía alerta al equipo técnico
  - Termina el caso de uso

**Postcondiciones:**
- El cliente obtiene su comprobante en formato PDF
- El sistema registra la descarga
- El comprobante cumple con requisitos legales

---

### UC11 - Rastrear pedido

**Actor:** Cliente

**Descripción:** El cliente monitorea el estado y ubicación actual de su pedido durante el proceso de entrega.

**Precondiciones:**
- El pedido debe existir
- El pedido debe estar en proceso de envío

**Flujo Principal:**
1. El cliente accede al seguimiento desde:
   - Enlace en correo de confirmación, o
   - Detalle del pedido en su historial, o
   - Página de rastreo pública ingresando número de pedido
2. El sistema solicita número de pedido (si no está autenticado)
3. El cliente ingresa número de pedido
4. El sistema busca el pedido
5. El sistema muestra página de rastreo con:
   - Número de pedido
   - Estado actual del pedido
   - Línea de tiempo visual con estados:
     * ✓ Pedido confirmado (fecha y hora)
     * ✓ En preparación (fecha y hora)
     * → En camino (fecha y hora) - ACTUAL
     * Entregado (fecha estimada)
   - Dirección de entrega
   - Fecha estimada de llegada
   - Información del transportista (si aplica)
   - Código de seguimiento del courier (si aplica)
6. El sistema muestra actualizaciones en tiempo real
7. El cliente visualiza el estado de su pedido

**Flujos Alternos:**

**FA01 - Pedido no encontrado:**
- En el paso 4, si el número de pedido no existe:
  - El sistema muestra mensaje "No se encontró el pedido. Verifica el número"
  - El sistema sugiere revisar el correo de confirmación
  - Retorna al paso 2

**FA02 - Pedido aún no enviado:**
- En el paso 5, si el pedido está en "Pendiente" o "En preparación":
  - El sistema muestra mensaje "Tu pedido está siendo preparado"
  - El sistema muestra tiempo estimado de despacho
  - No muestra información de courier
  - Continúa en paso 7

**FA03 - Pedido entregado:**
- En el paso 5, si el pedido ya fue entregado:
  - El sistema muestra "Pedido entregado"
  - El sistema muestra fecha y hora de entrega
  - El sistema muestra nombre de quien recibió (si aplica)
  - El sistema solicita calificación del servicio
  - Continúa en paso 7

**FA04 - Enlace de rastreo externo:**
- En el paso 5, si el pedido tiene courier externo:
  - El sistema muestra botón "Rastrear en web del courier"
  - El cliente hace clic
  - El sistema abre página del courier con código de seguimiento
  - Continúa en paso 7

**FA05 - Problema con la entrega:**
- En el paso 6, si hay retraso o problema:
  - El sistema muestra alerta "Retraso en la entrega"
  - El sistema muestra nueva fecha estimada
  - El sistema ofrece opción de contactar soporte
  - Continúa en paso 7

**Postcondiciones:**
- El cliente conoce el estado actual de su pedido
- El sistema registra la consulta de rastreo

---

### UC12 - Actualizar perfil

**Actor:** Cliente

**Descripción:** El cliente modifica su información personal registrada en el sistema.

**Precondiciones:**
- El cliente debe tener sesión iniciada
- El sistema debe estar disponible

**Flujo Principal:**
1. El cliente accede a "Mi cuenta" desde el menú de usuario
2. El cliente selecciona "Editar perfil" o "Información personal"
3. El sistema muestra formulario con datos actuales:
   - Nombre
   - Apellido
   - DNI/documento
   - Correo electrónico
   - Teléfono
   - Dirección predeterminada
   - Distrito
   - Ciudad
   - Referencia
4. El cliente modifica los campos deseados
5. El cliente hace clic en "Guardar cambios"
6. El sistema valida los datos ingresados
7. El sistema verifica que el correo no esté en uso por otra cuenta (si se modificó)
8. El sistema actualiza la información en la base de datos
9. El sistema muestra mensaje "Perfil actualizado exitosamente"
10. Los cambios quedan guardados

**Flujos Alternos:**

**FA01 - Datos inválidos:**
- En el paso 6, si los datos no cumplen validaciones:
  - El sistema muestra mensajes de error específicos
  - El sistema resalta campos con errores
  - El cliente corrige los datos
  - Retorna al paso 5

**FA02 - Correo ya en uso:**
- En el paso 7, si el correo ya está registrado:
  - El sistema muestra mensaje "Este correo ya está en uso"
  - El cliente debe ingresar otro correo
  - Retorna al paso 4

**FA03 - Cambiar contraseña:**
- En el paso 3, el cliente hace clic en "Cambiar contraseña"
  - El sistema muestra formulario: contraseña actual, nueva contraseña, confirmar nueva contraseña
  - El cliente completa los campos
  - El sistema valida contraseña actual
  - El sistema valida que la nueva contraseña cumpla requisitos de seguridad
  - El sistema actualiza la contraseña encriptada
  - El sistema envía correo de notificación de cambio de contraseña
  - El sistema muestra mensaje "Contraseña actualizada"
  - Retorna al paso 3

**FA04 - Gestionar direcciones:**
- En el paso 3, el cliente hace clic en "Mis direcciones"
  - El sistema muestra lista de direcciones guardadas
  - El cliente puede agregar nueva dirección
  - El cliente puede editar o eliminar direcciones existentes
  - El cliente puede marcar una dirección como predeterminada
  - Retorna al paso 3

**FA05 - Cancelar cambios:**
- En el paso 5, el cliente hace clic en "Cancelar"
  - El sistema descarta cambios no guardados
  - El sistema retorna a la vista de perfil sin actualizar
  - Termina el caso de uso

**Postcondiciones:**
- La información del cliente se actualiza en el sistema
- Los cambios se reflejan inmediatamente
- Se registra la fecha de última actualización

---

## CASOS DE USO DEL ADMINISTRADOR

### UC13 - Iniciar sesión admin

**Actor:** Administrador

**Descripción:** El administrador accede al panel de administración del sistema con credenciales especiales.

**Precondiciones:**
- El administrador debe tener cuenta con rol de administrador
- El sistema debe estar disponible

**Flujo Principal:**
1. El administrador accede a la URL del panel de administración (/admin)
2. El sistema muestra formulario de login específico para administradores
3. El administrador ingresa correo y contraseña
4. El administrador hace clic en "Iniciar sesión"
5. El sistema valida las credenciales
6. El sistema verifica que el usuario tenga rol de administrador
7. El sistema genera token JWT con permisos de administrador
8. El sistema registra el inicio de sesión en logs de auditoría
9. El sistema redirige al dashboard del panel de administración
10. El administrador accede al sistema

**Flujos Alternos:**

**FA01 - Credenciales incorrectas:**
- En el paso 5, si las credenciales no son válidas:
  - El sistema muestra mensaje "Credenciales incorrectas"
  - El sistema registra el intento fallido con IP y timestamp
  - Retorna al paso 2

**FA02 - Usuario sin permisos de administrador:**
- En el paso 6, si el usuario no tiene rol de administrador:
  - El sistema muestra mensaje "No tienes permisos para acceder"
  - El sistema registra el intento en logs de seguridad
  - Termina el caso de uso

**FA03 - Cuenta bloqueada:**
- En el paso 5, si la cuenta está bloqueada:
  - El sistema muestra mensaje "Cuenta bloqueada por seguridad"
  - El sistema sugiere contactar a super administrador
  - Termina el caso de uso

**FA04 - Autenticación de dos factores:**
- En el paso 7, si el administrador tiene 2FA activado:
  - El sistema solicita código de verificación
  - El administrador ingresa código de app autenticadora
  - El sistema valida el código
  - Si es correcto, continúa en paso 8
  - Si es incorrecto, retorna al inicio de FA04

**Postcondiciones:**
- El administrador queda autenticado con permisos administrativos
- Se registra la sesión en logs de auditoría
- Se genera token JWT con rol admin

---

### UC14 - Registrar electrodoméstico

**Actor:** Administrador

**Descripción:** El administrador crea un nuevo producto electrodoméstico en el sistema con toda su información y especificaciones técnicas.

**Precondiciones:**
- El administrador debe tener sesión iniciada
- Deben existir categorías y marcas en el sistema

**Flujo Principal:**
1. El administrador accede al módulo "Productos"
2. El administrador hace clic en "Agregar nuevo producto"
3. El sistema muestra formulario de registro con campos:

   **Información básica:**
   - Nombre del producto
   - SKU (código único)
   - Marca (selector)
   - Categoría (selector)
   - Modelo
   - Descripción corta
   - Descripción detallada

   **Precio y stock:**
   - Precio regular
   - Precio con descuento (opcional)
   - Stock inicial
   - Stock mínimo (alerta)

   **Especificaciones técnicas** (dinámicas según categoría):
   - Dimensiones (alto, ancho, profundidad)
   - Peso
   - Color
   - Material
   - Campos específicos por categoría:
     * Refrigeradora: capacidad en litros, tipo (side by side, top, etc.), eficiencia energética
     * TV: pulgadas, resolución, tipo de pantalla, smart TV
     * Lavadora: capacidad en kg, tipo (frontal, carga superior), rpm
     * Cocina: número de hornillas, tipo de horno, material

   **Garantía y soporte:**
   - Tiempo de garantía (meses)
   - Tipo de garantía

   **Imágenes:**
   - Imagen principal (obligatoria)
   - Galería de imágenes adicionales (hasta 8)

   **Estado:**
   - Activo/Inactivo
   - Destacado
   - Nuevo

4. El administrador completa todos los campos obligatorios
5. El administrador carga las imágenes del producto
6. El administrador hace clic en "Guardar producto"
7. El sistema valida que todos los campos requeridos estén completos
8. El sistema valida que el SKU no esté duplicado
9. El sistema valida formato de imágenes (JPG, PNG, peso máximo)
10. El sistema sube las imágenes al servidor/cloud storage
11. El sistema crea el registro del producto en la base de datos
12. El sistema muestra mensaje "Producto registrado exitosamente"
13. El sistema redirige a la lista de productos mostrando el nuevo producto

**Flujos Alternos:**

**FA01 - SKU duplicado:**
- En el paso 8, si el SKU ya existe:
  - El sistema muestra mensaje "El SKU ya está en uso"
  - El sistema sugiere un SKU automático disponible
  - El administrador corrige el SKU
  - Retorna al paso 6

**FA02 - Campos obligatorios incompletos:**
- En el paso 7, si faltan campos requeridos:
  - El sistema muestra mensajes de error en cada campo
  - El sistema resalta campos faltantes
  - El administrador completa los campos
  - Retorna al paso 6

**FA03 - Error al subir imágenes:**
- En el paso 10, si hay error al subir imágenes:
  - El sistema muestra mensaje de error específico
  - El sistema permite reintentar
  - El administrador puede cambiar las imágenes
  - Retorna al paso 5

**FA04 - Crear marca o categoría nueva:**
- En el paso 4, si la marca o categoría no existe:
  - El administrador hace clic en "Crear nueva"
  - El sistema muestra modal de creación rápida
  - El administrador ingresa nombre y datos básicos
  - El sistema crea la marca/categoría
  - El sistema la selecciona automáticamente
  - Continúa en paso 4

**FA05 - Vista previa:**
- En el paso 6, el administrador hace clic en "Vista previa"
  - El sistema muestra cómo se verá el producto en la tienda
  - El administrador revisa
  - El administrador puede regresar a editar
  - Retorna al paso 4

**FA06 - Guardar como borrador:**
- En el paso 6, el administrador hace clic en "Guardar como borrador"
  - El sistema guarda el producto con estado "Borrador" (no visible en tienda)
  - El administrador puede completarlo después
  - Termina el caso de uso

**Postcondiciones:**
- El nuevo producto queda registrado en el sistema
- El producto está disponible en la tienda (si está activo)
- Se registra fecha de creación y usuario que lo creó

---

### UC15 - Actualizar electrodoméstico

**Actor:** Administrador

**Descripción:** El administrador modifica la información de un producto electrodoméstico existente.

**Precondiciones:**
- El administrador debe tener sesión iniciada
- El producto debe existir en el sistema

**Flujo Principal:**
1. El administrador accede al módulo "Productos"
2. El sistema muestra lista de productos con buscador y filtros
3. El administrador busca el producto a editar
4. El administrador hace clic en botón "Editar" del producto
5. El sistema muestra formulario de edición con todos los datos actuales del producto
6. El administrador modifica los campos deseados:
   - Información básica
   - Precio y descuento
   - Stock
   - Especificaciones técnicas
   - Imágenes (agregar nuevas, eliminar existentes, cambiar orden)
   - Estado (activar/desactivar)
7. El administrador hace clic en "Actualizar producto"
8. El sistema valida los datos modificados
9. El sistema verifica que el SKU no entre en conflicto (si se modificó)
10. El sistema actualiza las imágenes si hubo cambios
11. El sistema actualiza el registro en la base de datos
12. El sistema registra el historial de cambios (qué se modificó, quién y cuándo)
13. El sistema muestra mensaje "Producto actualizado exitosamente"
14. El sistema retorna a la lista de productos con cambios reflejados

**Flujos Alternos:**

**FA01 - Producto no encontrado:**
- En el paso 3, si el producto no existe:
  - El sistema muestra mensaje "Producto no encontrado"
  - Retorna al paso 2

**FA02 - Datos inválidos:**
- En el paso 8, si los datos no cumplen validaciones:
  - El sistema muestra mensajes de error específicos
  - El administrador corrige los datos
  - Retorna al paso 7

**FA03 - Actualizar solo stock:**
- En el paso 6, el administrador solo modifica stock:
  - El sistema permite actualización rápida
  - No requiere validar otros campos
  - Continúa en paso 11

**FA04 - Actualizar solo precio:**
- En el paso 6, el administrador solo modifica precios:
  - El sistema permite actualización rápida
  - El sistema registra historial de precios
  - Continúa en paso 11

**FA05 - Cancelar edición:**
- En el paso 7, el administrador hace clic en "Cancelar":
  - El sistema descarta cambios no guardados
  - El sistema retorna a la lista de productos
  - Termina el caso de uso

**FA06 - Ver historial de cambios:**
- En el paso 5, el administrador hace clic en "Ver historial":
  - El sistema muestra todos los cambios realizados al producto
  - El sistema muestra quién hizo cada cambio y cuándo
  - El administrador puede ver versiones anteriores
  - Retorna al paso 5

**Postcondiciones:**
- El producto se actualiza en el sistema
- Los cambios se reflejan inmediatamente en la tienda
- Se registra auditoría de cambios

---

### UC16 - Eliminar electrodoméstico

**Actor:** Administrador

**Descripción:** El administrador elimina o desactiva un producto electrodoméstico del sistema.

**Precondiciones:**
- El administrador debe tener sesión iniciada
- El producto debe existir en el sistema

**Flujo Principal:**
1. El administrador accede al módulo "Productos"
2. El administrador busca el producto a eliminar
3. El administrador hace clic en botón "Eliminar" del producto
4. El sistema verifica si el producto tiene pedidos asociados
5. El sistema muestra modal de confirmación:
   - "¿Estás seguro de eliminar este producto?"
   - Información del producto (nombre, SKU)
   - Opciones: "Desactivar" (recomendado) o "Eliminar permanentemente"
6. El administrador selecciona "Desactivar"
7. El sistema actualiza el estado del producto a "Inactivo"
8. El producto se oculta de la tienda pero se mantiene en la base de datos
9. El sistema muestra mensaje "Producto desactivado"
10. El producto desaparece de la lista de productos activos

**Flujos Alternos:**

**FA01 - Eliminar permanentemente:**
- En el paso 6, el administrador selecciona "Eliminar permanentemente":
  - El sistema verifica si tiene pedidos asociados
  - Si tiene pedidos: muestra advertencia "Este producto tiene pedidos asociados. Solo puede desactivarse"
  - Si no tiene pedidos: solicita confirmación adicional
  - El administrador escribe "ELIMINAR" para confirmar
  - El sistema elimina físicamente el registro
  - El sistema elimina las imágenes asociadas
  - El sistema muestra "Producto eliminado permanentemente"
  - Termina el caso de uso

**FA02 - Cancelar eliminación:**
- En el paso 6, el administrador hace clic en "Cancelar":
  - El sistema cierra el modal
  - No se realiza ningún cambio
  - Termina el caso de uso

**FA03 - Producto con pedidos activos:**
- En el paso 4, si el producto tiene pedidos pendientes o en proceso:
  - El sistema muestra advertencia "Este producto tiene pedidos activos"
  - El sistema solo permite desactivar, no eliminar
  - Continúa en paso 5

**FA04 - Eliminación masiva:**
- En el paso 3, el administrador selecciona múltiples productos:
  - El administrador hace clic en "Eliminar seleccionados"
  - El sistema muestra confirmación con cantidad de productos
  - El administrador confirma
  - El sistema desactiva todos los productos seleccionados
  - Termina el caso de uso

**FA05 - Reactivar producto:**
- En lista de productos inactivos, el administrador hace clic en "Reactivar":
  - El sistema actualiza estado a "Activo"
  - El producto vuelve a estar visible en la tienda
  - Termina el caso de uso

**Postcondiciones:**
- El producto queda inactivo o eliminado
- Si se desactivó: se mantiene en BD pero no es visible en tienda
- Si se eliminó: se borra físicamente del sistema
- Se registra la acción en logs de auditoría

---

### UC17 - Gestionar categorías

**Actor:** Administrador

**Descripción:** El administrador crea, edita o elimina categorías de productos en el sistema.

**Precondiciones:**
- El administrador debe tener sesión iniciada
- El sistema debe estar disponible

**Flujo Principal:**
1. El administrador accede al módulo "Categorías"
2. El sistema muestra lista de categorías existentes con:
   - Nombre de categoría
   - Descripción
   - Número de productos asociados
   - Estado (Activa/Inactiva)
   - Acciones: Editar, Eliminar
3. El administrador hace clic en "Agregar categoría"
4. El sistema muestra formulario con campos:
   - Nombre de categoría
   - Slug (URL amigable, se genera automáticamente)
   - Descripción
   - Ícono/imagen de categoría
   - Orden de visualización
   - Categoría padre (opcional, para subcategorías)
   - Estado (Activa/Inactiva)
5. El administrador completa los campos
6. El administrador hace clic en "Guardar"
7. El sistema valida que el nombre no esté duplicado
8. El sistema genera slug automático si no se proporcionó
9. El sistema crea la categoría en la base de datos
10. El sistema muestra mensaje "Categoría creada exitosamente"
11. La categoría aparece en la lista y en la tienda

**Flujos Alternos:**

**FA01 - Editar categoría existente:**
- En el paso 3, el administrador hace clic en "Editar" de una categoría:
  - El sistema muestra formulario con datos actuales
  - El administrador modifica los campos deseados
  - El administrador hace clic en "Actualizar"
  - El sistema valida los cambios
  - El sistema actualiza la categoría
  - El sistema muestra mensaje "Categoría actualizada"
  - Termina el caso de uso

**FA02 - Nombre duplicado:**
- En el paso 7, si el nombre ya existe:
  - El sistema muestra mensaje "Ya existe una categoría con este nombre"
  - El administrador corrige el nombre
  - Retorna al paso 6

**FA03 - Eliminar categoría:**
- En el paso 2, el administrador hace clic en "Eliminar":
  - El sistema verifica si tiene productos asociados
  - Si tiene productos: muestra advertencia "Esta categoría tiene [N] productos. Debes reasignarlos o eliminarlos primero"
  - Si no tiene productos: solicita confirmación
  - El administrador confirma
  - El sistema elimina la categoría
  - El sistema muestra mensaje "Categoría eliminada"
  - Termina el caso de uso

**FA04 - Crear subcategoría:**
- En el paso 4, el administrador selecciona una categoría padre:
  - El sistema marca la nueva categoría como subcategoría
  - La subcategoría se muestra anidada en la lista
  - Continúa en paso 5

**FA05 - Reordenar categorías:**
- En el paso 2, el administrador arrastra y suelta categorías:
  - El sistema actualiza el orden de visualización
  - El nuevo orden se refleja en la tienda
  - Termina el caso de uso

**FA06 - Cancelar operación:**
- En el paso 6, el administrador hace clic en "Cancelar":
  - El sistema cierra el formulario
  - No se guardan cambios
  - Retorna al paso 2

**Postcondiciones:**
- La categoría queda creada, actualizada o eliminada
- Los cambios se reflejan en la tienda
- Se actualiza la estructura de navegación

---

### UC18 - Gestionar marcas

**Actor:** Administrador

**Descripción:** El administrador crea, edita o elimina marcas de electrodomésticos en el sistema.

**Precondiciones:**
- El administrador debe tener sesión iniciada
- El sistema debe estar disponible

**Flujo Principal:**
1. El administrador accede al módulo "Marcas"
2. El sistema muestra lista de marcas existentes con:
   - Logo de la marca
   - Nombre de marca
   - Número de productos asociados
   - Estado (Activa/Inactiva)
   - Acciones: Editar, Eliminar
3. El administrador hace clic en "Agregar marca"
4. El sistema muestra formulario con campos:
   - Nombre de marca
   - Slug (URL amigable)
   - Descripción
   - Logo de marca (imagen)
   - País de origen
   - Sitio web oficial
   - Estado (Activa/Inactiva)
5. El administrador completa los campos
6. El administrador sube el logo de la marca
7. El administrador hace clic en "Guardar"
8. El sistema valida que el nombre no esté duplicado
9. El sistema valida formato del logo
10. El sistema sube el logo al servidor
11. El sistema crea la marca en la base de datos
12. El sistema muestra mensaje "Marca creada exitosamente"
13. La marca aparece en la lista y está disponible para productos

**Flujos Alternos:**

**FA01 - Editar marca existente:**
- En el paso 3, el administrador hace clic en "Editar":
  - El sistema muestra formulario con datos actuales
  - El administrador modifica los campos
  - El administrador hace clic en "Actualizar"
  - El sistema valida y actualiza la marca
  - El sistema muestra mensaje "Marca actualizada"
  - Termina el caso de uso

**FA02 - Nombre duplicado:**
- En el paso 8, si el nombre ya existe:
  - El sistema muestra mensaje "Ya existe esta marca"
  - El administrador corrige el nombre
  - Retorna al paso 7

**FA03 - Eliminar marca:**
- En el paso 2, el administrador hace clic en "Eliminar":
  - El sistema verifica si tiene productos asociados
  - Si tiene productos: muestra advertencia "Esta marca tiene [N] productos. No se puede eliminar"
  - Si no tiene productos: solicita confirmación
  - El administrador confirma
  - El sistema elimina la marca y su logo
  - El sistema muestra mensaje "Marca eliminada"
  - Termina el caso de uso

**FA04 - Logo inválido:**
- En el paso 9, si el logo no cumple requisitos:
  - El sistema muestra mensaje de error
  - El administrador selecciona otro archivo
  - Retorna al paso 6

**FA05 - Cancelar operación:**
- En el paso 7, el administrador hace clic en "Cancelar":
  - El sistema cierra el formulario sin guardar
  - Retorna al paso 2

**Postcondiciones:**
- La marca queda creada, actualizada o eliminada
- Los cambios están disponibles para asignar a productos
- Se mantiene integridad referencial

---

### UC19 - Gestionar stock

**Actor:** Administrador

**Descripción:** El administrador visualiza, actualiza y controla el inventario de productos en el sistema.

**Precondiciones:**
- El administrador debe tener sesión iniciada
- Deben existir productos en el sistema

**Flujo Principal:**
1. El administrador accede al módulo "Gestión de stock"
2. El sistema muestra tabla con todos los productos:
   - SKU
   - Nombre del producto
   - Categoría
   - Stock actual
   - Stock mínimo
   - Estado del stock (En stock, Stock bajo, Agotado)
   - Última actualización
   - Acciones: Actualizar stock
3. El sistema resalta en amarillo productos con stock bajo
4. El sistema resalta en rojo productos agotados
5. El administrador selecciona un producto para actualizar
6. El administrador hace clic en "Actualizar stock"
7. El sistema muestra modal con:
   - Stock actual
   - Campo para "Agregar cantidad" o "Establecer cantidad"
   - Motivo del ajuste (opcional): Compra, Devolución, Corrección, Daño, etc.
   - Notas adicionales
8. El administrador ingresa la nueva cantidad o incremento
9. El administrador selecciona el motivo
10. El administrador hace clic en "Confirmar"
11. El sistema actualiza el stock en la base de datos
12. El sistema registra el movimiento en historial de stock
13. El sistema muestra mensaje "Stock actualizado"
14. El sistema actualiza el estado del producto (disponible/agotado)

**Flujos Alternos:**

**FA01 - Actualización masiva:**
- En el paso 5, el administrador hace clic en "Importar stock":
  - El sistema solicita archivo CSV/Excel con formato: SKU, Cantidad
  - El administrador sube el archivo
  - El sistema valida el formato
  - El sistema valida que todos los SKU existan
  - El sistema muestra preview de cambios
  - El administrador confirma
  - El sistema actualiza todos los stocks
  - El sistema muestra resumen: "X productos actualizados"
  - Termina el caso de uso

**FA02 - Ver historial de movimientos:**
- En el paso 6, el administrador hace clic en "Ver historial":
  - El sistema muestra todos los movimientos de stock del producto
  - El sistema muestra: fecha, tipo de movimiento, cantidad anterior, cantidad nueva, usuario, motivo
  - El administrador puede filtrar por fecha o tipo
  - Retorna al paso 2

**FA03 - Alertas de stock bajo:**
- En el paso 2, el sistema muestra notificación:
  - "Tienes [N] productos con stock bajo"
  - El administrador hace clic en la alerta
  - El sistema filtra y muestra solo productos con stock bajo
  - Continúa en paso 5

**FA04 - Configurar stock mínimo:**
- En el paso 7, el administrador hace clic en "Configurar alerta":
  - El sistema solicita cantidad mínima de stock
  - El administrador ingresa el valor
  - El sistema guarda la configuración
  - El sistema generará alertas cuando el stock baje de ese valor
  - Retorna al paso 7

**FA05 - Cancelar actualización:**
- En el paso 10, el administrador hace clic en "Cancelar":
  - El sistema cierra el modal sin guardar cambios
  - Retorna al paso 2

**FA06 - Exportar reporte de stock:**
- En el paso 2, el administrador hace clic en "Exportar":
  - El sistema genera archivo Excel con todo el inventario
  - El sistema descarga el archivo
  - Termina el caso de uso

**Postcondiciones:**
- El stock se actualiza en el sistema
- Se registra el movimiento en historial
- Se actualiza disponibilidad en la tienda
- Se registran alertas si el stock es bajo

---

### UC20 - Ver pedidos

**Actor:** Administrador

**Descripción:** El administrador visualiza todos los pedidos realizados en el sistema con filtros y búsqueda.

**Precondiciones:**
- El administrador debe tener sesión iniciada
- El sistema debe estar disponible

**Flujo Principal:**
1. El administrador accede al módulo "Pedidos"
2. El sistema muestra lista de todos los pedidos con:
   - Número de pedido
   - Fecha y hora
   - Cliente (nombre)
   - Total
   - Estado (Pendiente, En proceso, En camino, Entregado, Cancelado)
   - Método de pago
   - Acciones: Ver detalle, Actualizar estado
3. El sistema muestra pedidos ordenados por fecha (más reciente primero)
4. El sistema muestra filtros en la parte superior:
   - Por estado
   - Por rango de fechas
   - Por rango de montos
   - Por método de pago
5. El administrador visualiza la lista de pedidos
6. El administrador puede hacer clic en un pedido para ver detalle
7. El sistema muestra página de detalle con:
   - Información del cliente (nombre, correo, teléfono)
   - Dirección de envío
   - Lista de productos (imagen, nombre, cantidad, precio)
   - Subtotal, costo de envío, descuentos, total
   - Método de pago usado
   - Comprobante generado
   - Estado actual
   - Historial de estados (timeline)
   - Notas del cliente (si las hay)
   - Opción de imprimir o exportar PDF
8. El administrador visualiza información completa del pedido

**Flujos Alternos:**

**FA01 - Filtrar pedidos:**
- En el paso 5, el administrador aplica filtros:
  - Selecciona estado: "Pendiente"
  - El sistema actualiza lista mostrando solo pedidos pendientes
  - Continúa en paso 6

**FA02 - Buscar pedido específico:**
- En el paso 2, el administrador ingresa número de pedido en buscador:
  - El sistema busca y muestra el pedido
  - El administrador hace clic para ver detalle
  - Continúa en paso 7

**FA03 - Sin pedidos:**
- En el paso 2, si no hay pedidos:
  - El sistema muestra mensaje "No hay pedidos registrados"
  - Termina el caso de uso

**FA04 - Exportar lista de pedidos:**
- En el paso 5, el administrador hace clic en "Exportar":
  - El sistema solicita rango de fechas
  - El administrador selecciona fechas
  - El sistema genera archivo Excel con todos los pedidos
  - El sistema descarga el archivo
  - Termina el caso de uso

**FA05 - Ver pedidos de un cliente específico:**
- En el paso 7, el administrador hace clic en nombre del cliente:
  - El sistema filtra y muestra todos los pedidos de ese cliente
  - Retorna al paso 2

**FA06 - Agregar nota interna:**
- En el paso 7, el administrador hace clic en "Agregar nota":
  - El sistema muestra campo de texto
  - El administrador escribe nota (no visible para cliente)
  - El sistema guarda la nota con timestamp y usuario
  - Continúa en paso 8

**Postcondiciones:**
- El administrador visualiza los pedidos del sistema
- Se registra la consulta para auditoría

---

### UC21 - Actualizar estado del pedido

**Actor:** Administrador

**Descripción:** El administrador modifica el estado de un pedido a medida que avanza en el proceso de preparación y envío.

**Precondiciones:**
- El administrador debe tener sesión iniciada
- El pedido debe existir en el sistema

**Flujo Principal:**
1. El administrador visualiza el detalle de un pedido (desde UC20)
2. El sistema muestra el estado actual del pedido
3. El administrador hace clic en "Actualizar estado"
4. El sistema muestra modal con estados disponibles:
   - Pendiente → En proceso
   - En proceso → En camino
   - En camino → Entregado
   - Cualquier estado → Cancelado
5. El administrador selecciona el nuevo estado
6. Si el estado es "En camino", el sistema solicita:
   - Empresa de courier
   - Número de guía de rastreo
   - Fecha estimada de entrega
7. Si el estado es "Cancelado", el sistema solicita:
   - Motivo de cancelación
   - Si se procesará reembolso
8. El administrador completa la información requerida
9. El administrador hace clic en "Confirmar"
10. El sistema actualiza el estado en la base de datos
11. El sistema registra el cambio en historial con timestamp y usuario
12. El sistema envía correo automático al cliente notificando el cambio
13. Si es "En camino", el sistema envía el número de rastreo
14. Si es "Entregado", el sistema solicita firma digital o confirmación
15. El sistema muestra mensaje "Estado actualizado"
16. El estado se refleja en el detalle del pedido

**Flujos Alternos:**

**FA01 - Cancelar pedido con reembolso:**
- En el paso 7, el administrador marca "Procesar reembolso":
  - El sistema verifica método de pago original
  - El sistema calcula monto a reembolsar
  - El sistema registra solicitud de reembolso
  - El sistema envía notificación al área de finanzas
  - El sistema marca el pedido como "Cancelado - Reembolso pendiente"
  - Continúa en paso 10

**FA02 - Validación de transición inválida:**
- En el paso 4, si el administrador intenta cambio no permitido:
  - Ejemplo: De "Entregado" a "Pendiente"
  - El sistema muestra mensaje "Transición no permitida"
  - El sistema solo muestra estados válidos
  - Retorna al paso 4

**FA03 - Cancelar actualización:**
- En el paso 9, el administrador hace clic en "Cancelar":
  - El sistema cierra el modal sin guardar cambios
  - Retorna al paso 2

**FA04 - Actualización masiva:**
- En el módulo de pedidos, el administrador selecciona múltiples pedidos:
  - El administrador hace clic en "Actualizar estado de seleccionados"
  - El sistema muestra modal con estado a aplicar
  - El administrador selecciona estado común (ej: "En proceso")
  - El sistema actualiza todos los pedidos seleccionados
  - El sistema envía correos a todos los clientes
  - Termina el caso de uso

**FA05 - Problema con la entrega:**
- En el paso 5, el administrador selecciona "Problema con entrega":
  - El sistema solicita descripción del problema
  - El sistema marca el pedido con alerta
  - El sistema notifica al cliente del problema
  - El sistema solicita nueva fecha estimada
  - Continúa en paso 10

**FA06 - Confirmar entrega:**
- En el paso 14, si el estado es "Entregado":
  - El sistema solicita: nombre de quien recibió, fecha y hora de entrega
  - El administrador completa datos
  - El sistema solicita solicitar reseña al cliente
  - Continúa en paso 15

**Postcondiciones:**
- El estado del pedido se actualiza
- Se notifica al cliente del cambio
- Se registra en historial de estados
- Se actualizan métricas y reportes

---

### UC22 - Generar reportes

**Actor:** Administrador

**Descripción:** El administrador genera reportes estadísticos y analíticos sobre ventas, productos y clientes.

**Precondiciones:**
- El administrador debe tener sesión iniciada
- Debe haber datos en el sistema

**Flujo Principal:**
1. El administrador accede al módulo "Reportes"
2. El sistema muestra menú con tipos de reportes disponibles:
   - Ventas por fecha
   - Ventas por categoría
   - Productos más vendidos
   - Productos menos vendidos
   - Stock crítico
   - Clientes más frecuentes
   - Métodos de pago más usados
   - Resumen de pedidos por estado
   - Ingresos y ganancias
3. El administrador selecciona tipo de reporte: "Ventas por fecha"
4. El sistema muestra formulario de parámetros:
   - Rango de fechas (desde - hasta)
   - Formato de salida (PDF, Excel, CSV)
   - Nivel de detalle (Resumido, Detallado)
5. El administrador selecciona rango de fechas (ej: último mes)
6. El administrador selecciona formato: Excel
7. El administrador hace clic en "Generar reporte"
8. El sistema consulta la base de datos con los parámetros
9. El sistema procesa y agrupa los datos
10. El sistema genera archivo Excel con:
    - Título del reporte
    - Parámetros usados
    - Fecha de generación
    - Tabla con datos:
      * Fecha
      * Número de pedidos
      * Cantidad de productos vendidos
      * Subtotal
      * Descuentos
      * Total de ventas
    - Gráficos (si aplica)
    - Total general y promedios
11. El sistema descarga el archivo
12. El administrador obtiene su reporte

**Flujos Alternos:**

**FA01 - Reporte de ventas por categoría:**
- En el paso 3, el administrador selecciona "Ventas por categoría":
  - El sistema solicita rango de fechas
  - El sistema genera reporte con:
    * Categoría
    * Cantidad de productos vendidos
    * Total en ventas
    * Porcentaje del total
    * Gráfico de torta
  - Continúa en paso 10

**FA02 - Reporte de productos más vendidos:**
- En el paso 3, el administrador selecciona "Productos más vendidos":
  - El sistema solicita rango de fechas y top N productos
  - El sistema genera reporte con:
    * Ranking
    * Nombre de producto
    * Cantidad vendida
    * Total en ventas
    * Gráfico de barras
  - Continúa en paso 10

**FA03 - Reporte de stock crítico:**
- En el paso 3, el administrador selecciona "Stock crítico":
  - El sistema genera reporte en tiempo real con productos:
    * Con stock por debajo del mínimo
    * Agotados
    * Con alta demanda y stock bajo
  - No requiere rango de fechas
  - Continúa en paso 10

**FA04 - Personalizar reporte:**
- En el paso 4, el administrador hace clic en "Opciones avanzadas":
  - El sistema muestra opciones adicionales:
    * Agrupar por (día, semana, mes)
    * Filtrar por categoría específica
    * Filtrar por marca
    * Incluir/excluir productos inactivos
  - El administrador configura opciones
  - Continúa en paso 7

**FA05 - Sin datos para el reporte:**
- En el paso 8, si no hay datos en el rango seleccionado:
  - El sistema muestra mensaje "No hay datos para el período seleccionado"
  - El sistema sugiere ampliar el rango de fechas
  - Retorna al paso 4

**FA06 - Programar reporte automático:**
- En el paso 7, el administrador hace clic en "Programar reporte":
  - El sistema solicita frecuencia (diario, semanal, mensual)
  - El sistema solicita correos destinatarios
  - El sistema guarda la programación
  - El sistema enviará el reporte automáticamente
  - Termina el caso de uso

**FA07 - Ver reporte en pantalla:**
- En el paso 6, el administrador selecciona "Ver en pantalla":
  - El sistema genera y muestra el reporte en la interfaz web
  - El administrador puede interactuar con gráficos
  - El administrador puede exportar después si lo desea
  - Continúa en paso 12

**Postcondiciones:**
- El administrador obtiene el reporte solicitado
- Se registra la generación del reporte en logs
- Los datos se presentan de forma clara y analítica

---

### UC23 - Gestionar usuarios

**Actor:** Administrador

**Descripción:** El administrador visualiza, crea, edita y gestiona las cuentas de usuarios del sistema (clientes y otros administradores).

**Precondiciones:**
- El administrador debe tener sesión iniciada
- El administrador debe tener permisos de gestión de usuarios

**Flujo Principal:**
1. El administrador accede al módulo "Usuarios"
2. El sistema muestra lista de usuarios con:
   - Nombre completo
   - Correo electrónico
   - Rol (Cliente, Administrador)
   - Fecha de registro
   - Estado (Activo, Inactivo, Bloqueado)
   - Último acceso
   - Acciones: Ver, Editar, Bloquear/Desbloquear, Eliminar
3. El sistema muestra filtros:
   - Por rol
   - Por estado
   - Por rango de fechas de registro
4. El administrador puede buscar usuarios por nombre o correo
5. El administrador hace clic en "Ver" de un usuario
6. El sistema muestra detalle del usuario:
   - Información personal completa
   - Historial de pedidos (si es cliente)
   - Total gastado (si es cliente)
   - Número de pedidos
   - Direcciones registradas
   - Actividad reciente
   - Historial de sesiones
7. El administrador visualiza la información del usuario

**Flujos Alternos:**

**FA01 - Crear nuevo administrador:**
- En el paso 2, el administrador hace clic en "Crear administrador":
  - El sistema muestra formulario con: nombre, apellido, correo, contraseña temporal, permisos
  - El administrador completa los campos
  - El sistema valida que el correo no exista
  - El sistema crea la cuenta con rol Administrador
  - El sistema envía correo con credenciales temporales
  - El sistema solicita cambio de contraseña en primer inicio
  - Termina el caso de uso

**FA02 - Editar usuario:**
- En el paso 5, el administrador hace clic en "Editar":
  - El sistema muestra formulario con datos actuales
  - El administrador modifica: nombre, correo, teléfono, estado
  - El administrador hace clic en "Actualizar"
  - El sistema valida y guarda cambios
  - El sistema muestra mensaje "Usuario actualizado"
  - Termina el caso de uso

**FA03 - Bloquear usuario:**
- En el paso 2, el administrador hace clic en "Bloquear":
  - El sistema solicita motivo del bloqueo
  - El administrador ingresa motivo
  - El sistema actualiza estado a "Bloqueado"
  - El sistema cierra todas las sesiones activas del usuario
  - El sistema envía correo notificando el bloqueo
  - El usuario no podrá iniciar sesión
  - El sistema muestra mensaje "Usuario bloqueado"
  - Termina el caso de uso

**FA04 - Desbloquear usuario:**
- En el paso 2, el administrador hace clic en "Desbloquear" de un usuario bloqueado:
  - El sistema actualiza estado a "Activo"
  - El sistema envía correo notificando la reactivación
  - El usuario puede volver a iniciar sesión
  - El sistema muestra mensaje "Usuario desbloqueado"
  - Termina el caso de uso

**FA05 - Resetear contraseña:**
- En el paso 6, el administrador hace clic en "Resetear contraseña":
  - El sistema genera contraseña temporal
  - El sistema actualiza la contraseña
  - El sistema envía correo al usuario con nueva contraseña
  - El sistema marca "Debe cambiar contraseña en próximo inicio"
  - El sistema muestra mensaje "Contraseña reseteada"
  - Termina el caso de uso

**FA06 - Eliminar usuario:**
- En el paso 2, el administrador hace clic en "Eliminar":
  - El sistema verifica si el usuario tiene pedidos
  - Si tiene pedidos: muestra advertencia "Este usuario tiene pedidos. Solo puede desactivarse"
  - Si no tiene pedidos: solicita confirmación
  - El administrador confirma escribiendo "ELIMINAR"
  - El sistema elimina permanentemente la cuenta
  - El sistema muestra mensaje "Usuario eliminado"
  - Termina el caso de uso

**FA07 - Exportar lista de usuarios:**
- En el paso 2, el administrador hace clic en "Exportar":
  - El sistema genera archivo Excel con todos los usuarios
  - El sistema descarga el archivo
  - Termina el caso de uso

**FA08 - Ver actividad del usuario:**
- En el paso 6, el administrador hace clic en "Ver actividad":
  - El sistema muestra log de acciones:
    * Inicios de sesión
    * Productos visualizados
    * Compras realizadas
    * Cambios en perfil
  - El administrador puede filtrar por fecha
  - Retorna al paso 6

**Postcondiciones:**
- Los usuarios quedan gestionados según la acción realizada
- Se mantiene integridad de datos
- Se registran todas las acciones en logs de auditoría
- Se notifica a usuarios cuando corresponde

---

## RESUMEN

Este sistema cuenta con **23 casos de uso detallados** que cubren todas las funcionalidades requeridas para un e-commerce profesional de electrodomésticos:

### Cliente (12 casos de uso):
- Gestión de cuenta (registro, login, perfil)
- Exploración y búsqueda de productos
- Proceso de compra completo
- Seguimiento y gestión de pedidos

### Administrador (11 casos de uso):
- Gestión completa de catálogo (productos, categorías, marcas)
- Control de inventario
- Administración de pedidos
- Generación de reportes analíticos
- Gestión de usuarios y seguridad

Cada caso de uso incluye:
- ✅ Actor claramente definido
- ✅ Descripción de la finalidad
- ✅ Precondiciones necesarias
- ✅ Flujo principal detallado paso a paso
- ✅ Múltiples flujos alternos para casos especiales
- ✅ Postcondiciones que definen el resultado

Estos casos de uso servirán como base para el desarrollo de toda la aplicación.
