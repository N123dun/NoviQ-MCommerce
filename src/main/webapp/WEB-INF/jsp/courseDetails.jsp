<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.vihanga.skillhub.models.Course" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Course Details - SkillHub Portal</title>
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
                <h1 class="text-white text-2xl font-bold">📖 Course Details</h1>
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
                <a href="${pageContext.request.contextPath}/attendance" class="block px-4 py-2 text-gray-700 hover:bg-gray-100 rounded-lg transition">✅ Attendance</a>
            </nav>
        </aside>

        <!-- Main Content -->
        <main class="flex-1 p-8">
            <%
                Course course = (Course) request.getAttribute("course");
                if (course != null) {
            %>
                <div class="max-w-3xl">
                    <div class="mb-8">
                        <h2 class="text-4xl font-bold text-gray-800"><%= course.getCourseName() %></h2>
                        <p class="text-gray-600 mt-2">Course ID: <span class="font-mono text-gray-700"><%= course.getCourseId() %></span></p>
                    </div>

                    <!-- Course Details Card -->
                    <div class="bg-white rounded-lg shadow-lg p-8 mb-8">
                        <h3 class="text-2xl font-bold text-gray-800 mb-6">Course Information</h3>

                        <div class="grid grid-cols-2 gap-6 mb-6">
                            <div class="bg-gray-50 p-4 rounded-lg">
                                <p class="text-gray-600 text-sm mb-1">Trainer ID</p>
                                <p class="text-2xl font-bold text-indigo-600"><%= course.getTrainerId() %></p>
                            </div>
                            <div class="bg-gray-50 p-4 rounded-lg">
                                <p class="text-gray-600 text-sm mb-1">Course Capacity</p>
                                <p class="text-2xl font-bold text-indigo-600"><%= course.getCapacity() %> seats</p>
                            </div>
                            <div class="bg-gray-50 p-4 rounded-lg">
                                <p class="text-gray-600 text-sm mb-1">Currently Enrolled</p>
                                <p class="text-2xl font-bold text-blue-600"><%= course.getEnrolledCount() %></p>
                            </div>
                            <div class="bg-gray-50 p-4 rounded-lg">
                                <p class="text-gray-600 text-sm mb-1">Available Seats</p>
                                <p class="text-2xl font-bold text-green-600"><%= course.getAvailableSeats() %></p>
                            </div>
                        </div>

                        <!-- Status Section -->
                        <div class="border-t pt-6">
                            <h3 class="text-lg font-semibold text-gray-800 mb-4">Status</h3>
                            <% if (course.getAvailableSeats() > 0) { %>
                                <div class="p-4 bg-green-50 border border-green-200 rounded-lg flex items-center justify-between">
                                    <div class="flex items-center">
                                        <span class="text-3xl mr-3">✅</span>
                                        <div>
                                            <p class="font-semibold text-green-800">Course Available</p>
                                            <p class="text-green-700 text-sm"><%= course.getAvailableSeats() %> seats available for enrollment</p>
                                        </div>
                                    </div>
                                </div>
                            <% } else { %>
                                <div class="p-4 bg-red-50 border border-red-200 rounded-lg flex items-center justify-between">
                                    <div class="flex items-center">
                                        <span class="text-3xl mr-3">❌</span>
                                        <div>
                                            <p class="font-semibold text-red-800">Course Full</p>
                                            <p class="text-red-700 text-sm">All seats are currently taken</p>
                                        </div>
                                    </div>
                                </div>
                            <% } %>
                        </div>
                    </div>

                    <!-- Action Buttons -->
                    <div class="flex gap-4">
                        <% if (course.getAvailableSeats() > 0) { %>
                            <form method="POST" action="${pageContext.request.contextPath}/enrollment" class="flex-1">
                                <input type="hidden" name="courseId" value="<%= course.getCourseId() %>">
                                <button type="submit" class="w-full px-6 py-3 bg-indigo-600 text-white rounded-lg hover:bg-indigo-700 font-semibold transition">
                                    ✅ Enroll in This Course
                                </button>
                            </form>
                        <% } %>
                        <a href="${pageContext.request.contextPath}/courses" class="flex-1 px-6 py-3 bg-gray-300 text-gray-800 rounded-lg hover:bg-gray-400 font-semibold transition text-center">
                            ← Back to Courses
                        </a>
                    </div>
                </div>
            <%
                } else {
            %>
                <div class="bg-white rounded-lg shadow p-12 text-center">
                    <p class="text-red-600 text-lg font-semibold">❌ Course Not Found</p>
                    <p class="text-gray-500 mt-2">The course you are looking for does not exist.</p>
                    <a href="${pageContext.request.contextPath}/courses" class="inline-block mt-6 px-6 py-3 bg-indigo-600 text-white rounded-lg hover:bg-indigo-700 font-semibold transition">
                        ← Back to Courses
                    </a>
                </div>
            <%
                }
            %>
        </main>
    </div>

    <!-- Footer -->
    <footer class="bg-gray-800 text-gray-300 text-center py-6 mt-12 border-t border-gray-700">
        <p>&copy; 2026 SkillHub Training Academy. All rights reserved. | Built with Tailwind CSS</p>
    </footer>
</body>
</html>

