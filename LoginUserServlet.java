package com.controller;

import java.io.IOException;

import com.dao.UserDAO;
import com.dao.UserDAOImpl;
import com.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/login")
public class LoginUserServlet extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		System.out.println("request for login user!!!!!");
		String email = req.getParameter("email");
		String password = req.getParameter("password");
		System.out.println(email + "   " + password);

		UserDAO userDAOImpl = new UserDAOImpl();
		User user = userDAOImpl.userLogin(email, password);
		if(user!=null) {
			resp.sendRedirect("tasklist");//    /tasklist
		}else {
			resp.sendRedirect("login.jsp");
		}

	}
}
