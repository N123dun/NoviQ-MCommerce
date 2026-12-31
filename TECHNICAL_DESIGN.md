# Technical Design Document
## SkillHub Training Management Portal

**Version:** 1.0  
**Date:** July 12, 2026

---

## 1. System Architecture Detailed Design

### 1.1 Three-Tier Architecture

The SkillHub system follows a classic three-tier web application architecture:

```
┌──────────────────────────────────────────────┐
│          PRESENTATION TIER                   │
│  (Web Browser - HTML, CSS, JavaScript)       │
└────────────────────┬─────────────────────────┘
                     │ HTTP/HTTPS
┌────────────────────┴─────────────────────────┐
│        APPLICATION TIER                      │
│  ┌──────────────────────────────────────┐   │
│  │  Servlets & JSP Controllers          │   │
│  ├──────────────────────────────────────┤   │
│  │  Business Logic Layer                │   │
│  │  - Service Classes                   │   │
│  │  - Authentication & Authorization    │   │
│  │  - Validation & Processing           │   │
│  ├──────────────────────────────────────┤   │
│  │  Data Access Layer (DAO)             │   │
│  │  - User, Student, Course DAOs        │   │
│  │  - Enrollment, Attendance DAOs       │   │
│  │  - Hibernate ORM Integration         │   │
│  └──────────────────────────────────────┘   │
└────────────────────┬─────────────────────────┘
                     │ JDBC
┌────────────────────┴─────────────────────────┐
│         DATA TIER                            │
│  ┌──────────────────────────────────────┐   │
│  │     MySQL Database                   │   │
│  │  - Tables & Schemas                  │   │
│  │  - Indexes & Relationships           │   │
│  │  - Data Persistence                  │   │
│  └──────────────────────────────────────┘   │
└──────────────────────────────────────────────┘
```

### 1.2 Request Processing Flow

```
Browser Request
    │
    ▼
HttpServlet Filter (AuthenticationFilter)
    │
    ├─► Check if public URL
    │   ├─► Yes: Continue
    │   └─► No: Check session
    │
    ▼
HttpServlet (e.g., LoginServlet, CourseServlet)
    │
    ├─► Validate Request
    ├─► Extract Parameters
    ├─► Call DAO/Service Layer
    │
    ▼
Data Access Object (DAO)
    │
    ├─► Hibernate ORM Mapping
    ├─► Execute SQL Queries
    ├─► Return Objects
    │
    ▼
Database (MySQL)
    │
    └─► Return Data
        │
        ▼
    JSP View
        │
        ▼
    HTML Response to Browser
```

---

## 2. Component Specifications

### 2.1 Servlet Specifications

#### 2.1.1 IndexServlet
```
Purpose: Handle root path requests and serve homepage
Request Mapping: / 
HTTP Method: GET
Flow:
  1. Receives request to "/"
  2. Forwards to index.jsp
  3. Returns rendered HTML page
Response: index.jsp content
```

#### 2.1.2 LoginServlet
```
Purpose: Handle user authentication
Request Mapping: /login
HTTP Methods: GET, POST
GET Flow:
  1. Return login form (login.jsp)
POST Flow:
  1. Extract username and password from request
  2. Query UserDAO to validate credentials
  3. If valid:
     - Create HttpSession
     - Store user object in session
     - Redirect to role-specific dashboard
  4. If invalid:
     - Store error message in request
     - Forward to login page
Response: JSON with status or JSP redirect
```

#### 2.1.3 LogoutServlet
```
Purpose: Handle user session termination
Request Mapping: /logout
HTTP Method: GET
Flow:
  1. Get current session
  2. Invalidate session
  3. Clear session attributes
  4. Redirect to login page
Response: Redirect to /login
```

#### 2.1.4 CourseServlet
```
Purpose: Manage course operations
Request Mapping: /courses
HTTP Methods: GET, POST
GET Flow:
  1. Get course list from database
  2. Pass to courses.jsp for rendering
POST Flow (Admin/Trainer):
  1. Extract course data from request
  2. Validate input
  3. Call CourseDAO to save/update
  4. Return success response
Response: JSP page or JSON
```

#### 2.1.5 EnrollmentServlet
```
Purpose: Handle course enrollment operations
Request Mapping: /enrollment
HTTP Methods: GET, POST, DELETE
GET Flow:
  1. Get student enrollments from database
  2. Display enrollment list
POST Flow (Enroll):
  1. Extract course ID and student ID
  2. Check seat availability
  3. Check for duplicate enrollment
  4. Create enrollment record
  5. Update course enrolled count
DELETE Flow (Drop):
  1. Delete enrollment record
  2. Update course enrolled count
Response: JSON success/error message
```

#### 2.1.6 AttendanceServlet
```
Purpose: Handle attendance recording and retrieval
Request Mapping: /attendance
HTTP Methods: GET, POST
GET Flow:
  1. Get attendance records for user
  2. Calculate attendance percentage
  3. Display attendance view
POST Flow:
  1. Extract attendance data from request
  2. Validate attendance entries
  3. Save to database via AttendanceDAO
  4. Return confirmation
Response: JSON or JSP attendance view
```

#### 2.1.7 AdminDashboardServlet
```
Purpose: Provide admin system management interface
Request Mapping: /admin-dashboard
HTTP Method: GET
Prerequisites: User role must be ADMIN
Flow:
  1. Get system statistics
  2. Get recent activities
  3. Pass data to admin dashboard JSP
Response: admin-dashboard.jsp with data
```

#### 2.1.8 StudentRegistrationServlet
```
Purpose: Handle new student registration
Request Mapping: /register-student
HTTP Methods: GET, POST
GET Flow:
  1. Display registration form
POST Flow:
  1. Extract student information
  2. Validate all required fields
  3. Check for duplicate email/username
  4. Create User record
  5. Create Student record
  6. Generate Student ID
  7. Send confirmation
Response: Confirmation message or error
```

### 2.2 Filter Specifications

#### 2.2.1 AuthenticationFilter
```
Purpose: Enforce authentication and authorization
Filter Mapping: /*
Execution Order: First in filter chain
Flow:
  1. Extract requestURI from HttpServletRequest
  2. Check if URL is public (login, register, static files)
  3. If public: Continue to next filter
  4. If protected:
     a. Get current session
     b. Check if session exists and has user attribute
     c. If valid: Continue
     d. If invalid: Redirect to login
Response: Forward to next filter or redirect
Configuration:
  - Public URLs: /, /login, /register-student, /index.jsp, static files
  - Protected URLs: All others require authentication
```

### 2.3 Listener Specifications

#### 2.3.1 AppInitializationListener
```
Purpose: Initialize application on startup
Event: ServletContextEvent (contextInitialized)
Flow:
  1. On Application Start:
     a. Initialize database with demo data
     b. Create default admin user if not exists
     c. Create demo students
     d. Create sample courses
     e. Initialize application collections
  2. Log initialization status
Responsibilities:
  - Database seeding
  - Application context setup
  - Resource initialization
```

---

## 3. Data Access Layer (DAO) Design

### 3.1 BaseDAO - Abstract Base Class

```java
public abstract class BaseDAO<T> {
    protected SessionFactory sessionFactory;
    
    public void saveOrUpdate(T entity) {
        // Implementation
    }
    
    public void delete(T entity) {
        // Implementation
    }
    
    public T findById(Long id) {
        // Implementation
    }
    
    public List<T> findAll() {
        // Implementation
    }
}
```

**Responsibilities:**
- Generic CRUD operations
- Session management
- Hibernate integration
- Exception handling
- Transaction management

### 3.2 UserDAO

```java
public class UserDAO extends BaseDAO<User> {
    public User getByUsername(String username);
    public List<User> getByRole(String role);
    public User authenticate(String username, String password);
}
```

**Responsibilities:**
- User authentication
- User CRUD operations
- User retrieval by various criteria

### 3.3 StudentDAO

```java
public class StudentDAO extends BaseDAO<Student> {
    public Student getByStudentId(String studentId);
    public Student getByEmail(String email);
    public List<Student> getByStatus(String status);
}
```

**Responsibilities:**
- Student profile management
- Student retrieval
- Student status management

### 3.4 CourseDAO

```java
public class CourseDAO extends BaseDAO<Course> {
    public Course getByCourseId(String courseId);
    public List<Course> getByTrainer(String trainerId);
    public List<Course> getAvailableCourses();
}
```

**Responsibilities:**
- Course management
- Course availability checks
- Trainer course retrieval

### 3.5 EnrollmentDAO

```java
public class EnrollmentDAO extends BaseDAO<Enrollment> {
    public List<Enrollment> getByStudent(Long studentId);
    public List<Enrollment> getByCourse(Long courseId);
    public Enrollment findEnrollment(Long studentId, Long courseId);
}
```

**Responsibilities:**
- Enrollment record management
- Student enrollment retrieval
- Course enrollment retrieval

### 3.6 AttendanceDAO

```java
public class AttendanceDAO extends BaseDAO<Attendance> {
    public List<Attendance> getByStudent(Long studentId, Date from, Date to);
    public List<Attendance> getByCourse(Long courseId, Date from, Date to);
    public double getAttendancePercentage(Long studentId, Long courseId);
}
```

**Responsibilities:**
- Attendance record management
- Attendance calculation
- Attendance reporting

---

## 4. Object-Relational Mapping (Hibernate) Configuration

### 4.1 Hibernate Configuration File (hibernate.cfg.xml)

```xml
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE hibernate-configuration PUBLIC
    "-//Hibernate/Hibernate Configuration DTD 3.0//EN"
    "http://hibernate.sourceforge.net/hibernate-configuration-3.0.dtd">
<hibernate-configuration>
    <session-factory>
        <!-- Database Connection Settings -->
        <property name="hibernate.connection.driver_class">
            com.mysql.cj.jdbc.Driver
        </property>
        <property name="hibernate.connection.url">
            jdbc:mysql://localhost:3306/SkillHub
        </property>
        <property name="hibernate.connection.username">root</property>
        <property name="hibernate.connection.password">****</property>
        
        <!-- Hibernate Settings -->
        <property name="hibernate.dialect">
            org.hibernate.dialect.MySQL8Dialect
        </property>
        <property name="hibernate.hbm2ddl.auto">update</property>
        <property name="show_sql">true</property>
        <property name="format_sql">true</property>
        
        <!-- Connection Pool -->
        <property name="hibernate.connection.pool_size">10</property>
        
        <!-- Mapped Classes -->
        <mapping class="com.vihanga.skillhub.models.User"/>
        <mapping class="com.vihanga.skillhub.models.Student"/>
        <mapping class="com.vihanga.skillhub.models.Course"/>
        <mapping class="com.vihanga.skillhub.models.Enrollment"/>
        <mapping class="com.vihanga.skillhub.models.Attendance"/>
    </session-factory>
</hibernate-configuration>
```

---

## 5. Transaction Management

### 5.1 Transaction Strategy

- **Transaction Type:** Database transactions with Hibernate
- **Isolation Level:** READ_COMMITTED
- **Timeout:** 30 seconds per transaction
- **Rollback Strategy:** Automatic rollback on exception

### 5.2 Transaction Boundaries

| Operation | Transaction Required |
|-----------|---------------------|
| User Login | Yes - Authentication |
| Course Enrollment | Yes - Multiple updates (enrollment + course count) |
| Attendance Recording | Yes - Bulk insert/update |
| User Registration | Yes - Create User + Student records |
| View Operations | No - Read-only |
| Delete Operations | Yes - Cascade delete |

---

## 6. Session Management

### 6.1 Session Configuration

```xml
<session-config>
    <cookie-config>
        <secure>false</secure>  <!-- Set to true in production -->
        <http-only>true</http-only>
    </cookie-config>
    <tracking-mode>COOKIE</tracking-mode>
    <timeout>30</timeout>  <!-- 30 minutes in minutes -->
</session-config>
```

### 6.2 Session Attributes

| Attribute | Type | Purpose |
|-----------|------|---------|
| user | User object | Current authenticated user |
| userId | Long | User ID for quick access |
| userRole | String | User role for authorization |
| loginTime | LocalDateTime | Session start time |

---

## 7. Error Handling Strategy

### 7.1 Exception Hierarchy

```
Exception
├─ DatabaseException
│  ├─ ConnectionException
│  ├─ QueryException
│  └─ ValidationException
├─ AuthenticationException
├─ AuthorizationException
└─ BusinessLogicException
```

### 7.2 Error Response Format

```json
{
    "success": false,
    "message": "User-friendly error message",
    "errorCode": "ERR_001",
    "timestamp": "2026-07-12T14:30:00Z"
}
```

### 7.3 Error Pages

| Status Code | Error Page | Description |
|------------|-----------|-------------|
| 404 | error404.jsp | Resource not found |
| 500 | error500.jsp | Server error |
| 403 | Redirect to login | Access denied |

---

## 8. Logging Architecture

### 8.1 Logging Framework

- **Framework:** SLF4J with Logback
- **Log Levels:** DEBUG, INFO, WARN, ERROR
- **Log Output:** Console and File

### 8.2 Logging Configuration

```xml
<configuration>
    <!-- Console Appender -->
    <appender name="CONSOLE" class="ch.qos.logback.core.ConsoleAppender">
        <encoder>
            <pattern>
                %d{yyyy-MM-dd HH:mm:ss} [%thread] %-5level %logger{36} - %msg%n
            </pattern>
        </encoder>
    </appender>
    
    <!-- File Appender -->
    <appender name="FILE" class="ch.qos.logback.core.rolling.RollingFileAppender">
        <file>logs/skillhub.log</file>
        <encoder>
            <pattern>
                %d{yyyy-MM-dd HH:mm:ss} [%thread] %-5level %logger{36} - %msg%n
            </pattern>
        </encoder>
    </appender>
    
    <!-- Root Logger -->
    <root level="INFO">
        <appender-ref ref="CONSOLE"/>
        <appender-ref ref="FILE"/>
    </root>
</configuration>
```

### 8.3 Logging Points

- User login/logout
- CRUD operations
- Enrollment changes
- Attendance updates
- Errors and exceptions
- Access denied attempts

---

## 9. Performance Optimization

### 9.1 Database Indexing

```sql
-- Primary Indexes (Automatic)
ALTER TABLE users ADD INDEX idx_username (username);
ALTER TABLE students ADD INDEX idx_student_id (student_id);
ALTER TABLE students ADD INDEX idx_email (email);
ALTER TABLE courses ADD INDEX idx_course_id (course_id);

-- Foreign Key Indexes
ALTER TABLE enrollments ADD INDEX idx_student_id (student_id);
ALTER TABLE enrollments ADD INDEX idx_course_id (course_id);
ALTER TABLE attendance ADD INDEX idx_student_id (student_id);
ALTER TABLE attendance ADD INDEX idx_date (attendance_date);
```

### 9.2 Query Optimization

- Use parameterized queries to prevent SQL injection
- Implement pagination for large result sets
- Use lazy loading for related entities
- Cache frequently accessed data (future enhancement)

### 9.3 Connection Pooling

- Hibernate connection pool size: 10
- Connection timeout: 30 seconds
- Idle timeout: 900 seconds

---

## 10. Security Implementation

### 10.1 Authentication Flow

```
User Request
    │
    ▼
AuthenticationFilter checks public URLs
    │
    ├─► Public URL: Allow
    └─► Protected URL: Check session
            │
            ├─► No session: Redirect to login
            └─► Has session: Check user attribute
                    │
                    ├─► User found: Allow
                    └─► No user: Redirect to login
```

### 10.2 Password Security

- Passwords should be hashed (currently plain text - requires upgrade)
- Recommended: BCrypt hashing
- Salt: Automatically generated by BCrypt

### 10.3 Input Validation

- All user inputs validated in servlets
- Data type validation
- Length validation
- Pattern validation (email, phone)
- SQL injection prevention using parameterized queries

---

## 11. Deployment Architecture

### 11.1 Development Environment

```
Local Machine
├─ JDK 11+
├─ Maven 3.6+
├─ MySQL 8.0.33 (Local Instance)
├─ Tomcat 9.0.88
└─ IDE (IntelliJ IDEA, Eclipse)
```

### 11.2 Production Environment

```
Production Server
├─ Linux OS
├─ JDK 11 (OpenJDK)
├─ Tomcat 9.0.88 (Application Server)
├─ MySQL 8.0.33 (Database Server)
├─ Nginx (Reverse Proxy / Load Balancer)
├─ SSL Certificate (HTTPS)
└─ Firewall Configuration
```

---

## 12. API Reference

### 12.1 Request/Response Format

**Successful Response:**
```json
{
    "success": true,
    "data": { /* Resource data */ },
    "message": "Operation successful"
}
```

**Error Response:**
```json
{
    "success": false,
    "error": "Error description",
    "code": "ERROR_CODE"
}
```

### 12.2 HTTP Status Codes

| Code | Meaning | Usage |
|------|---------|-------|
| 200 | OK | Successful GET, PUT, POST |
| 201 | Created | Successful resource creation |
| 400 | Bad Request | Invalid input data |
| 401 | Unauthorized | Authentication required |
| 403 | Forbidden | Authorization failed |
| 404 | Not Found | Resource not found |
| 500 | Internal Server Error | Server error |

---

## 13. Testing Strategy

### 13.1 Unit Testing

- Test DAO methods in isolation
- Test business logic validation
- Test utility functions
- Framework: JUnit 4

### 13.2 Integration Testing

- Test servlet + DAO interactions
- Test database operations
- Test transaction management

### 13.3 System Testing

- End-to-end user scenarios
- Browser compatibility testing
- Performance testing

---

## 14. Maintenance and Support

### 14.1 Regular Maintenance Tasks

- Database optimization and maintenance
- Log file rotation and cleanup
- Security patches and updates
- Backup verification

### 14.2 Monitoring and Alerting

- Application health checks
- Database connection monitoring
- Error rate monitoring
- Response time tracking

---

**End of Technical Design Document**

