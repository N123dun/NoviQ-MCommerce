package com.vihanga.skillhub.servlets;

import com.vihanga.skillhub.models.Attendance;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

/**
 * AttendanceServlet
 * Tracks student attendance
 */
public class AttendanceServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("username") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        String username = (String) session.getAttribute("username");

        @SuppressWarnings("unchecked")
        List<Attendance> attendanceRecords = (List<Attendance>) getServletContext().getAttribute("ATTENDANCE_RECORDS");

        List<Attendance> userAttendance = new ArrayList<>();
        if (attendanceRecords != null) {
            for (Attendance record : attendanceRecords) {
                if (username.equals(record.getStudentId())) {
                    userAttendance.add(record);
                }
            }
        }

        request.setAttribute("attendanceRecords", userAttendance);
        request.getRequestDispatcher("/WEB-INF/jsp/attendance.jsp").forward(request, response);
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
        String status = request.getParameter("status");

        @SuppressWarnings("unchecked")
        List<Attendance> attendanceRecords = (List<Attendance>) getServletContext().getAttribute("ATTENDANCE_RECORDS");

        if (attendanceRecords == null) {
            attendanceRecords = new ArrayList<>();
            getServletContext().setAttribute("ATTENDANCE_RECORDS", attendanceRecords);
        }

        String attendanceId = "ATT-" + System.currentTimeMillis();
        Attendance attendance = new Attendance(attendanceId, studentId, courseId, status);
        attendanceRecords.add(attendance);

        response.sendRedirect(request.getContextPath() + "/attendance");
    }
}
