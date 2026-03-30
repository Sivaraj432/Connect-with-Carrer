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
 * Servlet implementation class UpdateServlet
 */
@WebServlet("/UpdateServlet")
public class UpdateServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public UpdateServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		//response.getWriter().append("Served at: ").append(request.getContextPath());
		
		
		String idStr = request.getParameter("id");
		String title = request.getParameter("title");
		String description = request.getParameter("description");
		String location = request.getParameter("location");
		String salary = request.getParameter("salary");
		String skills = request.getParameter("skills");
		String experience = request.getParameter("experience");
		String jobtype = request.getParameter("jobtype");

		try {
			int id = Integer.parseInt(idStr);  // convert String to int

			String url = "jdbc:mysql://localhost:3306/suni";
			String user = "root";
			String pwd = "root";

			Class.forName("com.mysql.jdbc.Driver");
			Connection con = DriverManager.getConnection(url, user, pwd);

			PreparedStatement ps = con.prepareStatement(
				"UPDATE postedjob SET title=?, description=?, location=?, salary=?, skills=?, experience=?, jobtype=? WHERE id=?"
			);

			ps.setString(1, title);
			ps.setString(2, description);
			ps.setString(3, location);
			ps.setString(4, salary);
			ps.setString(5, skills);
			ps.setString(6, experience);
			ps.setString(7, jobtype);
			ps.setInt(8, id);  // id goes last

			ps.executeUpdate();
			con.close();

			response.sendRedirect("view_job.jsp");

		} catch (Exception e) {
			e.printStackTrace();
			response.getWriter().println("Error: " + e.getMessage());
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
