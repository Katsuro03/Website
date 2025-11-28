<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" session="true" import="com.productos.seguridad.*" %>

<%
    HttpSession sesion = request.getSession(false);
    if (sesion == null || sesion.getAttribute("usuario") == null) {
%>
<jsp:forward page="login.jsp">
    <jsp:param name="error" value="Debe iniciar sesión para acceder al sistema."/>
</jsp:forward>
<%
        return;
    }

    String usuario = (String) sesion.getAttribute("usuario");
    Integer perfil = (Integer) sesion.getAttribute("perfil");

    Pagina pag = new Pagina();
    String menu = pag.mostrarMenu(perfil);
%>

<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<title>Menú - Dulcería Miguelito</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<link href="css/dulceria2.css" rel="stylesheet">



</head>
<body>

<div class="container">

    <div class="card-pastel">

        <h1 class="text-center mb-3">🍬 Bienvenido, <%= usuario %></h1>
        <h5 class="text-center mb-4">Perfil de usuario: <%= perfil %></h5>

        <div class="menu-box mb-4">
            <%= menu %>
        </div>

        <div class="text-center">
            <form action="cerrarSesion.jsp" method="post">
                <button type="submit" class="btn btn-pastel">
                    🚪 Cerrar sesión
                </button>
            </form>
        </div>

    </div>

</div>

</body>
</html>
