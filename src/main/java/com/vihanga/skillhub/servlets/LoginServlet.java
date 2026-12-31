package com.vihanga.skillhub.servlets;

import com.vihanga.skillhub.dao.UserDAO;
import com.vihanga.skillhub.models.User;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

/**
 * LoginServlet
 * Handles user login and authentication using database
 */
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Allow pre-selecting a role via query string (e.g. /login?role=ADMIN)
        String role = request.getParameter("role");
        if (role != null && !role.trim().isEmpty()) {
            request.setAttribute("selectedRole", role.toUpperCase());
        }
        // Forward to login JSP page
        request.getRequestDispatcher("/WEB-INF/jsp/login.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String selectedRole = request.getParameter("role");

        // Validate input
        if (username == null || username.trim().isEmpty() ||
            password == null || password.trim().isEmpty()) {
            request.setAttribute("error", "Username and password are required");
            request.getRequestDispatcher("/WEB-INF/jsp/login.jsp").forward(request, response);
            return;
        }

        try {
            // Authenticate user from database
            User user = userDAO.getByUsername(username);

            if (user != null && user.getPassword().equals(password)) {
                // If the login form submitted a role, ensure it matches the stored role
                if (selectedRole != null && !selectedRole.trim().isEmpty()) {
                    if (!selectedRole.equalsIgnoreCase(user.getRole())) {
                        request.setAttribute("error", "The selected role does not match the account role");
                        request.getRequestDispatcher("/WEB-INF/jsp/login.jsp").forward(request, response);
                        return;
                    }
                }
                // Create session and store user
                HttpSession session = request.getSession(true);
                session.setAttribute("user", user);
                session.setAttribute("username", user.getUsername());
                session.setAttribute("role", user.getRole());

                System.out.println("User logged in: " + username + " (Role: " + user.getRole() + ")");

                // Redirect based on role
                if ("ADMIN".equals(user.getRole())) {
                    response.sendRedirect(request.getContextPath() + "/admin-dashboard");
                } else {
                    response.sendRedirect(request.getContextPath() + "/dashboard");
                }
            } else {
                // Login failed
                request.setAttribute("error", "Invalid username or password");
                request.getRequestDispatcher("/WEB-INF/jsp/login.jsp").forward(request, response);
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Login error: " + e.getMessage());
            request.getRequestDispatcher("/WEB-INF/jsp/login.jsp").forward(request, response);
        }
    }
}

