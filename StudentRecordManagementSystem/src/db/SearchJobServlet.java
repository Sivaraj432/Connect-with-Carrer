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
 * Servlet implementation class SearchJobServlet
 */
@WebServlet("/SearchJobServlet")
public class SearchJobServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public SearchJobServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		//response.getWriter().append("Served at: ").append(request.getContextPath());
	
		String title = request.getParameter("title");
		String company = request.getParameter("company");
		String location = request.getParameter("location");
		String skills = request.getParameter("skills");
		
		
		String url="jdbc:mysql://localhost:3306/suni";
		String user="root";
		String pwd="root";
		Connection con=null;
		try {
		    Class.forName("com.mysql.jdbc.Driver");
		    con = DriverManager.getConnection(url, user, pwd);
		    PreparedStatement ps = con.prepareStatement(
		            "INSERT INTO postedjob (title, company, location,skills) VALUES (?, ?, ?, ?)");
		    ps.setString(1, title);
		    ps.setString(2, company);
		    ps.setString(3, location);
		    ps.setString(4, skills);
		   
		    ps.executeUpdate();

		    response.sendRedirect("view_jobs.jsp");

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
