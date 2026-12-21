<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="model.Usuario" %>


<%
    //Para evitar que un cliente pueda acceder al perfil del administrador.
    Usuario usuario = (Usuario) session.getAttribute("usuario");

    // Si no ha iniciado sesión, lo mando al login
    if (usuario == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    // Si es administrador, va al panel de administración
    if ("ADMIN".equals(String.valueOf(usuario.getRol()))) {
        response.sendRedirect("admin");
        return;
    }
%>

<!DOCTYPE html>
<html lang="es">

<head>

    <meta charset="UTF-8">

    <title>Mi cuenta - RoseMary</title>

    <link rel="stylesheet" href="css/perfil.css">

</head>

<body>

<header>

    <div class="barra-superior">
        <p>Que sigan floreciendo las cosas bonitas.</p>
    </div>

    <nav class="navbar">

        <div class="menu-izquierda">
            <a href="catalogo">Catálogo</a>
            <a href="#">Crea tu ramo</a>
        </div>

        <div class="logo">
            <a href="index.jsp">
                <img src="imagenes/logo.png" alt="Logo RoseMary">
            </a>
        </div>

        <div class="menu-derecha">
            <details class="contacto">
                <summary>Contacto</summary>

                <div class="contacto-desplegable">
                    <p class="contacto-titulo">Contacta con nosotros</p>

                    <p>📞 Teléfono</p>
                    <a href="tel:612345678">612 345 678</a>

                    <p>🌸 Síguenos</p>
                    <a href="#">Instagram</a>
                    <a href="#">TikTok</a>
                    <a href="#">Facebook</a>
                </div>
            </details>
        </div>

    </nav>

</header>

<main class="perfil-container">

    <div class="tarjeta-perfil">

        <h1>Mi cuenta</h1>

        <p class="bienvenida">
            Hola, <strong><%= usuario.getNombre() %></strong>
        </p>

        <p class="correo">
            <%= usuario.getEmail() %>
        </p>

        <div class="acciones">

            <a href="index.jsp" class="btn-verde">
                Volver al inicio
            </a>

            <a href="logout" class="btn-verde">
                Cerrar sesión
            </a>

            <form action="eliminarCuenta" method="post"
                  onsubmit="return confirm('¿Estás seguro/a de que quieres dar de baja tu cuenta? Esta acción no se puede deshacer.');">

                <button type="submit" class="btn-rojo">
                    Darme de baja
                </button>

            </form>

        </div>

    </div>

</main>

</body>

</html>