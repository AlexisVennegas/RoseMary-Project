package util;

import model.*;
import org.hibernate.SessionFactory;
import org.hibernate.cfg.Configuration;

public class HibernateUtil {

    private static final SessionFactory sessionFactory = buildSessionFactory();

    private static SessionFactory buildSessionFactory() {

        try {

            return new Configuration()
                    .configure("hibernate.cfg.xml")
                    .addAnnotatedClass(Usuario.class)
                    .addAnnotatedClass(Cliente.class)
                    .addAnnotatedClass(Categoria.class)
                    .addAnnotatedClass(Flor.class)
                    .addAnnotatedClass(Carrito.class)
                    .addAnnotatedClass(CarritoFlor.class)
                    .addAnnotatedClass(Evento.class)
                    .buildSessionFactory();

        } catch (Exception e) {

            throw new ExceptionInInitializerError(e);

        }
    }

    public static SessionFactory getSessionFactory() {
        return sessionFactory;
    }

    public static void shutdown() {

        if (sessionFactory != null) {
            sessionFactory.close();
        }
    }
}