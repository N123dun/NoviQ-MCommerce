<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.vihanga.skillhub.models.Attendance" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Attendance - SkillHub Portal</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <style>
        body { font-family: 'Poppins', sans-serif; }
    </style>
</head>
<body class="bg-gray-50">
    <!-- Navigation Header -->
    <nav class="bg-gradient-to-r from-indigo-600 to-blue-600 shadow-lg">
        <div class="max-w-7xl mx-auto px-4 py-4 flex justify-between items-center">
            <div>
                <h1 class="text-white text-2xl font-bold">✅ Attendance Records</h1>
                <p class="text-indigo-100 text-sm">Training Management System</p>
            </div>
            <div class="flex items-center gap-4">
                <div class="text-white">
                    <p class="text-sm">Welcome, <span class="font-bold text-lg">${sessionScope.username}</span></p>
                </div>
                <a href="${pageContext.request.contextPath}/logout" class="bg-red-500 hover:bg-red-600 text-white px-4 py-2 rounded-lg font-semibold transition">Logout</a>
            </div>
        </div>
    </nav>

    <!-- Sidebar & Main Content -->
    <div class="flex">
        <!-- Sidebar Navigation -->
        <aside class="w-64 bg-white shadow-md min-h-screen">
            <nav class="p-6 space-y-2">
                <a href="${pageContext.request.contextPath}/dashboard" class="block px-4 py-2 text-gray-700 hover:bg-gray-100 rounded-lg transition">📊 Dashboard</a>
                <a href="${pageContext.request.contextPath}/courses" class="block px-4 py-2 text-gray-700 hover:bg-gray-100 rounded-lg transition">📚 All Courses</a>
                <a href="${pageContext.request.contextPath}/enrollment" class="block px-4 py-2 text-gray-700 hover:bg-gray-100 rounded-lg transition">✏️ Enroll Now</a>
                <a href="${pageContext.request.contextPath}/enrollment?action=list" class="block px-4 py-2 text-gray-700 hover:bg-gray-100 rounded-lg transition">📋 My Enrollments</a>
                <a href="${pageContext.request.contextPath}/attendance" class="block px-4 py-2 bg-indigo-100 text-indigo-700 font-semibold rounded-lg">✅ Attendance</a>
            </nav>
        </aside>

        <!-- Main Content -->
        <main class="flex-1 p-8">
            <div class="mb-8">
                <h2 class="text-4xl font-bold text-gray-800">Your Attendance Records</h2>
                <p class="text-gray-600 mt-2">Track your attendance in enrolled courses</p>
            </div>

            <%
                @SuppressWarnings("unchecked")
                List<Attendance> attendanceRecords = (List<Attendance>) request.getAttribute("attendanceRecords");
                if (attendanceRecords != null && !attendanceRecords.isEmpty()) {

                    // Calculate attendance statistics
                    int presentCount = 0, absentCount = 0;
                    for (Attendance record : attendanceRecords) {
                        if ("PRESENT".equals(record.getStatus())) {
                            presentCount++;
                        } else {
                            absentCount++;
                        }
                    }
                    double attendancePercentage = (double) presentCount / attendanceRecords.size() * 100;
            %>
                <!-- Statistics Cards -->
                <div class="grid grid-cols-3 gap-6 mb-8">
                    <div class="bg-white rounded-lg shadow p-6 border-l-4 border-green-500">
                        <div class="flex justify-between items-start">
                            <div>
                                <h3 class="text-gray-600 text-sm font-semibold">Total Classes</h3>
                                <p class="text-3xl font-bold text-green-600 mt-2"><%= attendanceRecords.size() %></p>
                            </div>
                            <span class="text-3xl">📚</span>
                        </div>
                    </div>

                    <div class="bg-white rounded-lg shadow p-6 border-l-4 border-blue-500">
                        <div class="flex justify-between items-start">
                            <div>
                                <h3 class="text-gray-600 text-sm font-semibold">Present</h3>
                                <p class="text-3xl font-bold text-blue-600 mt-2"><%= presentCount %></p>
                            </div>
                            <span class="text-3xl">✅</span>
                        </div>
                    </div>

                    <div class="bg-white rounded-lg shadow p-6 border-l-4 border-red-500">
                        <div class="flex justify-between items-start">
                            <div>
                                <h3 class="text-gray-600 text-sm font-semibold">Attendance Rate</h3>
                                <p class="text-3xl font-bold text-red-600 mt-2"><%= String.format("%.1f", attendancePercentage) %>%</p>
                            </div>
                            <span class="text-3xl">📊</span>
                        </div>
                    </div>
                </div>

                <!-- Attendance Table -->
                <div class="bg-white rounded-lg shadow overflow-hidden">
                    <div class="overflow-x-auto">
                        <table class="w-full">
                            <thead class="bg-gray-100 border-b">
                                <tr>
                                    <th class="px-6 py-3 text-left text-sm font-semibold text-gray-700">Attendance ID</th>
                                    <th class="px-6 py-3 text-left text-sm font-semibold text-gray-700">Course ID</th>
                                    <th class="px-6 py-3 text-left text-sm font-semibold text-gray-700">Attendance Date</th>
                                    <th class="px-6 py-3 text-left text-sm font-semibold text-gray-700">Status</th>
                                </tr>
                            </thead>
                            <tbody>
                                <%
                                    for (Attendance record : attendanceRecords) {
                                        String statusBg = "PRESENT".equals(record.getStatus()) ? "bg-green-100 text-green-800" : "bg-red-100 text-red-800";
                                        String statusIcon = "PRESENT".equals(record.getStatus()) ? "✅" : "❌";
                                %>
                                <tr class="border-b hover:bg-gray-50 transition">
                                    <td class="px-6 py-4 text-sm font-mono text-gray-600"><%= record.getAttendanceId() %></td>
                                    <td class="px-6 py-4 text-sm font-medium text-gray-800"><%= record.getCourseId() %></td>
                                    <td class="px-6 py-4 text-sm text-gray-600"><%= record.getAttendanceDateFormatted() %></td>
                                    <td class="px-6 py-4 text-sm">
                                        <span class="px-3 py-1 rounded-full text-xs font-semibold <%= statusBg %>">
                                            <%= statusIcon %> <%= record.getStatus() %>
                                        </span>
                                    </td>
                                </tr>
                                <%
                                    }
                                %>
                            </tbody>
                        </table>
                    </div>
                </div>
            <%
                } else {
            %>
                <div class="bg-white rounded-lg shadow p-12 text-center">
                    <p class="text-gray-600 text-lg">📋 No attendance records found yet.</p>
                    <p class="text-gray-500 mt-2">Your attendance records will appear here once you start attending classes.</p>
                </div>
            <%
                }
            %>

            <div class="flex gap-4 mt-8">
                <a href="${pageContext.request.contextPath}/dashboard" class="px-6 py-3 bg-gray-300 text-gray-800 rounded-lg hover:bg-gray-400 font-semibold transition">
                    ← Back to Dashboard
                </a>
            </div>
        </main>
    </div>

    <!-- Footer -->
    <footer class="bg-gray-800 text-gray-300 text-center py-6 mt-12 border-t border-gray-700">
        <p>&copy; 2026 SkillHub Training Academy. All rights reserved. | Built with Tailwind CSS</p>
    </footer>
</body>
</html>

