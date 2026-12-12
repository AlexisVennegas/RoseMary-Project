package util;

import dao.UsuarioDAO;
import model.Usuario;

public class AuthServices {


    // FUNCION DE CUANDO SE REGISTRA UN USUARIO CON SUS NUEVOS DATOS Y SE CMPRUEBA QUE LA CONTRASEÑA ESTE BIEN
    // se elige un minimo de 8 y un maximo de 20 se puede cambiar
    private static final int MIN_PASS = 8;

    private static final int MAX_PASS = 20;

    public Usuario registrar(String nombre, String email, String pass, String pass2)
            throws ValidacionException {

        nombre = nombre == null ? "" : nombre.trim();
        email  = email  == null ? "" : email.trim().toLowerCase();
        UsuarioDAO usuarioDao = new UsuarioDAO();

        if (nombre.isEmpty() || nombre.length() > 100)
            throw new ValidacionException("Escribe tu nombre (máximo 100 caracteres)");
        if (pass == null || pass.length() < MIN_PASS)
            throw new ValidacionException("La contraseña debe tener al menos " + MIN_PASS + " caracteres");
        if (pass.length() > MAX_PASS)
            throw new ValidacionException("La contraseña no puede pasar de " + MAX_PASS + " caracteres");
        if (!pass.equals(pass2))
            throw new ValidacionException("Las contraseñas no coinciden");

        if (usuarioDao.buscarPorEmail(email) != null) throw new ValidacionException("Ya existe una cuenta con ese correo");

        // El rol siempre lo decide el servidor: nunca se lee del formulario.
        Usuario nuevo = new Usuario(nombre, email, PasswordUtil.hash(pass), "CLIENTE");
        System.out.println(">>> HASH QUE SE VA A GUARDAR: " + nuevo.getPasswordHash());
        usuarioDao.guardarUsuario(nuevo);
        return nuevo;
    }
    public Usuario autenticar(String email, String pass) {

        if (email == null || pass == null) {
            return null;
        }

        UsuarioDAO usuarioDao = new UsuarioDAO();
        Usuario usuario = usuarioDao.buscarPorEmail(email.trim().toLowerCase());

        if (usuario == null) {
            return null;
        }

        boolean correcta = PasswordUtil.verificar(pass, usuario.getPasswordHash());

        if (correcta) {
            return usuario;
        }
        return null;
    }
}
