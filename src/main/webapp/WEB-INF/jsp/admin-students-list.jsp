<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>All Students - SkillHub Admin</title>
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
                <a href="${pageContext.request.contextPath}/admin-dashboard" class="block px-4 py-2 rounded hover:bg-indigo-800">
                    📊 Dashboard
                </a>
                <a href="${pageContext.request.contextPath}/admin-dashboard?action=view-all" class="block px-4 py-2 rounded bg-indigo-800 hover:bg-indigo-700">
                    👥 All Students
                </a>
                <a href="${pageContext.request.contextPath}/admin-dashboard?action=add" class="block px-4 py-2 rounded hover:bg-indigo-800">
                    ➕ Add Student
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
                    <h2 class="text-2xl font-bold text-gray-800">All Students</h2>
                    <div>
                        <a href="${pageContext.request.contextPath}/admin-dashboard?action=add" class="px-4 py-2 bg-indigo-600 text-white rounded hover:bg-indigo-700">
                            ➕ Add Student
                        </a>
                    </div>
                </div>
            </div>

            <!-- Content -->
            <div class="max-w-7xl mx-auto px-6 py-8">
                <!-- Search Bar -->
                <div class="mb-6 flex gap-2">
                    <form method="GET" action="${pageContext.request.contextPath}/admin-dashboard" class="flex gap-2 w-full">
                        <input type="hidden" name="action" value="search">
                        <input type="text" name="search" placeholder="Search by name..." class="flex-1 px-4 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-indigo-500">
                        <button type="submit" class="px-6 py-2 bg-indigo-600 text-white rounded-lg hover:bg-indigo-700">
                            🔍 Search
                        </button>
                    </form>
                </div>

                <!-- Alerts -->
                <% if (request.getAttribute("message") != null) { %>
                    <div class="mb-4 p-4 bg-green-100 border border-green-400 text-green-700 rounded">
                        <%= request.getAttribute("message") %>
                    </div>
                <% } %>

                <!-- Students Table -->
                <div class="bg-white rounded-lg shadow overflow-hidden">
                    <div class="overflow-x-auto">
                        <table class="w-full">
                            <thead class="bg-gray-100 border-b">
                                <tr>
                                    <th class="px-6 py-3 text-left text-sm font-semibold text-gray-700">ID</th>
                                    <th class="px-6 py-3 text-left text-sm font-semibold text-gray-700">Name</th>
                                    <th class="px-6 py-3 text-left text-sm font-semibold text-gray-700">Email</th>
                                    <th class="px-6 py-3 text-left text-sm font-semibold text-gray-700">Phone</th>
                                    <th class="px-6 py-3 text-left text-sm font-semibold text-gray-700">DOB</th>
                                    <th class="px-6 py-3 text-left text-sm font-semibold text-gray-700">Status</th>
                                    <th class="px-6 py-3 text-left text-sm font-semibold text-gray-700">Actions</th>
                                </tr>
                            </thead>
                            <tbody>
                                <%
                                    java.util.List<com.vihanga.skillhub.models.Student> students =
                                        (java.util.List<com.vihanga.skillhub.models.Student>) request.getAttribute("students");
                                    if (students != null && !students.isEmpty()) {
                                        for (com.vihanga.skillhub.models.Student student : students) {
                                %>
                                <tr class="border-b hover:bg-gray-50">
                                    <td class="px-6 py-4 text-sm font-mono text-gray-600"><%= student.getStudentId() %></td>
                                    <td class="px-6 py-4 text-sm font-medium text-gray-800"><%= student.getFullName() %></td>
                                    <td class="px-6 py-4 text-sm text-gray-600"><%= student.getEmail() %></td>
                                    <td class="px-6 py-4 text-sm text-gray-600"><%= student.getPhone() %></td>
                                    <td class="px-6 py-4 text-sm text-gray-600"><%= student.getDateOfBirth() %></td>
                                    <td class="px-6 py-4 text-sm">
                                        <span class="px-3 py-1 rounded-full text-white text-xs font-semibold
                                            <%= "ACTIVE".equals(student.getStatus()) ? "bg-green-500" : "bg-yellow-500" %>">
                                            <%= student.getStatus() %>
                                        </span>
                                    </td>
                                    <td class="px-6 py-4 text-sm">
                                        <a href="${pageContext.request.contextPath}/admin-dashboard?action=edit&id=<%= student.getId() %>" class="text-indigo-600 hover:underline mr-3">Edit</a>
                                        <a href="${pageContext.request.contextPath}/admin-dashboard?action=delete&id=<%= student.getId() %>" class="text-red-600 hover:underline" onclick="return confirm('Are you sure you want to delete this student?');">Delete</a>
                                    </td>
                                </tr>
                                <%
                                        }
                                    } else {
                                %>
                                <tr>
                                    <td colspan="7" class="px-6 py-10 text-center text-gray-500">
                                        No students found
                                    </td>
                                </tr>
                                <%
                                    }
                                %>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>

