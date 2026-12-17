package dao;

import java.util.*;
import org.hibernate.*;
import org.hibernate.query.Query;

import model.Categoria;
import util.HibernateUtil;

public class CategoriaDAO {

    // Devuelve todas las categorias ordenadas por nombre
    public List<Categoria> listarTodas() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            // aqui va el nombre de la clase Categoria, no el de la tabla
            Query<Categoria> query = session.createQuery(
                    "FROM Categoria c ORDER BY c.nombre", Categoria.class);
            return query.getResultList();
        } catch (Exception e) {
            e.printStackTrace();
            // lista vacia para no provocar un NullPointerException despues
            return Collections.emptyList();
        }
    }

    // Busca una categoria por su id. Devuelve null si no existe
    public Categoria buscarPorId(Long id) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.find(Categoria.class, id);
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    // Busca una categoria por su nombre exacto. Devuelve null si no existe
    public Categoria buscarPorNombre(String nombre) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<Categoria> query = session.createQuery(
                    "FROM Categoria c WHERE c.nombre = :nombre", Categoria.class);
            query.setParameter("nombre", nombre);
            return query.uniqueResult();
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    // Guarda una categoria nueva
    public boolean guardar(Categoria categoria) {
        Transaction tx = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            tx = session.beginTransaction();
            session.persist(categoria);
            tx.commit();
            return true;
        } catch (Exception e) {
            if (tx != null && tx.isActive()) {
                tx.rollback();
            }
            e.printStackTrace();
            return false;
        }
    }

    // Actualiza una categoria que ya existe
    public boolean actualizar(Categoria categoria) {
        Transaction tx = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            tx = session.beginTransaction();
            session.merge(categoria);
            tx.commit();
            return true;
        } catch (Exception e) {
            if (tx != null && tx.isActive()) {
                tx.rollback();
            }
            e.printStackTrace();
            return false;
        }
    }

    // Elimina una categoria por id. Devuelve false si no existe o si falla
    public boolean eliminar(Long id) {
        Transaction tx = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            tx = session.beginTransaction();
            Categoria categoria = session.find(Categoria.class, id);
            if (categoria != null) {
                session.remove(categoria);
            }
            tx.commit();
            return categoria != null;
        } catch (Exception e) {
            if (tx != null && tx.isActive()) {
                tx.rollback();
            }
            e.printStackTrace();
            return false;
        }
    }
}