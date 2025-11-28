<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<title>Iniciar Sesión - Dulcería Miguelito</title>

<link href="css/dulceria1.css" rel="stylesheet">

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
</head>
<body>

<main class="container">

    <!-- HEADER IGUAL AL INDEX -->
    <header class="hero">
        <h1>Dulcería Miguelito</h1>
        <h2>Los mejores dulces del Sur 🍬✨</h2>
    </header>

    <!-- MENÚ IGUAL AL INDEX -->
    <nav class="text-center mb-4">
        <a href="index.jsp">Home</a>
    </nav>

    <!-- CONTENIDO EN COLUMNA IGUAL AL INDEX -->
    <div class="row justify-content-center">

        <div class="col-lg-5">
            <div class="login-card">

                <% if(request.getParameter("error") != null) { %>
                    <div class="alert alert-danger">
                        <%= request.getParameter("error") %>
                    </div>
                <% } %>

                <h3>Ingreso al Sistema</h3>

                <form action="validarLogin.jsp" method="post">

                    <label class="form-label">Usuario:</label>
                    <input type="text" name="usuario" class="form-control" required>

                    <label class="form-label mt-3">Clave:</label>
                    <input type="password" name="clave" class="form-control" required>

                    <div class="mt-4 text-center">
                        <button type="submit" class="btn-pink">Ingresar</button>
                        <button type="reset" class="btn-clear">Limpiar</button>
                    </div>

                </form>

                <div class="text-center mt-3">
                    <a href="registro.jsp" style="color: var(--texto-rosado); font-weight: bold;">
                        ¿No tienes cuenta? Regístrate
                    </a>
                </div>

            </div>
        </div>

        <div class="col-lg-4">
            <div class="aside-card text-center">
                <h5 style="color: var(--texto-morado);">Desarrollador</h5>
                <a href="https://github.com/Katsuro03" target="_blank">
                    <img src="iconos/GitHub_f.png" width="180" style="border-radius: 15px; border: 4px solid var(--pastel-lila);">
                </a>
            </div>
        </div>

    </div>

    <!-- FOOTER IDENTICO -->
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
