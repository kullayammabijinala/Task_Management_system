package com.controller;

import java.io.IOException;
import java.util.List;

import com.dao.TaskDAO;
import com.dao.TaskDAOImpl;
import com.model.Task;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/tasklist")
public class TaskListServlet extends HttpServlet {
   
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
	      System.out.println("hello  request for TaskListServlet to fetch all record of task table");
	    
	      TaskDAO taskDAOImpl= new TaskDAOImpl();
	      List<Task> alltasks = taskDAOImpl.findAlltasks();
	      System.out.println("TaskListServlet :"+alltasks);
	      req.setAttribute("alltasks", alltasks);
	      
	      RequestDispatcher rd=req.getRequestDispatcher("task-home.jsp");
		   rd.forward(req, resp);
	}
}
