package com.vihanga.skillhub.util;

import org.hibernate.SessionFactory;
import org.hibernate.cfg.Configuration;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

/**
 * Utility class for Hibernate SessionFactory management
 * Provides thread-safe singleton access to SessionFactory
 */
public class HibernateUtil {
    private static final Logger logger = LoggerFactory.getLogger(HibernateUtil.class);
    private static final SessionFactory sessionFactory;

    static {
        try {
            sessionFactory = new Configuration().configure("hibernate.cfg.xml").buildSessionFactory();
            logger.info("Hibernate SessionFactory initialized successfully");
        } catch (Exception e) {
            logger.error("Error initializing Hibernate SessionFactory", e);
            throw new ExceptionInInitializerError(new RuntimeException("Failed to initialize Hibernate SessionFactory", e));
        }
    }

    /**
     * Returns the Hibernate SessionFactory
     *
     * @return SessionFactory instance
     */
    public static SessionFactory getSessionFactory() {
        return sessionFactory;
    }

    /**
     * Closes the SessionFactory and releases resources
     */
    public static void shutdown() {
        try {
            if (sessionFactory != null && !sessionFactory.isClosed()) {
                sessionFactory.close();
                logger.info("Hibernate SessionFactory closed successfully");
            }
        } catch (Exception e) {
            logger.error("Error closing Hibernate SessionFactory", e);
        }
    }
}

