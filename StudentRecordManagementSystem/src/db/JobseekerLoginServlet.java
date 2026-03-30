package db;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 * Servlet implementation class JobseekerLoginServlet
 */
@WebServlet("/JobseekerLoginServlet")
public class JobseekerLoginServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public JobseekerLoginServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		//response.getWriter().append("Served at: ").append(request.getContextPath());
	
		String username = request.getParameter("username");
        String password = request.getParameter("password");
		
		String url="jdbc:mysql://localhost:3306/suni";
		String user="root";
		String pwd="root";
		Connection con=null;
		try {
		    Class.forName("com.mysql.jdbc.Driver");
		    con = DriverManager.getConnection(url, user, pwd);

		    PreparedStatement ps = con.prepareStatement("SELECT username from jobseeker_details WHERE username=? AND password=?");
		    
		    ps.setString(1, username);
		    ps.setString(2, password);
		    ResultSet rs = ps.executeQuery();

            if(rs.next()) {
                response.sendRedirect("index.jsp");
            } else {
                response.sendRedirect("jobseeker_login.jsp?error=1");
            }

        } catch(Exception e){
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
