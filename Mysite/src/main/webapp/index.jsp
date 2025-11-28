<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<title>Dulcería Miguelito</title>

<link href="css/dulceria1.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>

</head>
<body>

<main class="container">

    <header class="hero">
        <h1>Dulcería Miguelito</h1>
        <h2>Los mejores dulces del Sur 🍬✨</h2>
    </header>

    <nav class="text-center mb-4">
        <a href="login.jsp">Login</a>
        <a href="productos.jsp">Nuestros Productos</a>
        <a href="servicios.jsp">Servicios</a>
        <a href="contactos.jsp">Conctactanos</a>
    </nav>

    <div class="row mt-4">

        <div class="col-lg-8">
            <div class="section-card">
                <h3 class="mb-3">Nuestra misión</h3>
                <p>
                    Tenemos 5 años entregando dulces de la mejor calidad. 
                    Trabajamos con pasión y dedicación para endulzar tus días.
                </p>

                <div id="carouselExampleAutoplaying" class="carousel slide mt-4" data-bs-ride="carousel">
                    <div class="carousel-inner shadow-lg">
                        <div class="carousel-item active">
                            <img src="imagenes/site.png" class="d-block w-100" height="420" alt="Dulcería 1">
                        </div>
                        <div class="carousel-item">
                            <img src="imagenes/site2.png" class="d-block w-100" height="420" alt="Dulcería 2">
                        </div>
                        <div class="carousel-item">
                            <img src="imagenes/site3.png" class="d-block w-100" height="420" alt="Dulcería 3">
                        </div>
                    </div>
                </div>
            </div>

            <div class="section-card">
                <h4>Ubicación</h4>
                <iframe src="https://www.google.com/maps/d/u/0/embed?mid=1g8njVQNccQIefhngH3GSSXeblVeZqTc&ehbc=2E312F"
                    width="100%" height="380" 
                    style="border-radius: 15px; border: 5px solid var(--pastel-azul);"
                    title="Ubicación de Dulcería Miguelito">
                </iframe>
            </div>
        </div>

        <div class="col-lg-4">
            <div class="aside-card">
                <h5>Desarrollador</h5>
                <a href="https://github.com/Katsuro03" target="_blank">
                    <img src="iconos/GitHub_f.png" alt="GitHub">
                </a>
                <p class="mt-3">Ver más información del desarrollador</p>
            </div>
        </div>

    </div>

    <footer class="mt-5">
        <ul class="d-flex justify-content-center gap-4 list-unstyled">
            <li><a href="https://www.facebook.com/carlos.pilatuna.19" target="_blank">Facebook</a></li>
            <li><a href="https://www.instagram.com/carlos_.p03" target="_blank">Instagram</a></li>
            <li><a href="https://x.com/CarlosPilatua3" target="_blank">Twitter</a></li>
        </ul>
        <p>&copy; 2025 Carlos Pilatuña</p>
    </footer>

</main>
</body>
</html>