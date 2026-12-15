package dao;

import java.util.List;

import model.Carrito;
import model.CarritoFlor;
import model.Cliente;
import model.Flor;
import org.hibernate.Session;
import org.hibernate.Transaction;
import util.HibernateUtil;

public class CarritoDAO {

    // DEVUELVE las lineas del carrito de un usuario (con la flor ya cargada)
    public List<CarritoFlor> listarLineas(Long idUsuario) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            // JOIN FETCH trae tambien la flor en la misma consulta, asi la JSP
            // puede leer linea.flor.nombre aunque la sesion ya se haya cerrado
            return session.createQuery(
                            "SELECT cf FROM CarritoFlor cf JOIN FETCH cf.flor "
                                    + "WHERE cf.carrito.cliente.id = :idUsuario ORDER BY cf.id",
                            CarritoFlor.class)
                    .setParameter("idUsuario", idUsuario)
                    .getResultList();
        }
    }

    // AÑADE una flor al carrito. Si no hay carrito lo crea; si la flor ya estaba, suma.
    public void agregarFlor(Long idUsuario, Long idFlor, int cantidad) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Transaction tx = session.beginTransaction();
            try {

                Flor flor = session.find(Flor.class, idFlor);
                if (flor == null) {
                    tx.rollback();
                    return;
                }

                // 1) el carrito del usuario (se crea si es la primera vez)
                Carrito carrito = buscarCarrito(session, idUsuario);
                if (carrito == null) {
                    Cliente cliente = session.find(Cliente.class, idUsuario);
                    if (cliente == null) {
                        // el usuario no tiene fila en la tabla cliente
                        throw new IllegalStateException("El usuario " + idUsuario
                                + " no es cliente (falta su fila en la tabla cliente)");
                    }
                    carrito = new Carrito(cliente);
                    session.persist(carrito);
                }

                // 2) ¿ya hay una linea con esa flor?
                List<CarritoFlor> existentes = session.createQuery(
                                "FROM CarritoFlor cf WHERE cf.carrito = :carrito AND cf.flor = :flor",
                                CarritoFlor.class)
                        .setParameter("carrito", carrito)
                        .setParameter("flor", flor)
                        .getResultList();

                if (existentes.isEmpty()) {
                    int cantidadFinal = cantidad;
                    if (cantidadFinal > flor.getStock()) {
                        cantidadFinal = flor.getStock();
                    }
                    if (cantidadFinal > 0) {
                        session.persist(new CarritoFlor(carrito, flor, cantidadFinal));
                    }
                } else {
                    CarritoFlor linea = existentes.get(0);
                    int cantidadFinal = linea.getCantidad() + cantidad;
                    if (cantidadFinal > flor.getStock()) {
                        cantidadFinal = flor.getStock();
                    }
                    linea.setCantidad(cantidadFinal);   // al hacer commit se guarda solo
                }

                tx.commit();

            } catch (RuntimeException e) {
                tx.rollback();
                throw e;   // no nos tragamos el error
            }
        }
    }

    // CAMBIA la cantidad de una linea (solo si es del usuario)
    public void cambiarCantidad(Long idUsuario, Long idLinea, int cantidad) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Transaction tx = session.beginTransaction();
            try {
                CarritoFlor linea = buscarLineaDelUsuario(session, idUsuario, idLinea);
                if (linea != null) {
                    int cantidadFinal = cantidad;
                    if (cantidadFinal > linea.getFlor().getStock()) {
                        cantidadFinal = linea.getFlor().getStock();
                    }
                    if (cantidadFinal > 0) {
                        linea.setCantidad(cantidadFinal);
                    }
                }
                tx.commit();
            } catch (RuntimeException e) {
                tx.rollback();
                throw e;
            }
        }
    }

    // QUITA una linea del carrito (solo si es del usuario)
    public void eliminarLinea(Long idUsuario, Long idLinea) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Transaction tx = session.beginTransaction();
            try {
                CarritoFlor linea = buscarLineaDelUsuario(session, idUsuario, idLinea);
                if (linea != null) {
                    session.remove(linea);
                }
                tx.commit();
            } catch (RuntimeException e) {
                tx.rollback();
                throw e;
            }
        }
    }

    // ---------- metodos privados de ayuda ----------

    private Carrito buscarCarrito(Session session, Long idUsuario) {
        List<Carrito> lista = session.createQuery(
                        "FROM Carrito c WHERE c.cliente.id = :idUsuario", Carrito.class)
                .setParameter("idUsuario", idUsuario)
                .getResultList();
        if (lista.isEmpty()) {
            return null;
        }
        return lista.get(0);
    }

    // Comprueba que la linea es de ESTE usuario: si no, otro usuario podria
    // borrar o cambiar lineas ajenas solo cambiando el idLinea en el formulario.
    private CarritoFlor buscarLineaDelUsuario(Session session, Long idUsuario, Long idLinea) {
        List<CarritoFlor> lista = session.createQuery(
                        "SELECT cf FROM CarritoFlor cf JOIN FETCH cf.flor "
                                + "WHERE cf.id = :idLinea AND cf.carrito.cliente.id = :idUsuario",
                        CarritoFlor.class)
                .setParameter("idLinea", idLinea)
                .setParameter("idUsuario", idUsuario)
                .getResultList();
        if (lista.isEmpty()) {
            return null;
        }
        return lista.get(0);
    }
}
