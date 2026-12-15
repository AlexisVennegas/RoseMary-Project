package controller;

import java.io.IOException;

import dao.CarritoDAO;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import model.Usuario;

@WebServlet("/carrito")
public class CarritoServlet extends HttpServlet {

    private final CarritoDAO carritoDAO = new CarritoDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // sin sesion no hay carrito
        HttpSession session = request.getSession(false);
        Usuario usuario = null;
        if (session != null) {
            usuario = (Usuario) session.getAttribute("usuario");
        }
        if (usuario == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String accion = request.getParameter("accion");

        try {
            if ("agregar".equals(accion)) {
                Long idFlor = Long.parseLong(request.getParameter("idFlor"));
                int cantidad = Integer.parseInt(request.getParameter("cantidad"));
                if (cantidad >= 1 && cantidad <= 99) {
                    carritoDAO.agregarFlor(usuario.getId(), idFlor, cantidad);
                }

            } else if ("actualizar".equals(accion)) {
                Long idLinea = Long.parseLong(request.getParameter("idLinea"));
                int cantidad = Integer.parseInt(request.getParameter("cantidad"));
                if (cantidad >= 1 && cantidad <= 99) {
                    carritoDAO.cambiarCantidad(usuario.getId(), idLinea, cantidad);
                }

            } else if ("eliminar".equals(accion)) {
                Long idLinea = Long.parseLong(request.getParameter("idLinea"));
                carritoDAO.eliminarLinea(usuario.getId(), idLinea);
            }

        } catch (NumberFormatException e) {
            // llegaron datos que no son numeros: se ignoran
        }

        response.sendRedirect("inicio");
    }
}