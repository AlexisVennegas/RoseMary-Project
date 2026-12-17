package dao;

import java.util.*;
import org.hibernate.*;
import org.hibernate.query.Query;

import model.Flor;
import util.HibernateUtil;

public class FlorDAO {

    public List<Flor> listarTodas() {
        // try con recursos para que cierre sola la sesion aunque falle algo
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            // aqui va el nombre de la clase flor no el de la tabla
            Query<Flor> query = session.createQuery("FROM Flor f", Flor.class);
            return query.getResultList();
        } catch (Exception e) {
            e.printStackTrace();
            // devuelvo lista vacia para no comer un nullpointer luego
            return Collections.emptyList();
        }
    }

    // id ahora es Long porque asi esta en flor
    public Flor buscarPorId(Long id) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            // find es el reemplazo de get en hibernate 7 y devuelve null si no existe
            return session.find(Flor.class, id);
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    public List<Flor> buscarPorCategoria(Long idCategoria) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            // entro al id de categoria a traves del atributo categoria de flor
            Query<Flor> query = session.createQuery(
                    "FROM Flor f WHERE f.categoria.id = :idCat", Flor.class);
            query.setParameter("idCat", idCategoria);
            return query.getResultList();
        } catch (Exception e) {
            e.printStackTrace();
            return Collections.emptyList();
        }
    }

    public List<Flor> buscarPorNombre(String texto) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            // lower y like con porcentajes para buscar sin importar mayusculas ni texto exacto
            Query<Flor> query = session.createQuery(
                    "FROM Flor f WHERE LOWER(f.nombre) LIKE LOWER(:patron)", Flor.class);
            query.setParameter("patron", "%" + texto + "%");
            return query.getResultList();
        } catch (Exception e) {
            e.printStackTrace();
            return Collections.emptyList();
        }
    }

    public boolean guardar(Flor flor) {
        Transaction tx = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            tx = session.beginTransaction();
            // persist para guardar registro nuevo
            session.persist(flor);
            tx.commit();
            return true;
        } catch (Exception e) {
            // si falla algo deshago cambios para no dejar datos a medias
            if (tx != null && tx.isActive()) {
                tx.rollback();
            }
            e.printStackTrace();
            return false;
        }
    }

    public boolean actualizar(Flor flor) {
        Transaction tx = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            tx = session.beginTransaction();
            // merge para actualizar una flor que ya existe
            session.merge(flor);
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

    public boolean eliminar(Long id) {
        Transaction tx = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            tx = session.beginTransaction();
            // hay que buscarla primero en esta sesion para poder borrarla
            Flor flor = session.find(Flor.class, id);
            if (flor != null) {
                session.remove(flor);
            }
            tx.commit();
            return flor != null;
        } catch (Exception e) {
            if (tx != null && tx.isActive()) {
                tx.rollback();
            }
            e.printStackTrace();
            return false;
        }
    }

    // Busca las flores aplicando los filtros seleccionados
    public List<Flor> filtrarFlores(String buscar, String precio, Long idEvento) {

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {

            String hql = "SELECT DISTINCT f FROM Flor f";

            // Si se ha elegido un evento, relacionamos las flores con él
            if (idEvento != null) {
                hql += " JOIN f.eventos e";
            }

            hql += " WHERE 1=1";

            // Filtro por nombre
            if (buscar != null && !buscar.trim().isEmpty()) {
                hql += " AND LOWER(f.nombre) LIKE :buscar";
            }

            // Filtro por evento
            if (idEvento != null) {
                hql += " AND e.id = :idEvento";
            }

            // Filtro por precio
            if ("hasta2".equals(precio)) {
                hql += " AND f.precio <= 2";

            } else if ("2a3".equals(precio)) {
                hql += " AND f.precio > 2 AND f.precio <= 3";

            } else if ("3a5".equals(precio)) {
                hql += " AND f.precio > 3 AND f.precio <= 5";

            } else if ("mas5".equals(precio)) {
                hql += " AND f.precio > 5";
            }

            hql += " ORDER BY f.nombre";

            Query<Flor> query = session.createQuery(hql, Flor.class);

            if (buscar != null && !buscar.trim().isEmpty()) {
                query.setParameter("buscar", "%" + buscar.trim().toLowerCase() + "%");
            }

            if (idEvento != null) {
                query.setParameter("idEvento", idEvento);
            }

            return query.getResultList();

        } catch (Exception e) {
            e.printStackTrace();
            return Collections.emptyList();
        }
    }

}