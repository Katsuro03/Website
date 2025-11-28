<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" session="true"%>
<%
    HttpSession sesion = request.getSession(false);
    if (sesion != null) {
        sesion.invalidate(); 
    }
%>
<jsp:forward page="login.jsp">
    <jsp:param name="error" value="Sesión cerrada correctamente."/>
</jsp:forward>
