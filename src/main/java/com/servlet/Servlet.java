package com.servlet;

import com.dao.TaskRepo;
import com.model.Task;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;

@WebServlet("/export")
public class Servlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        resp.setContentType("text/csv");
        resp.setHeader("Content-Disposition", "attachment; filename=tasks.csv");

        PrintWriter out = resp.getWriter();
        out.println("ID,Student Name,Subject,Title,Deadline,Status");

        TaskRepo repo = new TaskRepo();
        for (Task t : repo.getAllTasks()) {
            out.println(t.getId() + "," + t.getStudentName() + "," + t.getSubject() + ","
                    + t.getTaskTitle() + "," + t.getDeadline() + "," + t.getStatus());
        }
    }
}