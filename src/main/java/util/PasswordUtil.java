package util;


import org.mindrot.jbcrypt.BCrypt;

/**
 * Cifrado de contraseñas con BCrypt.
 * BCrypt es un hash de UN solo sentido: no se puede "descifrar".
 * Para comprobar un login se hashea lo que escribe el usuario y se compara.
 * Cada hash lleva su propia "sal" aleatoria, así que dos usuarios con la
 * misma contraseña tienen hashes distintos.
 */
public final class PasswordUtil {

    /** Coste de BCrypt: cada +1 duplica el tiempo. 12 ≈ 250 ms, bien para un login. */
    private static final int COSTE = 12;

    private PasswordUtil() { }

    /** Devuelve el hash (60 caracteres, empieza por $2a$) que se guarda en password_hash. */
    public static String hash(String contrasenaPlana) {
        return BCrypt.hashpw(contrasenaPlana, BCrypt.gensalt(COSTE));
    }

    /** true si la contraseña escrita corresponde a ese hash. Nunca lanza excepción. */
    public static boolean verificar(String contrasenaPlana, String hashGuardado) {
        if (contrasenaPlana == null || hashGuardado == null) return false;
        try {
            return BCrypt.checkpw(contrasenaPlana, hashGuardado);
        } catch (IllegalArgumentException e) {   // hash con formato inválido
            return false;
        }
    }

    /**
     * Prueba rápida (Run As > Java Application) y generador de hashes para los seeds:
     *   sin argumentos      -> hace una prueba hash/verificar
     *   con argumentos      -> imprime el hash de cada contraseña dada
     */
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
