package controller;

import dao.UsuarioDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.Usuario;

import java.io.IOException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    /*
    *   Busca el usuario, comprueba la contraseña, crea la sesión,
    *   guarda el usuario conectado, redirige.
    */

    private UsuarioDAO usuarioDAO;

    @Override
    public void init() {
        usuarioDAO = new UsuarioDAO();
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        Usuario usuario = usuarioDAO.buscarPorEmail(email);

        if (usuario == null) {

            request.setAttribute("error",
                    "Usuario o contraseña incorrectos");

            request.getRequestDispatcher("login.jsp")
                    .forward(request, response);

            return;
        }

        if (!usuario.getPassword_hash().equals(password)) {

            request.setAttribute("error",
                    "Usuario o contraseña incorrectos");

            request.getRequestDispatcher("login.jsp")
                    .forward(request, response);

            return;
        }

        HttpSession session = request.getSession();

        session.setAttribute("usuario", usuario);

        response.sendRedirect("index.jsp");
    }
}