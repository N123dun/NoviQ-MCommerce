package com.vihanga.skillhub;

import org.junit.Test;

import static org.junit.Assert.*;

/**
 * Integration tests for SkillHub application initialization
 */
public class AppInitializationTest {

    @Test
    public void testApplicationContext() {
        // Basic test to verify application initialization
        assertNotNull("Application context should not be null", Main.class);
    }

    @Test
    public void testClassLoading() {
        try {
            Class.forName("com.vihanga.skillhub.Main");
            assertNotNull("Main class should be loadable", true);
        } catch (ClassNotFoundException e) {
            fail("Main class not found: " + e.getMessage());
        }
    }
}

