<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="model.Usuario" %>

<%
    Usuario usuario = (Usuario) session.getAttribute("usuario");
%>

<!DOCTYPE html>
<html lang="es">

<head>

    <meta charset="UTF-8">

    <title>Login - RoseMary</title>

    <link rel="stylesheet" href="css/login.css">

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
                    <a href="tel:612345678">+34 612 345 678</a>

                    <p>🌸 Síguenos</p>
                    <a href="#">Instagram</a>
                    <a href="#">TikTok</a>
                    <a href="#">Facebook</a>
                </div>
            </details>

            <a href="#" class="btn-cesta">Cesta</a>

            <% if (usuario != null) { %>

                <a href="logout" class="btn-login">
                    <img src="imagenes/rosa_para_login.png" alt="Perfil">
                </a>

            <% } else { %>

                <a href="login.jsp" class="btn-login">
                    <img src="imagenes/rosa_para_login.png" alt="Login">
                </a>

            <% } %>

        </div>

    </nav>

</header>

<main class="login-container">

    <div class="contenido-login">

        <h1>Iniciar sesión</h1>

        <p id="frase_introductoria">
            Accede a tu cuenta para gestionar tus pedidos
            y descubrir nuevas flores.
        </p>

        <section class="formulario-login">

            <form action="login" method="post">

                <label>Email</label>

                <input
                        type="email"
                        name="email"
                        required>

                <label>Contraseña</label>

                <input
                        type="password"
                        name="password"
                        required>

                <!-- Mensaje de error si el inicio de sesión falla -->

                <% if (request.getAttribute("error") != null) { %>

                    <p class="mensaje-error">
                        <%= request.getAttribute("error") %>
                    </p>

                <% } %>

                <button type="submit">
                    Iniciar sesión
                </button>

                <p class="texto-login">

                    ¿No tienes cuenta?

                    <a href="registro.jsp">
                        Regístrate aquí
                    </a>

                </p>

            </form>

        </section>

    </div>

</main>

</body>

</html>