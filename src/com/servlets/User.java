package com.servlets;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.bson.Document;

import com.dao.DBConnection;


/**
 * Servlet implementation class User
 */
@WebServlet("/User")
public class User extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public User() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		String email = request.getParameter("email");
		String pwd = request.getParameter("password");
		Document user = DBConnection.authenticate("user", email, pwd);
		HttpSession session = request.getSession();
		if(user != null){
			session.setAttribute("email", email);
			session.setAttribute("name", user.getString("name"));
			response.sendRedirect("DataUserHome.jsp");
		}else{
			/*o.println("<script type=\"text/javascript\">");
			o.println("alert('Fogery Attack Has Happend');");
			o.println("window.location='DataUserLogin.jsp';</script>");*/
			request.setAttribute("error", "Forgery Attack");
			 request.getRequestDispatcher("DataUserLogin.jsp").forward(request, response);
		}
	}
	}
