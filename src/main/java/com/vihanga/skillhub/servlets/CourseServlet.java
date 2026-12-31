package com.vihanga.skillhub.servlets;

import com.vihanga.skillhub.models.Course;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.Collection;
import java.util.Map;

/**
 * CourseServlet
 * Manages course listing and course details
 */
public class CourseServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("details".equals(action)) {
            // Show course details for a specific course
            String courseId = request.getParameter("courseId");
            @SuppressWarnings("unchecked")
            Map<String, Course> courses = (Map<String, Course>) getServletContext().getAttribute("COURSES");

            if (courses == null) {
                response.sendError(404, "No courses available");
                return;
            }

            Course course = courses.get(courseId);
            if (course != null) {
                request.setAttribute("course", course);
                request.getRequestDispatcher("/WEB-INF/jsp/courseDetails.jsp").forward(request, response);
            } else {
                response.sendError(404, "Course not found");
            }
        } else {
            // List all courses
            @SuppressWarnings("unchecked")
            Map<String, Course> courses = (Map<String, Course>) getServletContext().getAttribute("COURSES");
            if (courses == null) {
                request.setAttribute("courses", java.util.Collections.emptyList());
            } else {
                Collection<Course> courseList = courses.values();
                request.setAttribute("courses", courseList);
            }

            request.getRequestDispatcher("/WEB-INF/jsp/courses.jsp").forward(request, response);
        }
    }
}
