package dao;

import model.Usuario;
import org.hibernate.Session;
import org.hibernate.Transaction;
import util.HibernateUtil;

import java.util.List;

public class UsuarioDAO {

    // GUARDA USUARIO
    public void guardarUsuario(Usuario usuario) {

        Transaction transaction = null;

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {

            transaction = session.beginTransaction();

            session.persist(usuario);

            transaction.commit();

        } catch (Exception e) {

            if (transaction != null) {
                transaction.rollback();
            }

            e.printStackTrace();
        }
    }

    // BUSCA POR ID
    public Usuario buscarPorId(Long id) {

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {

            return session.find(Usuario.class, id);

        }
    }

    // OBTIENE TODOS LOS USUARIOS
    public List<Usuario> obtenerTodos() {

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {

            return session.createQuery(
                            "FROM Usuario",
                            Usuario.class)
                    .list();

        }
    }

    // BUSCAR POR EMAIL
    public Usuario buscarPorEmail(String email) {

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {

            return session.createQuery(
                            "FROM Usuario WHERE email = :email",
                            Usuario.class)
                    .setParameter("email", email)
                    .uniqueResult();

        }
    }

    // ACTUALIZAR USUARIO
    public void actualizarUsuario(Usuario usuario) {

        Transaction transaction = null;

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {

            transaction = session.beginTransaction();

            session.merge(usuario);

            transaction.commit();

        } catch (Exception e) {

            if (transaction != null) {
                transaction.rollback();
            }

            e.printStackTrace();
        }
    }

    //ELIMINAR USUARIO
    public void eliminarUsuario(Usuario usuario) {

        Transaction transaction = null;

        try(Session session =
                    HibernateUtil.getSessionFactory().openSession()) {

            transaction = session.beginTransaction();

            session.remove(usuario);

            transaction.commit();

        } catch (Exception e) {

            if(transaction != null) {
                transaction.rollback();
            }

            e.printStackTrace();
        }
    }
}