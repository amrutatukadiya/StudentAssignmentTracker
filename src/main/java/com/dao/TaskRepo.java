package com.dao;

import com.configuration.DBConnection;
import com.model.Task;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class TaskRepo {

    public void addTask(Task t) {
        try {
            Connection con = DBConnection.getConnection();
            String sql = "INSERT INTO tasks(studentName, subject, taskTitle, deadline, status) VALUES (?, ?, ?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, t.getStudentName());
            ps.setString(2, t.getSubject());
            ps.setString(3, t.getTaskTitle());
            ps.setString(4, t.getDeadline());
            ps.setString(5, t.getStatus());
            ps.executeUpdate();
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public List<Task> getAllTasks() {
        List<Task> list = new ArrayList<>();
        try {
            Connection con = DBConnection.getConnection();
            String sql = "SELECT * FROM tasks";
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Task t = new Task();
                t.setId(rs.getInt("id"));
                t.setStudentName(rs.getString("studentName"));
                t.setSubject(rs.getString("subject"));
                t.setTaskTitle(rs.getString("taskTitle"));
                t.setDeadline(rs.getString("deadline"));
                t.setStatus(rs.getString("status"));
                list.add(t);
            }
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public void updateStatus(int id, String status) {
        try {
            Connection con = DBConnection.getConnection();
            String sql = "UPDATE tasks SET status = ? WHERE id = ?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, status);
            ps.setInt(2, id);
            ps.executeUpdate();
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void deleteTask(int id) {
        try {
            Connection con = DBConnection.getConnection();
            String sql = "DELETE FROM tasks WHERE id = ?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, id);
            ps.executeUpdate();
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}