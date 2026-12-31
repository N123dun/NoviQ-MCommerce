<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.vihanga.skillhub.models.Student" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Student - SkillHub Admin</title>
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
                <a href="${pageContext.request.contextPath}/admin-dashboard?action=view-all" class="block px-4 py-2 rounded hover:bg-indigo-800">
                    👥 All Students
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
                <div class="max-w-7xl mx-auto px-6 py-4">
                    <h2 class="text-2xl font-bold text-gray-800">Edit Student</h2>
                </div>
            </div>

            <!-- Content -->
            <div class="max-w-4xl mx-auto px-6 py-8">
                <%
                    Student student = (Student) request.getAttribute("student");
                    if (student != null) {
                %>
                <!-- Form -->
                <div class="bg-white rounded-lg shadow p-8">
                    <form method="POST" action="${pageContext.request.contextPath}/admin-dashboard" class="space-y-6">
                        <input type="hidden" name="action" value="update-student">
                        <input type="hidden" name="id" value="<%= student.getId() %>">

                        <!-- Personal Information -->
                        <div>
                            <h3 class="text-lg font-semibold text-gray-800 mb-4">Personal Information</h3>
                            <div class="grid grid-cols-2 gap-6">
                                <div>
                                    <label class="block text-sm font-medium text-gray-700 mb-2">Student ID</label>
                                    <input type="text" value="<%= student.getStudentId() %>" disabled class="w-full px-4 py-2 border border-gray-300 rounded-lg bg-gray-100">
                                </div>
                                <div>
                                    <label class="block text-sm font-medium text-gray-700 mb-2">Status</label>
                                    <select name="status" class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-indigo-500">
                                        <option value="ACTIVE" <%= "ACTIVE".equals(student.getStatus()) ? "selected" : "" %>>ACTIVE</option>
                                        <option value="INACTIVE" <%= "INACTIVE".equals(student.getStatus()) ? "selected" : "" %>>INACTIVE</option>
                                        <option value="SUSPENDED" <%= "SUSPENDED".equals(student.getStatus()) ? "selected" : "" %>>SUSPENDED</option>
                                    </select>
                                </div>
                                <div>
                                    <label class="block text-sm font-medium text-gray-700 mb-2">First Name *</label>
                                    <input type="text" name="firstName" value="<%= student.getFirstName() %>" required class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-indigo-500">
                                </div>
                                <div>
                                    <label class="block text-sm font-medium text-gray-700 mb-2">Last Name *</label>
                                    <input type="text" name="lastName" value="<%= student.getLastName() %>" required class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-indigo-500">
                                </div>
                                <div>
                                    <label class="block text-sm font-medium text-gray-700 mb-2">Email *</label>
                                    <input type="email" name="email" value="<%= student.getEmail() %>" required class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-indigo-500">
                                </div>
                                <div>
                                    <label class="block text-sm font-medium text-gray-700 mb-2">Phone *</label>
                                    <input type="tel" name="phone" value="<%= student.getPhone() %>" required class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-indigo-500">
                                </div>
                                <div>
                                    <label class="block text-sm font-medium text-gray-700 mb-2">Date of Birth *</label>
                                    <input type="date" name="dateOfBirth" value="<%= student.getDateOfBirth() %>" required class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-indigo-500">
                                </div>
                                <div>
                                    <label class="block text-sm font-medium text-gray-700 mb-2">Gender *</label>
                                    <select name="gender" required class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-indigo-500">
                                        <option value="Male" <%= "Male".equals(student.getGender()) ? "selected" : "" %>>Male</option>
                                        <option value="Female" <%= "Female".equals(student.getGender()) ? "selected" : "" %>>Female</option>
                                        <option value="Other" <%= "Other".equals(student.getGender()) ? "selected" : "" %>>Other</option>
                                    </select>
                                </div>
                            </div>
                        </div>

                        <!-- Address Information -->
                        <div>
                            <h3 class="text-lg font-semibold text-gray-800 mb-4">Address</h3>
                            <div class="grid grid-cols-2 gap-6">
                                <div class="col-span-2">
                                    <label class="block text-sm font-medium text-gray-700 mb-2">Address</label>
                                    <input type="text" name="address" value="<%= student.getAddress() != null ? student.getAddress() : "" %>" class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-indigo-500">
                                </div>
                                <div>
                                    <label class="block text-sm font-medium text-gray-700 mb-2">City</label>
                                    <input type="text" name="city" value="<%= student.getCity() != null ? student.getCity() : "" %>" class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-indigo-500">
                                </div>
                                <div>
                                    <label class="block text-sm font-medium text-gray-700 mb-2">State</label>
                                    <input type="text" name="state" value="<%= student.getState() != null ? student.getState() : "" %>" class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-indigo-500">
                                </div>
                                <div>
                                    <label class="block text-sm font-medium text-gray-700 mb-2">Postal Code</label>
                                    <input type="text" name="postalCode" value="<%= student.getPostalCode() != null ? student.getPostalCode() : "" %>" class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-indigo-500">
                                </div>
                            </div>
                        </div>

                        <!-- Guardian Information -->
                        <div>
                            <h3 class="text-lg font-semibold text-gray-800 mb-4">Guardian Information</h3>
                            <div class="grid grid-cols-2 gap-6">
                                <div>
                                    <label class="block text-sm font-medium text-gray-700 mb-2">Guardian Name</label>
                                    <input type="text" name="guardianName" value="<%= student.getGuardianName() != null ? student.getGuardianName() : "" %>" class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-indigo-500">
                                </div>
                                <div>
                                    <label class="block text-sm font-medium text-gray-700 mb-2">Guardian Phone</label>
                                    <input type="tel" name="guardianPhone" value="<%= student.getGuardianPhone() != null ? student.getGuardianPhone() : "" %>" class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-indigo-500">
                                </div>
                            </div>
                        </div>

                        <!-- Buttons -->
                        <div class="flex gap-4 pt-4">
                            <button type="submit" class="px-6 py-2 bg-indigo-600 text-white rounded-lg hover:bg-indigo-700 font-medium">
                                ✅ Update Student
                            </button>
                            <a href="${pageContext.request.contextPath}/admin-dashboard?action=view-all" class="px-6 py-2 bg-gray-500 text-white rounded-lg hover:bg-gray-600 font-medium">
                                ❌ Cancel
                            </a>
                        </div>
                    </form>
                </div>
                <%
                    } else {
                %>
                <div class="bg-red-100 border border-red-400 text-red-700 p-4 rounded">
                    Student not found
                </div>
                <%
                    }
                %>
            </div>
        </div>
    </div>
</body>
</html>

