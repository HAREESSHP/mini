package com.servlets;

import java.io.IOException;
import java.io.PrintWriter;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.bson.Document;

import com.dao.DBConnection;


/**
 * Servlet implementation class Owner
 */
@WebServlet("/Owner")
public class Owner extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Owner() {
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
		PrintWriter o = response.getWriter();
		String uid = request.getParameter("email");
		String pwd = request.getParameter("password");
		Document owner = DBConnection.authenticate("owner", uid, pwd);
		HttpSession session = request.getSession();
		if(owner != null){
			session.setAttribute("email", uid);
			session.setAttribute("name", owner.getString("name"));
			response.sendRedirect("DataOwnerHome.jsp");
		}else{
			o.println("<script type=\"text/javascript\">");
			o.println("alert('Fogery Attack Has Happened');");
			o.println("window.location='DataOwnerLogin.jsp';</script>");
		}
	}
	}
