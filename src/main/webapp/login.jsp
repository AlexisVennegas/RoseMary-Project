<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Login - RoseMary</title>
</head>
<body>

<h1>Iniciar Sesión</h1>

<form action="login" method="post">

    <label>Email:</label>
    <input type="email" name="email" value="alexis5@gmail.com" required>

    <br><br>

    <label>Contraseña:</label>
    <input type="password" name="password" value="123456789" required>

    <br><br>

    <button type="submit">
        Iniciar sesión
    </button>

</form>

<p>
    ¿No tienes cuenta?
    <a href="registro.jsp">Regístrate aquí</a>
</p>

</body>
</html>