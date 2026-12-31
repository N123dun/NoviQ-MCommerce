# Testing & Deployment Guide
## SkillHub Training Management Portal

**Version:** 1.0  
**Date:** July 12, 2026

---

## 1. Testing Strategy

### 1.1 Testing Types and Scope

| Testing Type | Scope | Tools | Coverage Target |
|--------------|-------|-------|-----------------|
| Unit Testing | Individual components | JUnit | 70%+ |
| Integration Testing | Component interactions | JUnit + Maven | 60%+ |
| System Testing | End-to-end workflows | Manual + Automated | 80%+ |
| Performance Testing | Load and stress | Apache JMeter | Critical paths |
| Security Testing | Vulnerability checks | OWASP tools | All endpoints |
| UAT | User requirements | Manual | 100% scenarios |

---

## 2. Unit Testing

### 2.1 Test Coverage Areas

#### 2.1.1 DAO Layer Tests
```java
@Test
public void testUserCreation() {
    User user = new User("john", "pass123", "John Doe", "STUDENT");
    userDAO.saveOrUpdate(user);
    User retrieved = userDAO.getByUsername("john");
    assertNotNull(retrieved);
    assertEquals("john", retrieved.getUsername());
}

@Test
public void testDuplicateUsername() {
    // Should throw exception or return error
    User user1 = new User("john", "pass123", "John Doe", "STUDENT");
    User user2 = new User("john", "pass456", "John Smith", "STUDENT");
    userDAO.saveOrUpdate(user1);
    assertThrows(Exception.class, () -> userDAO.saveOrUpdate(user2));
}
```

#### 2.1.2 Model Layer Tests
```java
@Test
public void testStudentFullName() {
    Student student = new Student("STU-001", "John", "Doe", "john@email.com", 
                                 "0712345678", "1990-01-01", "Male");
    assertEquals("John Doe", student.getFullName());
}

@Test
public void testCourseAvailableSeats() {
    Course course = new Course("CRS-001", "Java", "trainer1", 30);
    course.setEnrolledCount(5);
    assertEquals(25, course.getAvailableSeats());
}
```

#### 2.1.3 Validation Tests
```java
@Test
public void testEmailValidation() {
    assertTrue(isValidEmail("user@example.com"));
    assertFalse(isValidEmail("invalid-email"));
}

@Test
public void testPasswordStrength() {
    assertTrue(isStrongPassword("SecurePass123"));
    assertFalse(isStrongPassword("weak"));
}
```

### 2.2 Running Unit Tests

```bash
# Run all tests
mvn test

# Run specific test class
mvn test -Dtest=UserDAOTest

# Run with coverage report
mvn test jacoco:report

# Skip tests during build
mvn clean install -DskipTests
```

---

## 3. Integration Testing

### 3.1 Test Scenarios

#### 3.1.1 User Registration Flow
```
Scenario: New student registration
1. POST to /register-student with student data
2. Verify User record created in database
3. Verify Student record created
4. Verify unique constraints enforced
5. Verify Student ID generated
6. Verify user can login with credentials
```

#### 3.1.2 Course Enrollment Flow
```
Scenario: Student enrolls in course
1. Student logged in
2. POST /enrollment with course ID
3. Verify Enrollment record created
4. Verify course enrolled_count increased
5. Verify enrollment appears in student dashboard
6. Verify available seats decreased
7. Test double enrollment prevention
```

#### 3.1.3 Attendance Recording Flow
```
Scenario: Trainer records attendance
1. Trainer logged in
2. POST /attendance with attendance data for course
3. Verify all Attendance records created
4. Verify attendance percentage calculated
5. Verify records visible in student view
```

### 3.2 Integration Test Suite

```java
@RunWith(SpringRunner.class)
@SpringBootTest
public class EnrollmentIntegrationTest {
    
    @Test
    public void testCompleteEnrollmentFlow() {
        // Create student
        Student student = studentDAO.saveAndFlush(...);
        
        // Create course
        Course course = courseDAO.saveAndFlush(...);
        
        // Enroll student
        Enrollment enrollment = new Enrollment(student, course);
        enrollmentDAO.saveAndFlush(enrollment);
        
        // Verify course count updated
        Course updated = courseDAO.findById(course.getId());
        assertEquals(1, updated.getEnrolledCount());
    }
}
```

---

## 4. System Testing

### 4.1 Test Cases

#### 4.1.1 Authentication Tests
| Test Case | Steps | Expected Result |
|-----------|-------|-----------------|
| Valid Login | Enter correct username and password | User logged in, redirected to dashboard |
| Invalid Password | Enter incorrect password | Error message, redirected to login |
| Locked Account | Multiple failed attempts | Account locked message |
| Session Timeout | Wait 30+ minutes | Session expired, redirect to login |
| Concurrent Login | Login from 2 browsers | Both sessions valid |

#### 4.1.2 Course Management Tests
| Test Case | Steps | Expected Result |
|-----------|-------|-----------------|
| View Courses | Navigate to courses | All available courses displayed |
| Search Course | Enter search term | Matching courses filtered |
| View Details | Click on course | Detailed view with trainer info |
| Enroll Success | Click enroll on course with seats | Enrollment successful |
| Enroll Full Course | Enroll when course full | Error: no seats available |

#### 4.1.3 Attendance Tests
| Test Case | Steps | Expected Result |
|-----------|-------|-----------------|
| Record Attendance | Select course, enter attendance | All records saved |
| View Attendance | Navigate to attendance view | Correct records displayed |
| Calculate Percentage | Complete attendance flow | Percentage calculated correctly |
| Edit Attendance | Change status for student | Record updated in database |

#### 4.1.4 Error Handling Tests
| Test Case | Steps | Expected Result |
|-----------|-------|-----------------|
| 404 Error | Access invalid URL | error404.jsp displayed |
| 500 Error | Cause server error | error500.jsp displayed |
| Database Down | Attempt DB operation when offline | Graceful error message |
| Invalid Input | Submit malformed data | Validation error displayed |

### 4.2 Testing Checklist

- [ ] All CRUD operations working
- [ ] Authentication enforced
- [ ] Authorization rules enforced
- [ ] Data validation working
- [ ] Error messages clear
- [ ] Redirects working correctly
- [ ] Session management working
- [ ] Database transactions working
- [ ] Concurrent operations safe
- [ ] Logs recording properly

---

## 5. Performance Testing

### 5.1 Load Testing Scenarios

#### 5.1.1 Scenario 1: Peak Load
- Concurrent Users: 100
- Duration: 10 minutes
- Test: Dashboard load, course listing, enrollment

#### 5.1.2 Scenario 2: Data Intensive
- Large dataset: 10,000 students, 500 courses
- Concurrent Users: 50
- Test: Report generation, attendance calculation

#### 5.1.3 Scenario 3: Stress Testing
- Gradually increase load to breaking point
- Monitor CPU, memory, database connections
- Identify bottlenecks

### 5.2 Performance Benchmarks

| Operation | Target Time | Threshold |
|-----------|------------|-----------|
| Page Load | < 3 seconds | < 5 seconds |
| Login | < 2 seconds | < 3 seconds |
| Course Search | < 1 second | < 2 seconds |
| Report Generation | < 10 seconds | < 15 seconds |
| Database Query | < 2 seconds | < 3 seconds |

### 5.3 Using Apache JMeter

```bash
# Create test plan
jmeter

# Run test headless
jmeter -n -t test_plan.jmx -l results.jtl -j jmeter.log

# Generate report
jmeter -g results.jtl -o report_output/
```

---

## 6. Security Testing

### 6.1 Security Test Cases

#### 6.1.1 Authentication Tests
- [ ] Invalid credentials rejected
- [ ] SQL injection in login prevented
- [ ] Password fields masked
- [ ] Brute force protection (rate limiting)
- [ ] Session hijacking prevention

#### 6.1.2 Authorization Tests
- [ ] Students cannot access admin functions
- [ ] Trainers cannot access admin functions
- [ ] Users cannot access others' data
- [ ] Role verification enforced

#### 6.1.3 Input Validation Tests
- [ ] XSS prevention in user input
- [ ] SQL injection prevention
- [ ] CSRF token validation
- [ ] File upload restrictions
- [ ] Input length validation

#### 6.1.4 Data Protection Tests
- [ ] Sensitive data not logged
- [ ] Passwords hashed (not plaintext)
- [ ] HTTPS enforced in production
- [ ] Session cookies secure
- [ ] Error messages don't expose system info

### 6.2 Security Testing Tools

- **OWASP ZAP** - Automated security scanning
- **Burp Suite** - Web application security testing
- **SonarQube** - Code quality and security analysis

---

## 7. User Acceptance Testing (UAT)

### 7.1 UAT Scenarios

#### 7.1.1 Student UAT
```
Scenario: Complete Student Journey
1. Register as new student
2. Login to account
3. View available courses
4. View course details
5. Enroll in 2 courses
6. View enrolled courses
7. View attendance records
8. Check attendance percentage
9. Logout
Expected: All operations successful, data accurate
```

#### 7.1.2 Trainer UAT
```
Scenario: Trainer Course Management
1. Login as trainer
2. View my courses
3. View enrolled students
4. Record attendance for a class
5. View attendance reports
6. Logout
Expected: All operations successful
```

#### 7.1.3 Admin UAT
```
Scenario: Admin System Management
1. Login as admin
2. View dashboard statistics
3. Add new student
4. Edit student information
5. Create new course
6. View all users
7. Generate enrollment report
8. Logout
Expected: All operations successful, data integrity maintained
```

### 7.2 UAT Sign-Off

| Scenario | Tester | Status | Date | Comments |
|----------|--------|--------|------|----------|
| Student Journey | [Name] | Pass/Fail | | |
| Trainer Workflow | [Name] | Pass/Fail | | |
| Admin Operations | [Name] | Pass/Fail | | |

---

## 8. Deployment

### 8.1 Pre-Deployment Checklist

- [ ] All tests passing (unit, integration, system)
- [ ] Code review completed
- [ ] Security vulnerabilities fixed
- [ ] Database backup taken
- [ ] Deployment rollback plan prepared
- [ ] Documentation updated
- [ ] Performance benchmarks met
- [ ] All stakeholders notified

### 8.2 Build Process

```bash
# Clean build
mvn clean

# Run tests
mvn test

# Package application
mvn package

# Verify build
mvn verify

# Deploy to local Tomcat
mvn tomcat7:deploy
```

### 8.3 Building WAR File

```bash
# Create deployable WAR file
mvn clean package -DskipTests

# Output: target/SkillHub.war
# Size: ~50-100MB (including all dependencies)
```

### 8.4 Deployment Steps

#### Step 1: Prepare Server
```bash
# Create backup of current application
cp /tomcat/webapps/SkillHub /backup/SkillHub_$(date +%Y%m%d)

# Verify database backup
mysqldump -u root -p SkillHub > /backup/SkillHub_$(date +%Y%m%d).sql
```

#### Step 2: Deploy WAR
```bash
# Copy WAR to Tomcat
cp target/SkillHub.war /tomcat/webapps/

# Tomcat will automatically extract and deploy
# Check logs for successful deployment
tail -f /tomcat/logs/catalina.out
```

#### Step 3: Verify Deployment
```bash
# Check application health
curl http://localhost:8080/SkillHub/

# Run smoke tests
# - Login with test credentials
# - Navigate to dashboard
# - Test key functionality
```

#### Step 4: Post-Deployment
```bash
# Monitor logs
tail -f /tomcat/logs/SkillHub.log

# Check database connections
mysql -u root -p SkillHub -e "SHOW STATUS LIKE 'Threads%';"

# Monitor system resources
top
free -h
```

### 8.5 Deployment Configuration

#### Development Environment
```properties
# application.properties
app.environment=development
database.url=jdbc:mysql://localhost:3306/SkillHub
database.user=root
database.password=password
server.port=8080
hibernate.hbm2ddl.auto=update
logging.level=DEBUG
```

#### Production Environment
```properties
# application-prod.properties
app.environment=production
database.url=jdbc:mysql://db-server:3306/SkillHub
database.user=app_user
database.password=${DB_PASSWORD}
server.port=8080
hibernate.hbm2ddl.auto=validate
logging.level=INFO
https.enabled=true
ssl.certificate=/etc/ssl/cert.pem
```

### 8.6 Database Migration

```sql
-- Backup current database
mysqldump -u root -p SkillHub > SkillHub_before_migration.sql

-- Run migration scripts
mysql -u root -p SkillHub < migrations/migration_v1.0_to_v1.1.sql

-- Verify data
SELECT COUNT(*) FROM users;
SELECT COUNT(*) FROM students;
SELECT COUNT(*) FROM courses;

-- Validate integrity
CONSTRAINT CHECK on all foreign keys
```

---

## 9. Rollback Procedure

### 9.1 Rollback Plan

If deployment fails or critical issues found:

```bash
# Stop current application
/tomcat/bin/shutdown.sh

# Restore previous version
cp /backup/SkillHub /tomcat/webapps/

# Restore database (if needed)
mysql -u root -p < /backup/SkillHub_backup.sql

# Start application
/tomcat/bin/startup.sh

# Verify restoration
curl http://localhost:8080/SkillHub/
```

### 9.2 Rollback Decision Criteria

- Critical functionality broken
- Data integrity issues
- Security vulnerabilities exposed
- Performance degradation > 50%
- Database connection failures
- User authentication failures

---

## 10. Production Support

### 10.1 Monitoring

#### Application Monitoring
```bash
# Monitor logs for errors
grep ERROR /tomcat/logs/catalina.out | wc -l

# Check response times
grep "Response Time" /var/log/SkillHub.log | tail -10

# Monitor database connections
mysql -u root -p -e "SHOW PROCESSLIST;"
```

#### System Monitoring
```bash
# CPU usage
top -b -n 1 | head -20

# Memory usage
free -h

# Disk usage
df -h

# Network connections
netstat -an | grep ESTABLISHED | wc -l
```

### 10.2 Troubleshooting

| Issue | Symptoms | Resolution |
|-------|----------|-----------|
| Database Connection Failure | 500 errors in logs | Check MySQL service, connection string |
| High CPU Usage | Response times slow | Check for queries, restart application |
| Memory Leak | Memory usage increases over time | Increase heap size, find memory leak |
| Session Issues | Users logged out unexpectedly | Increase session timeout, check resources |

### 10.3 Scheduled Maintenance

```
Weekly: Log cleanup, backup verification
Monthly: Database optimization, security patches
Quarterly: Performance analysis, architecture review
Annually: Full system audit, capacity planning
```

---

## 11. Release Notes Template

```markdown
# SkillHub v1.1 Release Notes
Date: [Release Date]

## New Features
- Feature 1 description
- Feature 2 description

## Bug Fixes
- Bug 1 fixed
- Bug 2 fixed

## Performance Improvements
- Improvement 1
- Improvement 2

## Known Issues
- Known Issue 1
- Known Issue 2

## Upgrade Instructions
1. Step 1
2. Step 2

## Rollback Instructions
1. Step 1
2. Step 2

## Support Contact
support@skillhub.com
```

---

## 12. Change Management

### 12.1 Change Request Process

```
1. Identify change needed
2. Document change details
3. Impact analysis
4. Testing plan
5. Approval from stakeholders
6. Development
7. Testing
8. Deployment
9. Verification
10. Documentation update
```

### 12.2 Version Control

```bash
# Tag releases
git tag -a v1.0 -m "Initial release"
git tag -a v1.1 -m "Feature update"

# Branch strategy
main branch - Production releases
develop branch - Development
feature branches - New features
hotfix branches - Critical fixes
```

---

**End of Testing & Deployment Guide**

