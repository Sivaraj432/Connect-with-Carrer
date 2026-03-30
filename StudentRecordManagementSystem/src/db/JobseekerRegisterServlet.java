package db;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class JobseekerRegisterServlet
 */
@WebServlet("/JobseekerRegisterServlet")
public class JobseekerRegisterServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public JobseekerRegisterServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		//response.getWriter().append("Served at: ").append(request.getContextPath());
	
		String fullname = request.getParameter("fullname");
		String username = request.getParameter("username");
		String password = request.getParameter("password");
		String phone = request.getParameter("phone");
		String qualification = request.getParameter("qualification");
		String address = request.getParameter("address");
        
        String url="jdbc:mysql://localhost:3306/suni";
		String user="root";
		String pwd="root";
		Connection con=null;
        try {
        	Class.forName("com.mysql.jdbc.Driver");
		    con = DriverManager.getConnection(url, user, pwd);

            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO jobseeker_details(fullname,username,password,phone,qualification,address) VALUES(?,?,?,?,?,?)"
            );

            ps.setString(1, fullname);
            ps.setString(2, username);
            ps.setString(3, password);
            ps.setString(4, phone);
            ps.setString(5, qualification);
            ps.setString(6, address);

            int x = ps.executeUpdate();

            if(x > 0){
                response.sendRedirect("jobseeker_login.jsp");
            } else {
                response.getWriter().print("Registration Failed");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }    

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
