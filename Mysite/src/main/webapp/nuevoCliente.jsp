<%@ page import="com.productos.seguridad.Usuario" %>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Registro de Cliente - Dulcería Miguelito</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="css/estilos2.css" rel="stylesheet" type="text/css"/>
</head>
<body class="d-flex justify-content-center align-items-center vh-100" style="background-color:#FFDDEE;">

<%
    // --- Recibir parámetros del formulario ---
    String nombre = request.getParameter("txtNombre");
    String cedula = request.getParameter("txtCedula");
    String estadoCivil = request.getParameter("cmbEstado");
    String residencia = request.getParameter("rdResidencia");
    String fechaNacimiento = request.getParameter("mFecha");
    String colorFavorito = request.getParameter("cColor");
    String correo = request.getParameter("txtCorreo");
    String clave = request.getParameter("txtClave");

    // --- Crear objeto Usuario ---
    Usuario nuevo = new Usuario();
    nuevo.setNombre(nombre);
    nuevo.setCedula(cedula);
    nuevo.setEstado(Integer.parseInt(estadoCivil));
    nuevo.setCorreo(correo);
    nuevo.setClave(clave);

    // --- Registrar en la base de datos ---
    String resultado = nuevo.ingresarCliente();
%>

<div class="card shadow-lg p-4 text-center" style="max-width: 500px; background-color:#FFF8F0; border-radius: 20px;">
    <h2 class="mb-3" style="color:#6B4C9A;">🍬 Dulcería Miguelito</h2>

    <%
        if (resultado.contains("correcta")) {
    %>
        <h4 class="text-success">¡Registro exitoso!</h4>
        <p>Gracias por unirte, <strong><%= nombre %></strong></p>

        <div class="text-start mt-3 mb-4">
            <p><strong>Cédula:</strong> <%= cedula %></p>
            <p><strong>Estado Civil:</strong> <%= estadoCivil %></p>
            <p><strong>Residencia:</strong> <%= residencia %></p>
            <p><strong>Fecha de Nacimiento:</strong> <%= fechaNacimiento %></p>
            <p><strong>Color Favorito:</strong> <span style="color:<%= colorFavorito %>"><%= colorFavorito %></span></p>
            <p><strong>Correo:</strong> <%= correo %></p>
        </div>

        <div class="alert alert-info">
            Serás redirigido a la página de inicio de sesión en <strong>3 segundos...</strong>
        </div>

        <a href="login.jsp" class="btn btn-success">Ir ahora al Login</a>

        <!-- Redirección automática después de 3 segundos -->
        <script>
            setTimeout(() => { window.location.href = "login.jsp"; }, 3000);
        </script>

    <%
        } else {
    %>
        <h4 class="text-danger">❌ Error en el registro</h4>
        <p><%= resultado %></p>
        <a href="registro.jsp" class="btn btn-warning">Volver a intentar</a>
    <%
        }
    %>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
