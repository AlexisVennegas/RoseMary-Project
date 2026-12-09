package controller;

import dao.UsuarioDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.Usuario;

import java.io.IOException;

@WebServlet("/registro")
public class RegistroServlet extends HttpServlet {

    private UsuarioDAO usuarioDAO;

    @Override
    public void init() {
        usuarioDAO = new UsuarioDAO();
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String nombre = request.getParameter("nombre");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        Usuario usuarioExistente = usuarioDAO.buscarPorEmail(email);

        if (usuarioExistente != null) {

            request.setAttribute("error",
                    "Ya existe una cuenta con ese email");

            request.getRequestDispatcher("registro.jsp")
                    .forward(request, response);

            return;
        }

        Usuario usuario = new Usuario(
                nombre,
                email,
                password,
                "CLIENTE"
        );

        usuarioDAO.guardarUsuario(usuario);

        response.sendRedirect("login.jsp");
    }
}