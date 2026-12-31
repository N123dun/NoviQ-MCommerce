package com.vihanga.skillhub.servlets;

import com.vihanga.skillhub.dao.StudentDAO;
import com.vihanga.skillhub.models.Student;
import com.vihanga.skillhub.models.User;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

/**
 * AdminDashboardServlet
 * Admin can manage all students and view statistics
 */
public class AdminDashboardServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private StudentDAO studentDAO = new StudentDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        // Verify user is admin
        User user = (User) session.getAttribute("user");
        if (!user.getRole().equals("ADMIN")) {
            response.sendRedirect(request.getContextPath() + "/dashboard");
            return;
        }

        String action = request.getParameter("action");

        if ("view-all".equals(action)) {
            viewAllStudents(request, response);
        } else if ("add".equals(action)) {
            addStudent(request, response);
        } else if ("edit".equals(action)) {
            editStudent(request, response);
        } else if ("delete".equals(action)) {
            deleteStudent(request, response);
        } else if ("search".equals(action)) {
            searchStudents(request, response);
        } else {
            // Main admin dashboard
            List<Student> students = studentDAO.getAllStudents();
            long totalStudents = studentDAO.getTotalStudents();
            long activeStudents = studentDAO.getByStatus("ACTIVE").size();

            request.setAttribute("totalStudents", totalStudents);
            request.setAttribute("activeStudents", activeStudents);
            request.setAttribute("students", students);
            request.setAttribute("username", session.getAttribute("username"));

            request.getRequestDispatcher("/WEB-INF/jsp/admin-dashboard.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        User user = (User) session.getAttribute("user");
        if (!user.getRole().equals("ADMIN")) {
            response.sendRedirect(request.getContextPath() + "/dashboard");
            return;
        }

        String action = request.getParameter("action");

        if ("save-student".equals(action)) {
            saveStudent(request, response);
        } else if ("update-student".equals(action)) {
            updateStudent(request, response);
        } else if ("delete-student".equals(action)) {
            deleteStudentPost(request, response);
        }
    }

    private void viewAllStudents(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            List<Student> students = studentDAO.getAllStudents();
            request.setAttribute("students", students);
            request.setAttribute("username", request.getSession().getAttribute("username"));
            request.getRequestDispatcher("/WEB-INF/jsp/admin-students-list.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error loading students: " + e.getMessage());
            request.getRequestDispatcher("/WEB-INF/jsp/admin-dashboard.jsp").forward(request, response);
        }
    }

    private void addStudent(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setAttribute("username", request.getSession().getAttribute("username"));
        request.getRequestDispatcher("/WEB-INF/jsp/admin-add-student.jsp").forward(request, response);
    }

    private void editStudent(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String idParam = request.getParameter("id");
            Long id = Long.parseLong(idParam);
            Student student = studentDAO.getById(id);

            if (student != null) {
                request.setAttribute("student", student);
                request.setAttribute("username", request.getSession().getAttribute("username"));
                request.getRequestDispatcher("/WEB-INF/jsp/admin-edit-student.jsp").forward(request, response);
            } else {
                request.setAttribute("error", "Student not found");
                request.getRequestDispatcher("/WEB-INF/jsp/admin-dashboard.jsp").forward(request, response);
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error loading student: " + e.getMessage());
            request.getRequestDispatcher("/WEB-INF/jsp/admin-dashboard.jsp").forward(request, response);
        }
    }

    private void deleteStudent(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String idParam = request.getParameter("id");
            Long id = Long.parseLong(idParam);
            studentDAO.delete(id);
            request.setAttribute("message", "Student deleted successfully");
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error deleting student: " + e.getMessage());
        }

        viewAllStudents(request, response);
    }

    private void searchStudents(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String searchTerm = request.getParameter("search");
            List<Student> students = studentDAO.searchByName(searchTerm);
            request.setAttribute("students", students);
            request.setAttribute("searchTerm", searchTerm);
            request.setAttribute("username", request.getSession().getAttribute("username"));
            request.getRequestDispatcher("/WEB-INF/jsp/admin-students-list.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error searching students: " + e.getMessage());
            request.getRequestDispatcher("/WEB-INF/jsp/admin-dashboard.jsp").forward(request, response);
        }
    }

    private void saveStudent(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String firstName = request.getParameter("firstName");
            String lastName = request.getParameter("lastName");
            String email = request.getParameter("email");
            String phone = request.getParameter("phone");

            if (firstName == null || firstName.trim().isEmpty() ||
                lastName == null || lastName.trim().isEmpty() ||
                email == null || email.trim().isEmpty()) {
                request.setAttribute("error", "Please fill all required fields");
                addStudent(request, response);
                return;
            }

            // Check if email already exists
            if (studentDAO.getByEmail(email) != null) {
                request.setAttribute("error", "Email already registered");
                addStudent(request, response);
                return;
            }

            String studentId = "STU-" + System.currentTimeMillis();
            String dateOfBirth = request.getParameter("dateOfBirth");
            String gender = request.getParameter("gender");

            Student student = new Student(studentId, firstName, lastName, email, phone, dateOfBirth, gender);
            student.setAddress(request.getParameter("address"));
            student.setCity(request.getParameter("city"));
            student.setState(request.getParameter("state"));
            student.setPostalCode(request.getParameter("postalCode"));
            student.setGuardianName(request.getParameter("guardianName"));
            student.setGuardianPhone(request.getParameter("guardianPhone"));

            studentDAO.saveOrUpdate(student);
            request.setAttribute("message", "Student added successfully");
            viewAllStudents(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error saving student: " + e.getMessage());
            addStudent(request, response);
        }
    }

    private void updateStudent(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String idParam = request.getParameter("id");
            Long id = Long.parseLong(idParam);
            Student student = studentDAO.getById(id);

            if (student != null) {
                student.setFirstName(request.getParameter("firstName"));
                student.setLastName(request.getParameter("lastName"));
                student.setEmail(request.getParameter("email"));
                student.setPhone(request.getParameter("phone"));
                student.setDateOfBirth(request.getParameter("dateOfBirth"));
                student.setGender(request.getParameter("gender"));
                student.setAddress(request.getParameter("address"));
                student.setCity(request.getParameter("city"));
                student.setState(request.getParameter("state"));
                student.setPostalCode(request.getParameter("postalCode"));
                student.setGuardianName(request.getParameter("guardianName"));
                student.setGuardianPhone(request.getParameter("guardianPhone"));
                student.setStatus(request.getParameter("status"));

                studentDAO.saveOrUpdate(student);
                request.setAttribute("message", "Student updated successfully");
            }

            viewAllStudents(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error updating student: " + e.getMessage());
            request.getRequestDispatcher("/WEB-INF/jsp/admin-dashboard.jsp").forward(request, response);
        }
    }

    private void deleteStudentPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String idParam = request.getParameter("id");
            Long id = Long.parseLong(idParam);
            studentDAO.delete(id);
            request.setAttribute("message", "Student deleted successfully");
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error deleting student: " + e.getMessage());
        }

        viewAllStudents(request, response);
    }
}

