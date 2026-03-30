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
 * Servlet implementation class ApplyJobServlet
 */
@WebServlet("/ApplyJobServlet")
public class ApplyJobServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public ApplyJobServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		//response.getWriter().append("Served at: ").append(request.getContextPath());
		
	}
	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
		protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

		    request.setCharacterEncoding("UTF-8"); // if any special characters

		    String fullname = request.getParameter("fullname");
		    String email = request.getParameter("email");
		    String jobtitle = request.getParameter("job_title");
		    String coverletter = request.getParameter("cover_letter");
		    String phone = request.getParameter("phone");

		    String url="jdbc:mysql://localhost:3306/suni";
		    String user="root";
		    String pwd="root";

		    try {
		        Class.forName("com.mysql.jdbc.Driver"); // modern driver
		        Connection con = DriverManager.getConnection(url, user, pwd);

		        PreparedStatement ps = con.prepareStatement(
		            "INSERT INTO application(fullname, email, jobtitle, coverletter, phone) VALUES (?,?,?,?,?)"
		        );

		        ps.setString(1, fullname);
		        ps.setString(2, email);
		        ps.setString(3, jobtitle);
		        ps.setString(4, coverletter);
		        ps.setString(5, phone);

		        ps.executeUpdate();
		        con.close();

		        // Redirect AFTER successful insert
		        response.sendRedirect("view_applications.jsp");

		    } catch(Exception e) {
		        e.printStackTrace(); // shows why it failed
		        response.getWriter().println("Error: " + e.getMessage());
		    }
		}
	}

