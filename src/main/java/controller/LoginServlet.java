package controller;

import dao.UsuarioDAO;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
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