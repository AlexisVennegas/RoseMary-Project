package util;


import org.mindrot.jbcrypt.BCrypt;


public final class PasswordUtil {

    private static final int COSTE = 12;

    private PasswordUtil() { }

    public static String hash(String contrasenaPlana) {
        return BCrypt.hashpw(contrasenaPlana, BCrypt.gensalt(COSTE));
    }


    public static boolean verificar(String contrasenaPlana, String hashGuardado) {
        if (contrasenaPlana == null || hashGuardado == null) return false;
        try {
            return BCrypt.checkpw(contrasenaPlana, hashGuardado);
        } catch (IllegalArgumentException e) {   // hash con formato inválido
            return false;
        }
    }



}
