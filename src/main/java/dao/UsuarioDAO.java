package dao;

import model.Usuario;
import org.hibernate.Session;
import org.hibernate.Transaction;
import util.HibernateUtil;

import java.util.List;

public class UsuarioDAO {

<<<<<<< HEAD
    //GUARDA USUARIO
=======
    // GUARDA USUARIO
>>>>>>> a49477dc0c0178ae2676ee9e556df7a79432d07a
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

<<<<<<< HEAD
    //BUSCA POR ID
=======
    // BUSCA POR ID
>>>>>>> a49477dc0c0178ae2676ee9e556df7a79432d07a
    public Usuario buscarPorId(Long id) {

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {

            return session.find(Usuario.class, id);

        }
    }

<<<<<<< HEAD
    //OBTIENE TODOS LOS USUARIOS
=======
    // OBTIENE TODOS LOS USUARIOS
>>>>>>> a49477dc0c0178ae2676ee9e556df7a79432d07a
    public List<Usuario> obtenerTodos() {

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {

<<<<<<< HEAD
            return session.createQuery("FROM Usuario", Usuario.class)
=======
            return session.createQuery(
                            "FROM Usuario",
                            Usuario.class)
>>>>>>> a49477dc0c0178ae2676ee9e556df7a79432d07a
                    .list();

        }
    }

<<<<<<< HEAD
    //BUSCAR POR EMAIL
=======
    // BUSCAR POR EMAIL
>>>>>>> a49477dc0c0178ae2676ee9e556df7a79432d07a
    public Usuario buscarPorEmail(String email) {

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {

            return session.createQuery(
                            "FROM Usuario WHERE email = :email",
                            Usuario.class)
                    .setParameter("email", email)
                    .uniqueResult();

        }
    }

<<<<<<< HEAD
    //ACTUALIZAR EL USUARIO
=======
    // ACTUALIZAR USUARIO
>>>>>>> a49477dc0c0178ae2676ee9e556df7a79432d07a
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
}