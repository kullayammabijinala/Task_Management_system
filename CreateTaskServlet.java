package com.controller;

import java.io.IOException;

import com.dao.TaskDAO;
import com.dao.TaskDAOImpl;
import com.model.Task;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/createtask")
public class CreateTaskServlet extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		System.out.println("request for creating new task");
		String  task_name= req.getParameter("task_name");
		   String task_description = req.getParameter("task_description");
		   int story_points =Integer.parseInt(req.getParameter("story_points"));
		   String  assigned_to= req.getParameter("assigned_to");
		   
		   Task task=new Task();
		   task.setTask_name(task_name);
		   task.setTask_description(task_description);
		   task.setStory_points(story_points);
		   task.setAssigned_to(assigned_to);
		   System.out.println(" task OBJ: "+task);
		   
		   TaskDAO taskDAOImpl= new TaskDAOImpl();
		   boolean status = taskDAOImpl.createTask(task);
		   if(status) {
			   resp.sendRedirect("tasklist");
		   }
	}
}
