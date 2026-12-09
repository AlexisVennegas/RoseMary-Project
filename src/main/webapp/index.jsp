<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="model.Usuario" %>

<%
    Usuario usuario = (Usuario) session.getAttribute("usuario");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Inicio - RoseMary</title>
</head>
<body>

<h1>Bienvenido a RoseMary</h1>

<%
    if (usuario != null) {
%>

    <p>Usuario conectado: <%= usuario.getNombre() %></p>

    <a href="logout">Cerrar sesión</a>

<%
    } else {
%>

    <p>No has iniciado sesión.</p>

    <a href="login.jsp">Iniciar sesión</a>

<%
    }
%>

</body>
</html>