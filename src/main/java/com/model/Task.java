package com.model;

public class Task {

    private int id;
    private String studentName;
    private String subject;
    private String taskTitle;
    private String deadline;
    private String status;

    public Task(int id, String studentName, String subject, String taskTitle, String deadline, String status) {
        this.id = id;
        this.studentName = studentName;
        this.subject = subject;
        this.taskTitle = taskTitle;
        this.deadline = deadline;
        this.status = status;
    }

    public Task() {
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getStudentName() {
        return studentName;
    }

    public void setStudentName(String studentName) {
        this.studentName = studentName;
    }

    public String getSubject() {
        return subject;
    }

    public void setSubject(String subject) {
        this.subject = subject;
    }

    public String getTaskTitle() {
        return taskTitle;
    }

    public void setTaskTitle(String taskTitle) {
        this.taskTitle = taskTitle;
    }

    public String getDeadline() {
        return deadline;
    }

    public void setDeadline(String deadline) {
        this.deadline = deadline;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    @Override
    public String toString() {
        return "Task{" +
                "id=" + id +
                ", studentName='" + studentName + '\'' +
                ", subject='" + subject + '\'' +
                ", taskTitle='" + taskTitle + '\'' +
                ", deadline='" + deadline + '\'' +
                ", status='" + status + '\'' +
                '}';
    }
}