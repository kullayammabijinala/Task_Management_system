package com.controller;

import java.io.IOException;

import com.dao.TaskDAO;
import com.dao.TaskDAOImpl;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/delete")
public class DeleteTaskServlet extends HttpServlet {

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		System.out.println("request for delete task by id");
		int id = Integer.parseInt(req.getParameter("taskid"));
		
		 TaskDAO taskDAOImpl= new TaskDAOImpl();
		 boolean status = taskDAOImpl.deleteTaskById(id);
		 if(status) {
			   resp.sendRedirect("tasklist");
		   }
	}
}
