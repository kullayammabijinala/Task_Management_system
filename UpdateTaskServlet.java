package com.controller;

import java.io.IOException;

import com.dao.TaskDAO;
import com.dao.TaskDAOImpl;
import com.model.Task;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/update")
public class UpdateTaskServlet extends HttpServlet {

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		System.out.println("request for update it return TASK obj based on id");

		int id = Integer.parseInt(req.getParameter("taskid"));

		TaskDAO taskDAOImpl = new TaskDAOImpl();
		Task task = taskDAOImpl.findTaskById(id);
		req.setAttribute("task", task);
		if (task != null) {
			RequestDispatcher rd = req.getRequestDispatcher("updatetask.jsp");
			rd.forward(req, resp);
		} else {
			resp.sendRedirect("tasklist");// /tasklist
		}
	}

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		System.out.println("request came for updating task ");
		int id = Integer.parseInt(req.getParameter("task_id"));
		String task_name = req.getParameter("task_name");
		String task_description = req.getParameter("task_description");
		int story_points = Integer.parseInt(req.getParameter("story_points"));
		String assigned_to = req.getParameter("assigned_to");

		Task task = new Task();
		task.setTask_id(id);
		 task.setTask_name(task_name);
		   task.setTask_description(task_description);
		   task.setStory_points(story_points);
		   task.setAssigned_to(assigned_to);
		   System.out.println(" task OBJ: "+task);
		   TaskDAO taskDAOImpl= new TaskDAOImpl();
		   boolean status = taskDAOImpl.updateTask(task);
		   if(status) {
			   resp.sendRedirect("tasklist");
		   }
          
	}
}
