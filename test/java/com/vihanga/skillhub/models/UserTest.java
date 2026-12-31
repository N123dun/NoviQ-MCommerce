package com.vihanga.skillhub.models;

import org.junit.Before;
import org.junit.Test;

import static org.junit.Assert.*;

/**
 * Unit tests for User model class
 */
public class UserTest {

    private User user;

    @Before
    public void setUp() {
        user = new User();
    }

    @Test
    public void testUserConstructor() {
        User testUser = new User("testuser", "password123", "Test User", "STUDENT");

        assertEquals("testuser", testUser.getUsername());
        assertEquals("password123", testUser.getPassword());
        assertEquals("Test User", testUser.getFullName());
        assertEquals("STUDENT", testUser.getRole());
    }

    @Test
    public void testUserSettersAndGetters() {
        user.setId(1L);
        user.setUsername("john_doe");
        user.setPassword("secure_password");
        user.setFullName("John Doe");
        user.setRole("ADMIN");

        assertEquals(Long.valueOf(1L), user.getId());
        assertEquals("john_doe", user.getUsername());
        assertEquals("secure_password", user.getPassword());
        assertEquals("John Doe", user.getFullName());
        assertEquals("ADMIN", user.getRole());
    }

    @Test
    public void testUserDefaultConstructor() {
        User emptyUser = new User();
        assertNull(emptyUser.getId());
        assertNull(emptyUser.getUsername());
        assertNull(emptyUser.getPassword());
        assertNull(emptyUser.getFullName());
        assertNull(emptyUser.getRole());
    }

    @Test
    public void testUserWithAllParameters() {
        String username = "admin_user";
        String password = "admin_pass";
        String fullName = "Administrator";
        String role = "ADMIN";

        User adminUser = new User(username, password, fullName, role);

        assertNotNull(adminUser);
        assertEquals(username, adminUser.getUsername());
        assertEquals(password, adminUser.getPassword());
        assertEquals(fullName, adminUser.getFullName());
        assertEquals(role, adminUser.getRole());
    }

    @Test
    public void testUserFieldUpdate() {
        user.setUsername("original_user");
        assertEquals("original_user", user.getUsername());

        user.setUsername("updated_user");
        assertEquals("updated_user", user.getUsername());
    }
}

