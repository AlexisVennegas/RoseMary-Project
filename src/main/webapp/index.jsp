<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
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
 <style>
        body { font-family: sans-serif; margin: 20px; }
        .contenedor { display: flex; gap: 30px; align-items: flex-start; }
        main { flex: 2; }
        aside { flex: 1; border: 1px solid #ccc; border-radius: 8px; padding: 12px; }
        table { border-collapse: collapse; width: 100%; }
        th, td { border-bottom: 1px solid #ddd; padding: 6px; text-align: left; }
        input[type=number] { width: 60px; }
    </style>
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

<div class="contenedor">

    <!-- ===== LISTA DE FLORES ===== -->
    <main>
        <h2>Flores</h2>
        <table>
            <tr>
                <th>Nombre</th>
                <th>Precio</th>
                <th>Stock</th>
                <th>Añadir</th>
            </tr>
            <c:forEach var="f" items="${flores}">
                <tr>
                    <td><c:out value="${f.nombre}"/></td>
                    <td><fmt:formatNumber value="${f.precio}" minFractionDigits="2" maxFractionDigits="2"/> €</td>
                    <td><c:out value="${f.stock}"/></td>
                    <td>
                        <c:if test="${not empty sessionScope.usuario}">
                            <form action="carrito" method="post">
                                <input type="hidden" name="accion" value="agregar">
                                <input type="hidden" name="idFlor" value="${f.id}">
                                <input type="number" name="cantidad" value="1" min="1" max="99">
                                <button type="submit">Añadir</button>
                            </form>
                        </c:if>
                    </td>
                </tr>
            </c:forEach>
        </table>
    </main>

    <!-- ===== CARRITO DEL USUARIO ===== -->
    <aside>
        <h2>Tu carrito</h2>

        <c:choose>
            <c:when test="${empty sessionScope.usuario}">
                <p>Inicia sesión para usar el carrito.</p>
            </c:when>

            <c:when test="${empty lineas}">
                <p>Tu carrito está vacío.</p>
            </c:when>

            <c:otherwise>
                <table>
                    <tr>
                        <th>Flor</th>
                        <th>Cant.</th>
                        <th>Subtotal</th>
                        <th></th>
                    </tr>
                    <c:forEach var="l" items="${lineas}">
                        <tr>
                            <td><c:out value="${l.flor.nombre}"/></td>
                            <td>
                                <form action="carrito" method="post">
                                    <input type="hidden" name="accion" value="actualizar">
                                    <input type="hidden" name="idLinea" value="${l.id}">
                                    <input type="number" name="cantidad" value="${l.cantidad}" min="1" max="99">
                                    <button type="submit">OK</button>
                                </form>
                            </td>
                            <td><fmt:formatNumber value="${l.flor.precio * l.cantidad}" minFractionDigits="2" maxFractionDigits="2"/> €</td>
                            <td>
                                <form action="carrito" method="post">
                                    <input type="hidden" name="accion" value="eliminar">
                                    <input type="hidden" name="idLinea" value="${l.id}">
                                    <button type="submit">Quitar</button>
                                </form>
                            </td>
                        </tr>
                    </c:forEach>
                </table>
                <p><strong>Total:
                    <fmt:formatNumber value="${total}" minFractionDigits="2" maxFractionDigits="2"/> €</strong></p>
            </c:otherwise>
        </c:choose>
    </aside>

</div>

</body>
</html>