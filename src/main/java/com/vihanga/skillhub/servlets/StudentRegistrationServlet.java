package com.vihanga.skillhub.servlets;

import com.vihanga.skillhub.dao.StudentDAO;
import com.vihanga.skillhub.dao.UserDAO;
import com.vihanga.skillhub.models.Student;
import com.vihanga.skillhub.models.User;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.UUID;

/**
 * StudentRegistrationServlet
 * Handles student self-registration
 */
public class StudentRegistrationServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private StudentDAO studentDAO = new StudentDAO();
    private UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Show registration form
        request.getRequestDispatcher("/WEB-INF/jsp/student-register.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String firstName = request.getParameter("firstName");
        String lastName = request.getParameter("lastName");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String dateOfBirth = request.getParameter("dateOfBirth");
        String gender = request.getParameter("gender");
        String address = request.getParameter("address");
        String city = request.getParameter("city");
        String state = request.getParameter("state");
        String postalCode = request.getParameter("postalCode");
        String guardianName = request.getParameter("guardianName");
        String guardianPhone = request.getParameter("guardianPhone");

        // Validate inputs
        if (firstName == null || firstName.trim().isEmpty() ||
            lastName == null || lastName.trim().isEmpty() ||
            email == null || email.trim().isEmpty() ||
            phone == null || phone.trim().isEmpty() ||
            username == null || username.trim().isEmpty() ||
            password == null || password.trim().isEmpty()) {
            request.setAttribute("error", "Please fill in all required fields");
            request.getRequestDispatcher("/WEB-INF/jsp/student-register.jsp").forward(request, response);
            return;
        }

        // Check if email already exists
        if (studentDAO.getByEmail(email) != null) {
            request.setAttribute("error", "Email already registered");
            request.getRequestDispatcher("/WEB-INF/jsp/student-register.jsp").forward(request, response);
            return;
        }

        // Check if username already exists
        if (userDAO.getByUsername(username) != null) {
            request.setAttribute("error", "Username already taken, please choose another");
            request.getRequestDispatcher("/WEB-INF/jsp/student-register.jsp").forward(request, response);
            return;
        }

        try {
            // Create new student with unique ID
            String studentId = "STU-" + UUID.randomUUID().toString().substring(0, 8).toUpperCase();
            Student student = new Student(studentId, firstName, lastName, email, phone, dateOfBirth, gender);

            student.setAddress(address);
            student.setCity(city);
            student.setState(state);
            student.setPostalCode(postalCode);
            student.setGuardianName(guardianName);
            student.setGuardianPhone(guardianPhone);

            // Save to database
            studentDAO.saveOrUpdate(student);

            // Create corresponding user account for login
            User user = new User(username, password, firstName + " " + lastName, "STUDENT");
            userDAO.saveOrUpdate(user);

            request.setAttribute("message", "Registration successful! Your Student ID is: " + studentId + ". You can login with your username.");
            request.getRequestDispatcher("/WEB-INF/jsp/student-register.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error during registration: " + e.getMessage());
            request.getRequestDispatcher("/WEB-INF/jsp/student-register.jsp").forward(request, response);
        }
    }
}
