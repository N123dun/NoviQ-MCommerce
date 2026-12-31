package com.vihanga.skillhub.servlets;

import com.vihanga.skillhub.dao.StudentDAO;
import com.vihanga.skillhub.dao.UserDAO;
import com.vihanga.skillhub.models.Student;
import com.vihanga.skillhub.models.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.UUID;

/**
 * Unified registration servlet for Admin, Trainee and Student roles
 */
@WebServlet("/register")
public class RegistrationServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private UserDAO userDAO = new UserDAO();
    private StudentDAO studentDAO = new StudentDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // forward to unified registration page
        request.getRequestDispatcher("/WEB-INF/jsp/register.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String fullName = request.getParameter("fullName");
        String role = request.getParameter("role");
        String email = request.getParameter("email");

        // Student-specific fields (optional for Admin)
        String phone = request.getParameter("phone");
        String dateOfBirth = request.getParameter("dateOfBirth");
        String gender = request.getParameter("gender");

        // Basic validation
        if (username == null || username.trim().isEmpty() || password == null || password.trim().isEmpty()) {
            request.setAttribute("error", "Username and password are required");
            request.getRequestDispatcher("/WEB-INF/jsp/register.jsp").forward(request, response);
            return;
        }

        try {
            // check existing username
            if (userDAO.getByUsername(username) != null) {
                request.setAttribute("error", "Username already exists. Choose another.");
                request.getRequestDispatcher("/WEB-INF/jsp/register.jsp").forward(request, response);
                return;
            }

            // if email provided and role is STUDENT or TRAINEE, check duplicate student email
            if (email != null && !email.trim().isEmpty() && ("STUDENT".equals(role) || "TRAINEE".equals(role))) {
                if (studentDAO.getByEmail(email) != null) {
                    request.setAttribute("error", "An account with this email already exists.");
                    request.getRequestDispatcher("/WEB-INF/jsp/register.jsp").forward(request, response);
                    return;
                }
            }

            // create user record
            User user = new User(username, password, fullName, role);
            userDAO.saveOrUpdate(user);

            // if role is student or trainee, also create a Student record (so dashboard and admin can use it)
            if ("STUDENT".equals(role) || "TRAINEE".equals(role)) {
                // split full name into first/last
                String firstName = fullName != null && fullName.contains(" ") ? fullName.substring(0, fullName.indexOf(' ')) : (fullName != null ? fullName : "");
                String lastName = fullName != null && fullName.contains(" ") ? fullName.substring(fullName.indexOf(' ') + 1) : "";

                String studentId = "STU-" + UUID.randomUUID().toString().substring(0, 8).toUpperCase();
                // ensure non-null required fields for Student entity
                if (phone == null) phone = "";
                if (dateOfBirth == null) dateOfBirth = "1970-01-01";
                if (gender == null) gender = "Unspecified";

                Student student = new Student(studentId, firstName, lastName, email != null ? email : "", phone, dateOfBirth, gender);
                student.setAddress(request.getParameter("address"));
                student.setGuardianName(request.getParameter("guardianName"));
                studentDAO.saveOrUpdate(student);
            }

            request.setAttribute("message", "Registration successful. You can now login.");
            request.getRequestDispatcher("/WEB-INF/jsp/login.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Registration error: " + e.getMessage());
            request.getRequestDispatcher("/WEB-INF/jsp/register.jsp").forward(request, response);
        }
    }
}

