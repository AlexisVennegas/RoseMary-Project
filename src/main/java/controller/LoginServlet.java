package controller;

import dao.CarritoDAO;
import dao.FlorDAO;
import dao.UsuarioDAO;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import model.CarritoFlor;
import model.Flor;
import model.Usuario;
import util.AuthServices;

import java.io.IOException;
import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    /*
    *   Busca el usuario, comprueba la contraseña, crea la sesión,
    *   guarda el usuario conectado, redirige.
    */


    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");



        AuthServices auth = new AuthServices();
        Usuario usuario = auth.autenticar(email, password);

        if (usuario == null) {
            // Si el correo o la contraseña no coinciden, muestro un error
            request.setAttribute("error", "El correo electrónico o la contraseña no son correctos.");

            request.getRequestDispatcher("login.jsp").forward(request, response);
            return;
        }

        HttpSession session = request.getSession();
        session.setAttribute("usuario", usuario);

        response.sendRedirect("inicio");
    }
}