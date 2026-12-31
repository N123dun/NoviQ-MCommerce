# Software Requirements Specification (SRS)
## SkillHub Training Management Portal

**Version:** 1.0  
**Date:** July 12, 2026  
**Author:** Development Team  
**Organization:** SkillHub Training Academy

---

## Table of Contents

1. [Introduction](#introduction)
2. [Scope](#scope)
3. [Functional Requirements](#functional-requirements)
4. [Non-Functional Requirements](#non-functional-requirements)
5. [System Architecture](#system-architecture)
6. [Database Design](#database-design)
7. [User Interface Requirements](#user-interface-requirements)
8. [Security Requirements](#security-requirements)
9. [External Interfaces](#external-interfaces)
10. [Glossary](#glossary)

---

## 1. Introduction

### 1.1 Purpose

The SkillHub Training Management Portal is a web-based application designed to facilitate effective management of training programs, student enrollments, course administration, and attendance tracking for SkillHub Training Academy. The system provides a comprehensive platform for students, trainers, and administrators to interact, access course materials, and track learning progress.

### 1.2 Document Scope

This SRS document defines the complete set of functional and non-functional requirements for the SkillHub Training Management Portal. It serves as a contract between the development team and stakeholders, ensuring all parties understand the system's capabilities and limitations.

### 1.3 Product Scope

The SkillHub Training Management Portal will be developed as a web application using Java-based technologies with a MySql relational database. The system will support multiple user roles with different access levels and capabilities.

### 1.4 Overview

The system will enable:
- User authentication and role-based access control
- Course management and enrollment
- Student information management
- Attendance tracking
- Progress monitoring and reporting
- Dashboard analytics for different user roles

---

## 2. Scope

### 2.1 Included Features

#### 2.1.1 User Management
- User registration (students and new users)
- Authentication and login/logout functionality
- User profile management
- Role-based access control (Student, Trainer, Admin)

#### 2.1.2 Course Management
- Course creation and editing
- Course catalog browsing
- Course capacity management
- Course details view with trainer information
- Multiple courses: Technology, Business, Leadership, Professional Development

#### 2.1.3 Student Management
- Student registration and profile management
- Student demographic information storage
- Guardian contact information
- Student status management (Active, Inactive, Suspended)
- Student account information

#### 2.1.4 Enrollment Management
- Course enrollment for students
- Enrollment tracking and history
- Seat availability management
- Enrollment status updates

#### 2.1.5 Attendance Management
- Attendance record creation and tracking
- Attendance reports by course and student
- Attendance percentage calculation
- Date-based attendance filtering

#### 2.1.6 Dashboard and Reporting
- Student dashboard showing enrolled courses, progress, and attendance
- Admin dashboard with system statistics and management options
- Trainer dashboard with course statistics and attendance overview
- Reports generation for administrators

### 2.2 Excluded Features

- Payment/Billing functionality
- Certificate generation and management
- Email notification system
- Mobile application (web-only)
- Video conferencing integration
- Third-party LMS integration
- Advanced analytics and data mining

### 2.3 Users and Stakeholders

#### 2.3.1 Primary Users
- **Students:** Register, view courses, enroll, track attendance and progress
- **Trainers:** Manage courses, track attendance, view student information
- **Administrators:** Manage users, courses, enrollments, generate reports

#### 2.3.2 Stakeholders
- SkillHub Management
- Training Coordinators
- IT Support Team
- External Auditors (for compliance)

---

## 3. Functional Requirements

### 3.1 Authentication and Authorization

#### FR-3.1.1 User Login
- **Description:** Users must be able to authenticate using username and password
- **Input:** Username, Password
- **Processing:** Validate credentials against user database
- **Output:** Session token or redirect to dashboard/login page
- **Constraints:** Session timeout after 30 minutes of inactivity

#### FR-3.1.2 User Registration
- **Description:** New students/users can register in the system
- **Input:** Username, Password, Full Name, Role
- **Processing:** Validate input, check username uniqueness, create new user record
- **Output:** Confirmation message, redirect to login or dashboard
- **Constraints:** Username must be unique, password minimum 6 characters

#### FR-3.1.3 User Logout
- **Description:** Users can securely logout from the system
- **Input:** Logout request
- **Processing:** Invalidate session, clear session data
- **Output:** Redirect to login page
- **Constraints:** Session must be properly terminated

#### FR-3.1.4 Role-Based Access Control
- **Description:** System enforces role-based access to features
- **Roles:**
  - STUDENT: Access to student dashboard, view courses, enroll, view attendance
  - TRAINER: Access to trainer dashboard, manage courses, view student attendance
  - ADMIN: Access to admin dashboard, full system management
- **Processing:** Check user role before granting access to resources
- **Output:** Allow/Deny access to requested resource

### 3.2 User Management

#### FR-3.2.1 View User Profile
- **Description:** Users can view their profile information
- **Input:** User ID (from session)
- **Processing:** Retrieve user details from database
- **Output:** Display user profile with personal information
- **Constraints:** Users can only view their own profile (except admins)

#### FR-3.2.2 Update User Profile
- **Description:** Users can update their profile information
- **Input:** Updated profile fields
- **Processing:** Validate and update user record
- **Output:** Confirmation message
- **Constraints:** Cannot modify username or role

#### FR-3.2.3 Admin User Management
- **Description:** Administrators can view, create, edit, and delete users
- **Input:** User details or user ID
- **Processing:** Perform CRUD operations on user records
- **Output:** Updated user list or confirmation message
- **Constraints:** Admin cannot delete themselves

### 3.3 Course Management

#### FR-3.3.1 View Course Catalog
- **Description:** All authenticated users can browse available courses
- **Input:** None (or search/filter criteria)
- **Processing:** Retrieve course list from database, apply filters if provided
- **Output:** Display course list with course name, trainer, capacity, and available seats
- **Constraints:** Only show courses with available seats to students

#### FR-3.3.2 View Course Details
- **Description:** Users can view detailed information about a specific course
- **Input:** Course ID
- **Processing:** Retrieve course details and associated information
- **Output:** Display course name, description, trainer name, schedule, capacity, enrolled count
- **Constraints:** Must include trainer and enrollment information

#### FR-3.3.3 Create Course (Admin/Trainer)
- **Description:** Admins and trainers can create new courses
- **Input:** Course ID, Course Name, Trainer ID, Capacity
- **Processing:** Validate input, create course record
- **Output:** Confirmation message with course ID
- **Constraints:** Course ID must be unique, capacity must be positive integer

#### FR-3.3.4 Edit Course (Admin/Trainer)
- **Description:** Admins and trainers can modify existing courses
- **Input:** Course ID, Updated fields
- **Processing:** Validate and update course record
- **Output:** Confirmation message
- **Constraints:** Cannot modify course ID, cannot reduce capacity below enrolled count

#### FR-3.3.5 Delete Course (Admin)
- **Description:** Only admins can delete courses
- **Input:** Course ID
- **Processing:** Delete course and associated records (enrollments, attendance)
- **Output:** Confirmation message
- **Constraints:** Can only delete courses with no enrolled students

### 3.4 Student Management

#### FR-3.4.1 Student Registration
- **Description:** New students can register with personal information
- **Input:** First Name, Last Name, Email, Phone, Date of Birth, Gender, Address, City, State, Postal Code, Guardian Name, Guardian Phone
- **Processing:** Create user account and student profile
- **Output:** Confirmation message with student ID
- **Constraints:** Email must be unique, all required fields must be provided

#### FR-3.4.2 View Student Profile
- **Description:** Students can view their profile information
- **Input:** User ID (from session)
- **Processing:** Retrieve student details
- **Output:** Display student personal information
- **Constraints:** Students can only view their own profile

#### FR-3.4.3 Update Student Information (Admin)
- **Description:** Admins can update student information
- **Input:** Student ID, Updated fields
- **Processing:** Validate and update student record
- **Output:** Confirmation message
- **Constraints:** Cannot modify student ID or enrollment date

#### FR-3.4.4 Student List (Admin)
- **Description:** Admins can view list of all students
- **Input:** Filter criteria (optional: status, enrollment date range)
- **Processing:** Retrieve student list, apply filters
- **Output:** Display paginated list of students with key information
- **Constraints:** Display 20 students per page

#### FR-3.4.5 Change Student Status
- **Description:** Admins can change student status
- **Input:** Student ID, New Status (ACTIVE, INACTIVE, SUSPENDED)
- **Processing:** Update student status
- **Output:** Confirmation message
- **Constraints:** Status must be valid value

### 3.5 Enrollment Management

#### FR-3.5.1 Student Enrollment
- **Description:** Students can enroll in available courses
- **Input:** Course ID
- **Processing:** Check seat availability, create enrollment record
- **Output:** Confirmation message
- **Constraints:** Students cannot enroll in same course twice, course must have available seats

#### FR-3.5.2 View Enrollments
- **Description:** Users can view their course enrollments
- **Input:** User ID (from session)
- **Processing:** Retrieve enrollment records for user
- **Output:** Display list of enrolled courses with status
- **Constraints:** Students see only their enrollments, trainers see their course enrollments, admins see all

#### FR-3.5.3 Enrollment Status Update
- **Description:** Admins can update enrollment status
- **Input:** Enrollment ID, New Status
- **Processing:** Update enrollment record
- **Output:** Confirmation message
- **Constraints:** Valid statuses: ENROLLED, COMPLETED, DROPPED, SUSPENDED

#### FR-3.5.4 Drop Course
- **Description:** Students can drop enrolled courses
- **Input:** Course ID
- **Processing:** Mark enrollment as DROPPED, update course enrolled count
- **Output:** Confirmation message
- **Constraints:** Can only drop active enrollments

### 3.6 Attendance Management

#### FR-3.6.1 Record Attendance
- **Description:** Trainers can record attendance for courses
- **Input:** Course ID, Date, List of student attendance records (Present/Absent/Excused)
- **Processing:** Create/update attendance records
- **Output:** Confirmation message
- **Constraints:** Can only record attendance for past or current date

#### FR-3.6.2 View Attendance Records
- **Description:** Users can view attendance records
- **Input:** User ID, Course ID (optional), Date Range (optional)
- **Processing:** Retrieve attendance records matching criteria
- **Output:** Display attendance records with date, status
- **Constraints:** Students see only their attendance, trainers see their course attendance, admins see all

#### FR-3.6.3 Calculate Attendance Percentage
- **Description:** System automatically calculates attendance percentage
- **Input:** Student ID, Course ID (optional)
- **Processing:** Calculate (present days / total days) * 100
- **Output:** Display attendance percentage
- **Constraints:** Excused absences may count as present (configurable)

#### FR-3.6.4 Attendance Report
- **Description:** Generate attendance reports
- **Input:** Course ID or Student ID, Date Range
- **Processing:** Aggregate attendance data
- **Output:** PDF or printable attendance report
- **Constraints:** Only admins and trainers can generate reports

### 3.7 Dashboard and Reporting

#### FR-3.7.1 Student Dashboard
- **Description:** Display personalized student dashboard
- **Input:** User ID (from session)
- **Processing:** Retrieve student's enrollments, attendance, and profile info
- **Output:** Dashboard showing:
  - Enrolled courses
  - Attendance percentage per course
  - Recent attendance records
  - Profile summary
- **Constraints:** Accessible only to logged-in students

#### FR-3.7.2 Trainer Dashboard
- **Description:** Display trainer dashboard with course management
- **Input:** User ID (from session)
- **Processing:** Retrieve trainer's courses, student counts, attendance summaries
- **Output:** Dashboard showing:
  - List of courses taught
  - Student count per course
  - Average attendance
  - Recent enrollments
- **Constraints:** Accessible only to logged-in trainers

#### FR-3.7.3 Admin Dashboard
- **Description:** Display comprehensive admin dashboard
- **Input:** None (system-wide data)
- **Processing:** Aggregate system statistics
- **Output:** Dashboard showing:
  - Total students, trainers, courses
  - Recent enrollments
  - System health status
  - Quick action links
- **Constraints:** Accessible only to logged-in admins

#### FR-3.7.4 System Reports
- **Description:** Admins can generate various system reports
- **Input:** Report type, Filter criteria, Date range
- **Processing:** Aggregate and format data
- **Output:** Downloadable report (PDF or Excel format)
- **Constraints:** Reports include enrollment, attendance, and student progress

---

## 4. Non-Functional Requirements

### 4.1 Performance Requirements

#### NFR-4.1.1 Response Time
- Page load time should not exceed 3 seconds under normal load
- Database queries should complete within 2 seconds
- Bulk operations (bulk enrollment) should complete within 10 seconds

#### NFR-4.1.2 Concurrent Users
- System should support minimum 100 concurrent users
- System should handle 50 simultaneous database transactions

#### NFR-4.1.3 Availability
- System should have 99% uptime (excluding scheduled maintenance)
- Scheduled maintenance window: Sunday 2:00 AM - 3:00 AM
- Recovery Time Objective (RTO): 4 hours
- Recovery Point Objective (RPO): 1 hour

### 4.2 Scalability Requirements

#### NFR-4.2.1 Horizontal Scalability
- System architecture should support deployment across multiple servers
- Load balancing support for distributed requests

#### NFR-4.2.2 Database Scalability
- Database should support up to 1 million records
- Indexing strategy for efficient querying of large datasets

### 4.3 Usability Requirements

#### NFR-4.3.1 User Interface
- UI should be intuitive and user-friendly
- Support for multiple screen sizes (responsive design)
- Consistent navigation and UI components

#### NFR-4.3.2 Accessibility
- Follow WCAG 2.1 Level AA standards
- Support for keyboard navigation
- Proper contrast ratios for text and backgrounds

#### NFR-4.3.3 Localization
- Support for English language (minimum)
- Date and number formatting for local context

### 4.4 Reliability Requirements

#### NFR-4.4.1 Data Backup
- Automatic daily backups
- Backup retention for minimum 30 days
- Backup verification and restoration testing monthly

#### NFR-4.4.2 Error Handling
- Graceful error messages without technical jargon
- Error logging for debugging and monitoring
- User notification for system errors

### 4.5 Maintainability Requirements

#### NFR-4.5.1 Code Quality
- Follow MVC architectural pattern
- Code documentation and comments
- Unit test coverage minimum 70%

#### NFR-4.5.2 System Documentation
- API documentation
- Database schema documentation
- Administrator manual
- User guide

### 4.6 Portability Requirements

#### NFR-4.6.1 Platform Independence
- Should run on Windows, Linux, and macOS
- Java-based technology for cross-platform compatibility
- Browser support: Chrome, Firefox, Safari, Edge (latest versions)

#### NFR-4.6.2 Database Portability
- Currently MySQL 8.0+
- Should be adaptable to other RDBMS systems

---

## 5. System Architecture

### 5.1 Architectural Overview

The SkillHub Training Management Portal follows a **Model-View-Controller (MVC)** architecture with:

- **Presentation Layer:** JSP pages with HTML, CSS, JavaScript
- **Business Logic Layer:** Java Servlets and Service classes
- **Data Access Layer:** DAO (Data Access Objects) pattern using Hibernate ORM
- **Database Layer:** MySQL relational database

### 5.2 Technology Stack

| Component | Technology | Version |
|-----------|-----------|---------|
| Backend | Java | 11+ |
| Web Framework | Servlet/JSP | 4.0 |
| ORM | Hibernate | 5.6.15 |
| Database | MySQL | 8.0.33 |
| Build Tool | Maven | 3.6+ |
| Application Server | Tomcat | 9.0.88 |
| Frontend | HTML5, CSS3, Tailwind CSS | Latest |
| JavaScript | Vanilla JS | ES6+ |

### 5.3 Component Diagram

```
┌─────────────────────────────────────────────────────┐
│              Presentation Layer                     │
│   (JSP, HTML, CSS, JavaScript - UI Components)      │
└────────────────┬────────────────────────────────────┘
                 │
┌─────────────────────────────────────────────────────┐
│         Application/Business Logic Layer             │
│   (Servlets, Filters, Listeners, Services)          │
└────────────────┬────────────────────────────────────┘
                 │
┌─────────────────────────────────────────────────────┐
│            Data Access Layer                        │
│   (DAO Classes, Hibernate ORM, Models)              │
└────────────────┬────────────────────────────────────┘
                 │
┌─────────────────────────────────────────────────────┐
│            Database Layer                           │
│   (MySQL Database - Tables, Indexes, Relationships) │
└─────────────────────────────────────────────────────┘
```

### 5.4 Key Components

#### 5.4.1 Servlets
- `IndexServlet` - Handles root path requests
- `LoginServlet` - Authentication handling
- `LogoutServlet` - Session termination
- `DashboardServlet` - Dashboard rendering
- `CourseServlet` - Course management
- `EnrollmentServlet` - Enrollment operations
- `AttendanceServlet` - Attendance management
- `AdminDashboardServlet` - Admin operations
- `StudentRegistrationServlet` - Student registration

#### 5.4.2 Filters
- `AuthenticationFilter` - Security and access control

#### 5.4.3 Listeners
- `AppInitializationListener` - Application startup and initialization

#### 5.4.4 Data Models (Entities)
- `User` - User accounts (Students, Trainers, Admins)
- `Student` - Extended student information
- `Course` - Course details
- `Enrollment` - Course enrollments
- `Attendance` - Attendance records

#### 5.4.5 DAO Classes
- `BaseDAO` - Abstract base class with common operations
- `UserDAO` - User data operations
- `StudentDAO` - Student data operations

---

## 6. Database Design

### 6.1 Database Schema

#### Table: users
```sql
CREATE TABLE users (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    full_name VARCHAR(255),
    role VARCHAR(50) NOT NULL,  -- STUDENT, TRAINER, ADMIN
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_username (username)
);
```

#### Table: students
```sql
CREATE TABLE students (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    student_id VARCHAR(50) NOT NULL UNIQUE,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20) NOT NULL,
    address VARCHAR(255),
    city VARCHAR(100),
    state VARCHAR(100),
    postal_code VARCHAR(20),
    date_of_birth VARCHAR(20) NOT NULL,
    gender VARCHAR(10) NOT NULL,
    guardian_name VARCHAR(255),
    guardian_phone VARCHAR(20),
    enrollment_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) DEFAULT 'ACTIVE',  -- ACTIVE, INACTIVE, SUSPENDED
    INDEX idx_student_id (student_id),
    INDEX idx_email (email),
    INDEX idx_status (status)
);
```

#### Table: courses
```sql
CREATE TABLE courses (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    course_id VARCHAR(50) NOT NULL UNIQUE,
    course_name VARCHAR(255) NOT NULL,
    trainer_id VARCHAR(100),
    capacity INT NOT NULL,
    enrolled_count INT DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_course_id (course_id),
    INDEX idx_trainer_id (trainer_id)
);
```

#### Table: enrollments
```sql
CREATE TABLE enrollments (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    student_id BIGINT NOT NULL,
    course_id BIGINT NOT NULL,
    status VARCHAR(50) DEFAULT 'ENROLLED',  -- ENROLLED, COMPLETED, DROPPED, SUSPENDED
    enrollment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    completion_date TIMESTAMP NULL,
    FOREIGN KEY (student_id) REFERENCES students(id),
    FOREIGN KEY (course_id) REFERENCES courses(id),
    UNIQUE KEY unique_enrollment (student_id, course_id),
    INDEX idx_student_id (student_id),
    INDEX idx_course_id (course_id)
);
```

#### Table: attendance
```sql
CREATE TABLE attendance (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    student_id BIGINT NOT NULL,
    course_id BIGINT NOT NULL,
    attendance_date DATE NOT NULL,
    status VARCHAR(50) DEFAULT 'PRESENT',  -- PRESENT, ABSENT, EXCUSED
    remarks VARCHAR(255),
    recorded_by VARCHAR(100),
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (student_id) REFERENCES students(id),
    FOREIGN KEY (course_id) REFERENCES courses(id),
    UNIQUE KEY unique_attendance (student_id, course_id, attendance_date),
    INDEX idx_student_id (student_id),
    INDEX idx_course_id (course_id),
    INDEX idx_date (attendance_date)
);
```

### 6.2 Entity Relationships

```
User (1) ──── (Many) Student
User (1) ──── (Many) Enrollment (as Student)
User (1) ──── (Many) Course (as Trainer)
Course (1) ── (Many) Enrollment
Course (1) ── (Many) Attendance
Student (1) ─ (Many) Enrollment
Student (1) ─ (Many) Attendance
```

### 6.3 Indexing Strategy

- Primary keys for fast retrieval
- Unique indexes for username, student_id, course_id, email
- Foreign key indexes for relationship queries
- Date indexes for attendance queries

---

## 7. User Interface Requirements

### 7.1 UI Pages

#### 7.1.1 Public Pages
- **index.jsp** - Landing/Home page
- **login.jsp** - User login page
- **student-register.jsp** - Student registration page

#### 7.1.2 Student Pages
- **dashboard.jsp** - Student dashboard
- **courses.jsp** - Course catalog
- **courseDetails.jsp** - Course details view
- **enrollmentForm.jsp** - Course enrollment form
- **enrollments.jsp** - Enrolled courses list
- **attendance.jsp** - Student's attendance view

#### 7.1.3 Admin Pages
- **admin-dashboard.jsp** - Admin overview
- **admin-students-list.jsp** - All students management
- **admin-add-student.jsp** - Add new student form
- **admin-edit-student.jsp** - Edit student form

#### 7.1.4 Error Pages
- **error404.jsp** - Page not found
- **error500.jsp** - Server error

### 7.2 UI Design Principles

- **Responsive Design:** Support desktop, tablet, and mobile screens
- **Accessibility:** WCAG 2.1 Level AA compliance
- **Consistency:** Uniform styling and navigation patterns
- **Performance:** Optimized images and minimized assets
- **User Experience:** Intuitive navigation and clear call-to-action buttons

### 7.3 Navigation Structure

```
├── Public
│   ├── Index/Home
│   ├── Login
│   └── Register
├── Student
│   ├── Dashboard
│   ├── Courses
│   ├── Enrollments
│   └── Attendance
├── Trainer
│   ├── Dashboard
│   ├── My Courses
│   └── Attendance Management
└── Admin
    ├── Dashboard
    ├── User Management
    ├── Course Management
    ├── Student Management
    ├── Enrollment Management
    └── Reports
```

---

## 8. Security Requirements

### 8.1 Authentication

#### SR-8.1.1 Login Mechanism
- Username and password-based authentication
- Session-based token management
- Session timeout after 30 minutes of inactivity
- Secure password storage using hashing (bcrypt recommended)

#### SR-8.1.2 Password Policy
- Minimum 6 characters
- Should contain alphanumeric characters
- Password reset functionality via email (future enhancement)

### 8.2 Authorization

#### SR-8.2.1 Role-Based Access Control (RBAC)
- Three roles: STUDENT, TRAINER, ADMIN
- Each role has specific permissions
- Resources are protected based on user role

#### SR-8.2.2 Access Control Rules
| Resource | STUDENT | TRAINER | ADMIN |
|----------|---------|---------|-------|
| View Personal Dashboard | ✓ | ✓ | ✓ |
| View Course Catalog | ✓ | ✓ | ✓ |
| Enroll in Courses | ✓ | ✗ | ✗ |
| View Attendance | ✓ | ✓ | ✓ |
| Record Attendance | ✗ | ✓ | ✓ |
| Manage Users | ✗ | ✗ | ✓ |
| Manage Courses | ✗ | ✓ | ✓ |
| Generate Reports | ✗ | ✓ | ✓ |

### 8.3 Data Protection

#### SR-8.3.1 Data Privacy
- Encrypt sensitive data in transit (HTTPS/TLS)
- Personal information access limited to authorized users
- Data retention policies for deleted records

#### SR-8.3.2 Input Validation
- All user inputs must be validated for type and length
- SQL injection prevention using parameterized queries
- XSS prevention through output encoding

#### SR-8.3.3 CSRF Protection
- CSRF tokens for form submissions
- Same-site cookie attributes

### 8.4 Audit and Logging

#### SR-8.4.1 Audit Trail
- Log all user login/logout activities
- Log sensitive operations (enrollment, attendance changes)
- Log administrative actions

#### SR-8.4.2 System Logs
- Application error logs with timestamps
- Database query logs for debugging
- Log retention: minimum 90 days

### 8.5 Infrastructure Security

#### SR-8.5.1 Server Security
- Running on secure server with firewall
- Regular security updates and patches
- Intrusion detection system (future enhancement)

#### SR-8.5.2 Database Security
- Secure database credentials
- Database encryption at rest (future enhancement)
- Regular backups with encryption

---

## 9. External Interfaces

### 9.1 User Interfaces

#### 9.1.1 Web Browser Interface
- Input: HTTP requests from web browsers
- Output: HTML, CSS, JavaScript responses
- Protocol: HTTP/HTTPS (port 8080 for development, 80/443 for production)

### 9.2 Hardware Interfaces

#### 9.2.1 Keyboard and Mouse
- Standard input devices for data entry and navigation

### 9.3 Software Interfaces

#### 9.3.1 Database Interface
- MySQL 8.0.33 via JDBC driver
- Connection pooling for performance

#### 9.3.2 Java Virtual Machine
- Java 11+ runtime environment
- JVM memory requirements: minimum 512MB, recommended 2GB

### 9.4 Communication Interfaces

#### 9.4.1 Network Communication
- TCP/IP protocol for communication
- HTTP/HTTPS for web requests

---

## 10. Glossary

| Term | Definition |
|------|-----------|
| **RBAC** | Role-Based Access Control - System that restricts system access based on user roles |
| **DAO** | Data Access Object - Design pattern for database operations abstraction |
| **ORM** | Object-Relational Mapping - Technique to map objects to database records |
| **MVC** | Model-View-Controller - Architectural pattern separating concerns |
| **JSP** | Java Server Pages - Server-side template technology |
| **Servlet** | Java component that extends server capability to generate web content |
| **Session** | Temporary interaction period between client and server |
| **Authentication** | Process of verifying user identity |
| **Authorization** | Process of granting permissions to authenticated users |
| **Enrollment** | Process of student registering for a course |
| **Attendance** | Record of presence/absence in classes |
| **JDBC** | Java Database Connectivity - API for database access |
| **HTTP** | HyperText Transfer Protocol - Protocol for data transmission |
| **HTTPS** | HTTP Secure - Encrypted HTTP protocol |
| **SQL Injection** | Security vulnerability from improper SQL query handling |
| **XSS** | Cross-Site Scripting - Security vulnerability from unvalidated input |
| **CSRF** | Cross-Site Request Forgery - Security vulnerability from unauthorized actions |
| **RTO** | Recovery Time Objective - Target time to restore service |
| **RPO** | Recovery Point Objective - Maximum acceptable data loss |
| **WCAG** | Web Content Accessibility Guidelines - Accessibility standards |

---

## Document Approval

| Role | Name | Date | Signature |
|------|------|------|-----------|
| Project Manager | - | - | - |
| Technical Lead | - | - | - |
| Client Representative | - | - | - |

---

## Document Version History

| Version | Date | Author | Changes |
|---------|------|--------|---------|
| 1.0 | 2026-07-12 | Development Team | Initial SRS Document |

---

**End of Document**

