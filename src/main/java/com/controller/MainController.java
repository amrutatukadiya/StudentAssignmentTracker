package com.controller;

import com.dao.TaskRepo;
import com.model.Task;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.springframework.web.servlet.ModelAndView;
import org.springframework.web.servlet.mvc.Controller;

public class MainController implements Controller {

    private TaskRepo repo = new TaskRepo();

    @Override
    public ModelAndView handleRequest(HttpServletRequest req, HttpServletResponse res) throws Exception {
        String action = req.getParameter("action");

        if ("add".equals(action)) {
            Task t = new Task();
            t.setStudentName(req.getParameter("studentName"));
            t.setSubject(req.getParameter("subject"));
            t.setTaskTitle(req.getParameter("taskTitle"));
            t.setDeadline(req.getParameter("deadline"));
            t.setStatus(req.getParameter("status"));
            repo.addTask(t);
            return new ModelAndView("redirect:/tasks");
        }
        else if ("update".equals(action)) {
            int id = Integer.parseInt(req.getParameter("id"));
            repo.updateStatus(id, req.getParameter("status"));
            return new ModelAndView("redirect:/tasks");
        }
        else if ("delete".equals(action)) {
            int id = Integer.parseInt(req.getParameter("id"));
            repo.deleteTask(id);
            return new ModelAndView("redirect:/tasks");
        }

        ModelAndView mv = new ModelAndView("index");
        mv.addObject("taskList", repo.getAllTasks());
        return mv;
    }
}