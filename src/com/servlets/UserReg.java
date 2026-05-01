package com.servlets;

import java.io.IOException;
import java.io.PrintWriter;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.dao.DBConnection;
import com.bean.UserBean;

/**
 * Servlet implementation class UserReg
 */
@WebServlet("/UserReg")
public class UserReg extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public UserReg() {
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
		String name = request.getParameter("name");
		String email = request.getParameter("email");
		String age = request.getParameter("age");
		String gen = request.getParameter("gender");
		String pass = request.getParameter("password");
		UserBean ub = new UserBean();
		ub.setName(name);
		ub.setEmail(email);
		ub.setAge(age);
		ub.setGen(gen);
		ub.setPass(pass);
		String sql = "insert into user values(?,?,?,?,?)";
		int i = DBConnection.setUser(sql, ub);
		if(i > 0){
			String emailHash = generateHash(email);
			 String hash = generateHash(emailHash);
			 if (i > 0) {
			// Set the hash as a request attribute
			 request.setAttribute("email", email);
			// Ensure you print logs to verify if the forwarding is happening
	            System.out.println("User registration successful, forwarding to GenerateHashServlet.");
			o.println("<script type=\"text/javascript\">");
			o.println("alert('Data User Register Successfully...');");
			o.println("window.location='otpRequest.jsp';</script>");
			/*o.println("window.location='DataUserLogin.jsp';</script>");*/
		}else{
			o.println("<script type=\"text/javascript\">");
			o.println("alert('Please enter valid Details/Already Exist');");
			o.println("window.location='DataUserRegister.jsp';</script>");
		}
		}
	}

	private String generateHash(String email) {
		MessageDigest md = null;
		try {
			md = MessageDigest.getInstance("SHA-256");
		} catch (NoSuchAlgorithmException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
        byte[] hashBytes = md.digest(email.getBytes());
        StringBuilder sb = new StringBuilder();
        for (byte b : hashBytes) {
            sb.append(String.format("%02x", b)); // Convert bytes to hex
        }
        return sb.toString(); // Return hashed string
		
	}
	}

