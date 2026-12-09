package util;

import org.hibernate.SessionFactory;
import org.hibernate.cfg.Configuration;

public class HibernateUtil {

    private static final SessionFactory sessionFactory = buildSessionFactory();

    private static SessionFactory buildSessionFactory() {
<<<<<<< HEAD
        try {
            return new Configuration()
                    .configure("hibernate.cfg.xml")
                    .buildSessionFactory();
        } catch (Exception e) {
            throw new ExceptionInInitializerError(e);
=======

        try {

            return new Configuration()
                    .configure("hibernate.cfg.xml")
                    .buildSessionFactory();

        } catch (Exception e) {

            throw new ExceptionInInitializerError(e);

>>>>>>> a49477dc0c0178ae2676ee9e556df7a79432d07a
        }
    }

    public static SessionFactory getSessionFactory() {
        return sessionFactory;
    }

    public static void shutdown() {
<<<<<<< HEAD
        getSessionFactory().close();
=======

        if (sessionFactory != null) {
            sessionFactory.close();
        }
>>>>>>> a49477dc0c0178ae2676ee9e556df7a79432d07a
    }
}