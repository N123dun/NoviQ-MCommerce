package com.vihanga.skillhub.models;

import javax.persistence.*;
import java.io.Serializable;

/**
 * Course Entity
 */
@Entity
@Table(name = "courses")
public class Course implements Serializable {
    private static final long serialVersionUID = 1L;

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false, unique = true)
    private String courseId;

    private String courseName;

    private String trainerId;

    private int capacity;

    private int enrolledCount;

    public Course() {
    }

    public Course(String courseId, String courseName, String trainerId, int capacity) {
        this.courseId = courseId;
        this.courseName = courseName;
        this.trainerId = trainerId;
        this.capacity = capacity;
        this.enrolledCount = 0;
    }

    // Getters and Setters
    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getCourseId() {
        return courseId;
    }

    public void setCourseId(String courseId) {
        this.courseId = courseId;
    }

    public String getCourseName() {
        return courseName;
    }

    public void setCourseName(String courseName) {
        this.courseName = courseName;
    }

    public String getTrainerId() {
        return trainerId;
    }

    public void setTrainerId(String trainerId) {
        this.trainerId = trainerId;
    }

    public int getCapacity() {
        return capacity;
    }

    public void setCapacity(int capacity) {
        this.capacity = capacity;
    }

    public int getEnrolledCount() {
        return enrolledCount;
    }

    public void setEnrolledCount(int enrolledCount) {
        this.enrolledCount = enrolledCount;
    }

    public int getAvailableSeats() {
        return capacity - enrolledCount;
    }
}

