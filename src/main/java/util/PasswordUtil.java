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
    public static void main(String[] args) {
        if (args.length > 0) {
            for (String a : args) System.out.println(a + "  ->  " + hash(a));
            return;
        }
        String h = hash("Secreta123");
        System.out.println("Hash:            " + h);
        System.out.println("Longitud:        " + h.length() + " (debe ser 60)");
        System.out.println("Contraseña buena: " + verificar("Secreta123", h) + " (debe ser true)");
        System.out.println("Contraseña mala:  " + verificar("otra", h) + " (debe ser false)");
    }
}
