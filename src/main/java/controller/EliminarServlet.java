package controller;

import dao.UsuarioDAO;
import model.Usuario;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/eliminarCuenta")
public class EliminarServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        Usuario usuario =
                (Usuario) session.getAttribute("usuario");

        if (usuario != null) {

            UsuarioDAO usuarioDAO = new UsuarioDAO();

            usuarioDAO.eliminarUsuario(usuario);

            session.invalidate();
        }

        response.sendRedirect("index.jsp");
    }
}