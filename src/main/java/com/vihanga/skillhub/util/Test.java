package com.vihanga.skillhub.util;

import org.hibernate.Session;
import org.hibernate.Transaction;
import util.HibernateUtil;

/**
 * Test class to open a Hibernate session which will trigger schema update/creation
 */
public class Test {
    public static void main(String[] args) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Transaction tx = session.beginTransaction();

            // simple test insert or just open session to force schema create/update
            System.out.println("Session opened. Tables should be created/updated automatically!");

            tx.commit();
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            HibernateUtil.shutdown();
        }
    }
}

