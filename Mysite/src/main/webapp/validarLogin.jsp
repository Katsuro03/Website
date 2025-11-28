<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" session="true" import="com.productos.seguridad.*, java.util.Date" %>

<%
Usuario usuario = new Usuario();

String nlogin = request.getParameter("usuario");
String nclave = request.getParameter("clave");

HttpSession sesion = request.getSession(); // Se crea la sesión

boolean respuesta = usuario.verificarUsuario(nlogin, nclave);

if (respuesta) {
    sesion.setAttribute("usuario", usuario.getNombre());
    sesion.setAttribute("perfil", usuario.getPerfil());

    response.sendRedirect("menu.jsp");
    return; // ✅ Detiene la ejecución
} else {
    request.setAttribute("error", "Datos incorrectos.<br/>Vuelva a intentarlo.");
    RequestDispatcher rd = request.getRequestDispatcher("login.jsp");
    rd.forward(request, response);
    return;
}
%>