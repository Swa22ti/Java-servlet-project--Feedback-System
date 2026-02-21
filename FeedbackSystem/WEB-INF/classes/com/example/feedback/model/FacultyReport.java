package com.example.feedback.model;

public class FacultyReport {
    private String facultyName;
    private double avgRating;
    private int totalFeedbacks;

    public FacultyReport(String facultyName, double avgRating, int totalFeedbacks) {
        this.facultyName = facultyName;
        this.avgRating = avgRating;
        this.totalFeedbacks = totalFeedbacks;
    }

    public String getFacultyName() { return facultyName; }
    public double getAvgRating() { return avgRating; }
    public int getTotalFeedbacks() { return totalFeedbacks; }
}
