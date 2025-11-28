<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="Dulcería Miguelito - Los mejores dulces del Sur">
    <title>Contactos - Dulcería Miguelito</title>

    <!-- MISMO CSS DEL INDEX -->
    <link href="css/dulceria.css" rel="stylesheet" type="text/css"/>

    <!-- Model Viewer -->
    <script type="module" src="https://ajax.googleapis.com/ajax/libs/model-viewer/4.0.0/model-viewer.min.js"></script>
</head>

<body>
    <main>

        <!-- HEADER -->
        <header>
            <h1>🍬 Dulcería Miguelito</h1>
            <h2 class="destacado">Los mejores dulces del Sur - 5 años endulzando tu vida</h2>
        </header>

        <!-- NAV -->
    <nav class="text-center mb-4">
        <a href="login.jsp">Login</a>
        <a href="productos.jsp">Nuestros Productos</a>
        <a href="servicios.jsp">Servicios</a>
        <a href="contactos.jsp">Conctactanos</a>
    </nav>
        <!-- CONTENIDO CON TARJETAS MODERNAS -->
        <div class="grid-modern">

            <!-- TARJETA 1: Mensaje principal -->
            <div class="card pastel">
                <h3>📨 ¡Estamos aquí para ayudarte!</h3>
                <p>En <strong>Dulcería Miguelito</strong> queremos estar siempre cerca de ti.  
                Si deseas realizar un pedido, tienes una consulta o simplemente quieres saber más sobre nosotros, 
                puedes contactarnos a través de los siguientes medios:</p>
            </div>

            <!-- TARJETA 2: Información de contacto -->
            <div class="card pastel">
                <h3>📞 Información de Contacto</h3>
                <ul class="lista-contacto">
                    <li>📍 <strong>Dirección:</strong> Av. de los Dulces 123, Sur de la Ciudad</li>
                    <li>📞 <strong>Teléfono:</strong> (09) 1234-5678</li>
                    <li>✉️ <strong>Correo:</strong> 
                        <a href="mailto:info@dulceriamiguelito.com">info@dulceriamiguelito.com</a>
                    </li>
                </ul>
            </div>

            <!-- TARJETA 3: Modelo 3D -->
            <div class="card pastel center">
                <h3>🐱 Nuestra mascota</h3>
                <model-viewer
                    src="3D/cat.glb"
                    alt="Gato saludando"
                    camera-controls
                    autoplay
                    animation-name="Wave"
                    shadow-intensity="1"
                    scale="0.6 0.6 0.6">
                </model-viewer>
            </div>

        </div>

        <!-- FOOTER -->
        <footer>
            <ul>
                <li><a href="https://www.facebook.com/carlos.pilatuna.19" target="_blank">📘 Facebook</a></li>
                <li><a href="https://www.instagram.com/carlos_.p03" target="_blank">📷 Instagram</a></li>
                <li><a href="https://x.com/CarlosPilatua3" target="_blank">🐦 Twitter</a></li>
            </ul>
        </footer>

    </main>
</body>
</html>
