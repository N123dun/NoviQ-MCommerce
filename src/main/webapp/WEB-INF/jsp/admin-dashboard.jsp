<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - SkillHub</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-50">
    <div class="min-h-screen flex">
        <!-- Sidebar -->
        <div class="w-64 bg-indigo-900 text-white p-6 shadow-lg">
            <div class="mb-8">
                <h1 class="text-2xl font-bold">SkillHub</h1>
                <p class="text-indigo-200 text-sm">Admin Panel</p>
            </div>

            <nav class="space-y-4">
                <a href="${pageContext.request.contextPath}/admin-dashboard" class="block px-4 py-2 rounded bg-indigo-800 hover:bg-indigo-700">
                    📊 Dashboard
                </a>
                <a href="${pageContext.request.contextPath}/admin-dashboard?action=view-all" class="block px-4 py-2 rounded hover:bg-indigo-800">
                    👥 All Students
                </a>
                <a href="${pageContext.request.contextPath}/admin-dashboard?action=add" class="block px-4 py-2 rounded hover:bg-indigo-800">
                    ➕ Add Student
                </a>
                <a href="${pageContext.request.contextPath}/dashboard" class="block px-4 py-2 rounded hover:bg-indigo-800">
                    📚 Courses
                </a>
                <a href="${pageContext.request.contextPath}/logout" class="block px-4 py-2 rounded hover:bg-red-600 mt-8">
                    🚪 Logout
                </a>
            </nav>
        </div>

        <!-- Main Content -->
        <div class="flex-1">
            <!-- Header -->
            <div class="bg-white shadow">
                <div class="max-w-7xl mx-auto px-6 py-4 flex justify-between items-center">
                    <h2 class="text-2xl font-bold text-gray-800">Admin Dashboard</h2>
                    <div>
                        <span class="text-gray-600">Welcome, <strong>${username}</strong></span>
                    </div>
                </div>
            </div>

            <!-- Content -->
            <div class="max-w-7xl mx-auto px-6 py-8">
                <!-- Alerts -->
                <% if (request.getAttribute("message") != null) { %>
                    <div class="mb-4 p-4 bg-green-100 border border-green-400 text-green-700 rounded">
                        <%= request.getAttribute("message") %>
                    </div>
                <% } %>

                <% if (request.getAttribute("error") != null) { %>
                    <div class="mb-4 p-4 bg-red-100 border border-red-400 text-red-700 rounded">
                        <%= request.getAttribute("error") %>
                    </div>
                <% } %>

                <!-- Statistics Cards -->
                <div class="grid grid-cols-1 md:grid-cols-3 gap-6 mb-8">
                    <div class="bg-white rounded-lg shadow p-6 border-l-4 border-indigo-500">
                        <div class="flex items-center">
                            <div class="text-4xl font-bold text-indigo-600">${totalStudents}</div>
                            <div class="ml-4">
                                <p class="text-gray-500 text-sm">Total Students</p>
                                <p class="text-gray-700 font-semibold">Registered</p>
                            </div>
                        </div>
                    </div>

                    <div class="bg-white rounded-lg shadow p-6 border-l-4 border-green-500">
                        <div class="flex items-center">
                            <div class="text-4xl font-bold text-green-600">${activeStudents}</div>
                            <div class="ml-4">
                                <p class="text-gray-500 text-sm">Active Students</p>
                                <p class="text-gray-700 font-semibold">Currently Enrolled</p>
                            </div>
                        </div>
                    </div>

                    <div class="bg-white rounded-lg shadow p-6 border-l-4 border-amber-500">
                        <div class="flex items-center">
                            <div class="text-4xl font-bold text-amber-600">12</div>
                            <div class="ml-4">
                                <p class="text-gray-500 text-sm">Courses</p>
                                <p class="text-gray-700 font-semibold">Available</p>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Action Buttons -->
                <div class="mb-8 flex gap-4">
                    <a href="${pageContext.request.contextPath}/admin-dashboard?action=add" class="px-6 py-2 bg-indigo-600 text-white rounded-lg hover:bg-indigo-700">
                        ➕ Add New Student
                    </a>
                    <a href="${pageContext.request.contextPath}/register-student" class="px-6 py-2 bg-green-600 text-white rounded-lg hover:bg-green-700">
                        📝 Student Registration
                    </a>
                </div>

                <!-- Recent Students Table -->
                <div class="bg-white rounded-lg shadow overflow-hidden">
                    <div class="px-6 py-4 border-b border-gray-200">
                        <h3 class="text-lg font-semibold text-gray-800">Recent Students</h3>
                    </div>
                    <div class="overflow-x-auto">
                        <table class="w-full">
                            <thead class="bg-gray-100 border-b">
                                <tr>
                                    <th class="px-6 py-3 text-left text-sm font-semibold text-gray-700">Student ID</th>
                                    <th class="px-6 py-3 text-left text-sm font-semibold text-gray-700">Name</th>
                                    <th class="px-6 py-3 text-left text-sm font-semibold text-gray-700">Email</th>
                                    <th class="px-6 py-3 text-left text-sm font-semibold text-gray-700">Phone</th>
                                    <th class="px-6 py-3 text-left text-sm font-semibold text-gray-700">Status</th>
                                    <th class="px-6 py-3 text-left text-sm font-semibold text-gray-700">Actions</th>
                                </tr>
                            </thead>
                            <tbody>
                                <%
                                    java.util.List<com.vihanga.skillhub.models.Student> students =
                                        (java.util.List<com.vihanga.skillhub.models.Student>) request.getAttribute("students");
                                    if (students != null && !students.isEmpty()) {
                                        int count = 0;
                                        for (com.vihanga.skillhub.models.Student student : students) {
                                            if (count++ >= 5) break;
                                %>
                                <tr class="border-b hover:bg-gray-50">
                                    <td class="px-6 py-4 text-sm font-mono"><%= student.getStudentId() %></td>
                                    <td class="px-6 py-4 text-sm"><%= student.getFullName() %></td>
                                    <td class="px-6 py-4 text-sm"><%= student.getEmail() %></td>
                                    <td class="px-6 py-4 text-sm"><%= student.getPhone() %></td>
                                    <td class="px-6 py-4 text-sm">
                                        <span class="px-2 py-1 rounded text-white text-xs bg-green-500"><%= student.getStatus() %></span>
                                    </td>
                                    <td class="px-6 py-4 text-sm">
                                        <a href="${pageContext.request.contextPath}/admin-dashboard?action=edit&id=<%= student.getId() %>" class="text-indigo-600 hover:underline mr-2">Edit</a>
                                        <a href="${pageContext.request.contextPath}/admin-dashboard?action=delete&id=<%= student.getId() %>" class="text-red-600 hover:underline" onclick="return confirm('Delete this student?')">Delete</a>
                                    </td>
                                </tr>
                                <%
                                        }
                                    } else {
                                %>
                                <tr>
                                    <td colspan="6" class="px-6 py-4 text-center text-gray-500">No students found</td>
                                </tr>
                                <%
                                    }
                                %>
                            </tbody>
                        </table>
                    </div>
                    <div class="px-6 py-4 border-t text-right">
                        <a href="${pageContext.request.contextPath}/admin-dashboard?action=view-all" class="text-indigo-600 hover:underline">View All Students →</a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>

