package com.controller;

import java.io.IOException;

import com.dao.UserDAO;
import com.dao.UserDAOImpl;
import com.model.User;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

// Servlet - inter 5
//generic servlet  - ab 2
//HTTp servlet  -ab 0
@WebServlet("/register")
public class RegisterUserServlet extends HttpServlet{
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
	   System.out.println("request for register user!!!!!");
	   String  name= req.getParameter("name");
	   String email = req.getParameter("email");
	   String password = req.getParameter("password");
	   String  role= req.getParameter("role");
	   User user=new User();//default
	   user.setName(name);
	   user.setEmail(email);
	   user.setPassword(password);
	   user.setRole(role);
	   System.out.println("RegisterUserServlet  "+user);
	   
	   UserDAO userDAOImpl= new UserDAOImpl();
	   
	   boolean status = userDAOImpl.registerUser(user);
	   if(status) {
		   RequestDispatcher rd=req.getRequestDispatcher("login.jsp");
		   rd.forward(req, resp);
	   }
	   else {
		   RequestDispatcher rd=req.getRequestDispatcher("register.jsp");
		   rd.forward(req, resp);
	   }
	}

}
