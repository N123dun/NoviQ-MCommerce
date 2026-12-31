package com.vihanga.skillhub.servlets;

import com.vihanga.skillhub.models.Course;
import com.vihanga.skillhub.models.Enrollment;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;
import java.util.Map;

/**
 * EnrollmentServlet
 * Handles student course enrollment
 */
public class EnrollmentServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("username") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        String studentId = (String) session.getAttribute("username");

        if ("list".equals(action)) {
            // List enrolled courses
            @SuppressWarnings("unchecked")
            List<Enrollment> enrollments = (List<Enrollment>) getServletContext().getAttribute("ENROLLMENTS");

            java.util.List<Enrollment> studentEnrollments = new java.util.ArrayList<>();
            if (enrollments != null) {
                for (Enrollment enrollment : enrollments) {
                    if (studentId.equals(enrollment.getStudentId())) {
                        studentEnrollments.add(enrollment);
                    }
                }
            }

            request.setAttribute("enrollments", studentEnrollments);
            request.getRequestDispatcher("/WEB-INF/jsp/enrollments.jsp").forward(request, response);
        } else {
            // Show enrollment form with available courses
            @SuppressWarnings("unchecked")
            Map<String, Course> courses = (Map<String, Course>) getServletContext().getAttribute("COURSES");

            if (courses == null) {
                // No courses loaded yet
                request.setAttribute("error", "No courses available at the moment.");
                request.getRequestDispatcher("/WEB-INF/jsp/enrollmentForm.jsp").forward(request, response);
                return;
            }

            request.setAttribute("courses", courses.values());
            request.getRequestDispatcher("/WEB-INF/jsp/enrollmentForm.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("username") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        String studentId = (String) session.getAttribute("username");
        String courseId = request.getParameter("courseId");

        @SuppressWarnings("unchecked")
        Map<String, Course> courses = (Map<String, Course>) getServletContext().getAttribute("COURSES");
        @SuppressWarnings("unchecked")
        List<Enrollment> enrollments = (List<Enrollment>) getServletContext().getAttribute("ENROLLMENTS");

        if (courses == null || enrollments == null) {
            request.setAttribute("error", "Enrollment service not available. Try again later.");
            doGet(request, response);
            return;
        }

        Course course = courses.get(courseId);
        if (course != null && course.getAvailableSeats() > 0) {
            // Create enrollment
            String enrollmentId = "ENR-" + System.currentTimeMillis();
            Enrollment enrollment = new Enrollment(enrollmentId, studentId, courseId, "ACTIVE");
            enrollments.add(enrollment);
            course.setEnrolledCount(course.getEnrolledCount() + 1);

            request.setAttribute("message", "Successfully enrolled in course: " + course.getCourseName());
        } else {
            request.setAttribute("error", "Course is full or not found");
        }

        doGet(request, response);
    }
}
