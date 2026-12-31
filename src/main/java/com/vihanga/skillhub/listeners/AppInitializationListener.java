package com.vihanga.skillhub.listeners;

import com.vihanga.skillhub.dao.StudentDAO;
import com.vihanga.skillhub.dao.UserDAO;
import com.vihanga.skillhub.models.Attendance;
import com.vihanga.skillhub.models.Course;
import com.vihanga.skillhub.models.Enrollment;
import com.vihanga.skillhub.models.Student;
import com.vihanga.skillhub.models.User;

import javax.servlet.ServletContext;
import javax.servlet.ServletContextEvent;
import javax.servlet.ServletContextListener;
import javax.servlet.annotation.WebListener;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * Application Initialization Listener
 * Initializes application-wide resources and seeds database with demo data
 */
@WebListener
public class AppInitializationListener implements ServletContextListener {

    private UserDAO userDAO = new UserDAO();
    private StudentDAO studentDAO = new StudentDAO();

    @Override
    public void contextInitialized(ServletContextEvent sce) {
        System.out.println("======================================");
        System.out.println("SkillHub Application Initialized!");
        System.out.println("======================================");

        ServletContext context = sce.getServletContext();

        // Store application name in ServletContext
        String appName = context.getInitParameter("app.name");
        context.setAttribute("APP_NAME", appName);
        System.out.println("Application: " + appName);

        // Initialize database with demo data
        initializeDatabaseWithDemoData();

        // Initialize in-memory collections for application (IMPORTANT for servlet operations)
        initializeApplicationData(context);
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {
        System.out.println("======================================");
        System.out.println("SkillHub Application Destroyed!");
        System.out.println("======================================");
    }

    /**
     * Seed database with admin user and demo students (if not already exists)
     */
    private void initializeDatabaseWithDemoData() {
        try {
            // Create admin user if not exists
            User adminUser = userDAO.getByUsername("admin");
            if (adminUser == null) {
                adminUser = new User("admin", "admin123", "Admin User", "ADMIN");
                userDAO.saveOrUpdate(adminUser);
                System.out.println("✓ Admin user created");
            }

            // Create demo users if not exist
            User student1 = userDAO.getByUsername("student1");
            if (student1 == null) {
                student1 = new User("student1", "pass123", "John Doe", "STUDENT");
                userDAO.saveOrUpdate(student1);
                System.out.println("✓ Student 1 user created");
            }

            User student2 = userDAO.getByUsername("student2");
            if (student2 == null) {
                student2 = new User("student2", "pass123", "Jane Adams", "STUDENT");
                userDAO.saveOrUpdate(student2);
                System.out.println("✓ Student 2 user created");
            }

            User trainer1 = userDAO.getByUsername("trainer1");
            if (trainer1 == null) {
                trainer1 = new User("trainer1", "pass123", "Jane Smith", "TRAINER");
                userDAO.saveOrUpdate(trainer1);
                System.out.println("✓ Trainer 1 user created");
            }

            // Create demo students if not exist
            Student demoStudent1 = studentDAO.getByStudentId("STU-0001");
            if (demoStudent1 == null) {
                Student student = new Student("STU-0001", "Ahmed", "Hassan", "ahmed@skillhub.com",
                                             "0712345678", "2005-05-15", "Male");
                student.setAddress("123 Main St");
                student.setCity("Colombo");
                student.setState("Western");
                student.setPostalCode("10100");
                student.setGuardianName("Hassan Ibrahim");
                student.setGuardianPhone("0712345670");
                studentDAO.saveOrUpdate(student);
                System.out.println("✓ Demo Student 1 created");
            }

            Student demoStudent2 = studentDAO.getByStudentId("STU-0002");
            if (demoStudent2 == null) {
                Student student = new Student("STU-0002", "Ayesha", "Khan", "ayesha@skillhub.com",
                                             "0787654321", "2004-08-22", "Female");
                student.setAddress("456 Oak Ave");
                student.setCity("Kandy");
                student.setState("Central");
                student.setPostalCode("20100");
                student.setGuardianName("Karim Khan");
                student.setGuardianPhone("0787654320");
                studentDAO.saveOrUpdate(student);
                System.out.println("✓ Demo Student 2 created");
            }

            Student demoStudent3 = studentDAO.getByStudentId("STU-0003");
            if (demoStudent3 == null) {
                Student student = new Student("STU-0003", "Roshan", "Perera", "roshan@skillhub.com",
                                             "0778901234", "2006-03-10", "Male");
                student.setAddress("789 Pine Rd");
                student.setCity("Galle");
                student.setState("Southern");
                student.setPostalCode("80100");
                student.setGuardianName("Mahesh Perera");
                student.setGuardianPhone("0778901230");
                studentDAO.saveOrUpdate(student);
                System.out.println("✓ Demo Student 3 created");
            }

            System.out.println("Database initialization complete!");
        } catch (Exception e) {
            System.err.println("Error initializing database: " + e.getMessage());
            e.printStackTrace();
        }
    }

    /**
     * Initialize in-memory application data (Courses, Enrollments, Attendance)
     */
    private void initializeApplicationData(ServletContext context) {
        try {
            // Initialize Courses
            Map<String, Course> courses = new HashMap<>();

            Course course1 = new Course();
            course1.setCourseId("CRS-001");
            course1.setCourseName("Java Programming Fundamentals");
            course1.setTrainerId("trainer1");
            course1.setCapacity(30);
            course1.setEnrolledCount(0);
            courses.put(course1.getCourseId(), course1);

            Course course2 = new Course();
            course2.setCourseId("CRS-002");
            course2.setCourseName("Web Development with Spring Boot");
            course2.setTrainerId("trainer1");
            course2.setCapacity(25);
            course2.setEnrolledCount(0);
            courses.put(course2.getCourseId(), course2);

            Course course3 = new Course();
            course3.setCourseId("CRS-003");
            course3.setCourseName("Database Design & SQL");
            course3.setTrainerId("trainer1");
            course3.setCapacity(35);
            course3.setEnrolledCount(0);
            courses.put(course3.getCourseId(), course3);

            Course course4 = new Course();
            course4.setCourseId("CRS-004");
            course4.setCourseName("Advanced JavaScript & React");
            course4.setTrainerId("trainer1");
            course4.setCapacity(28);
            course4.setEnrolledCount(0);
            courses.put(course4.getCourseId(), course4);

            Course course5 = new Course();
            course5.setCourseId("CRS-005");
            course5.setCourseName("Cloud Computing with AWS");
            course5.setTrainerId("trainer1");
            course5.setCapacity(20);
            course5.setEnrolledCount(0);
            courses.put(course5.getCourseId(), course5);

            context.setAttribute("COURSES", courses);
            System.out.println("✓ " + courses.size() + " sample courses loaded");

            // Initialize Enrollments (empty initially)
            List<Enrollment> enrollments = new ArrayList<>();
            context.setAttribute("ENROLLMENTS", enrollments);
            System.out.println("✓ Enrollments collection initialized");

            // Initialize Attendance Records (empty initially)
            List<Attendance> attendanceRecords = new ArrayList<>();
            context.setAttribute("ATTENDANCE_RECORDS", attendanceRecords);
            System.out.println("✓ Attendance records collection initialized");

            System.out.println("Application data initialization complete!");
        } catch (Exception e) {
            System.err.println("Error initializing application data: " + e.getMessage());
            e.printStackTrace();
        }
    }
}
