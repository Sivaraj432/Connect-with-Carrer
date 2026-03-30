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

/**
 * Servlet implementation class EmployerRegisterServlet
 */
@WebServlet("/EmployerRegisterServlet")
public class EmployerRegisterServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public EmployerRegisterServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		//response.getWriter().append("Served at: ").append(request.getContextPath());
		String companyname = request.getParameter("companyname");
		String username = request.getParameter("username");
		String password = request.getParameter("password");
		String address = request.getParameter("address");
		String phone = request.getParameter("phone");   // fixed
		String industry = request.getParameter("industry");

		String url="jdbc:mysql://localhost:3306/suni";
		String user="root";
		String pwd="root";
		Connection con=null;

		try {
		    Class.forName("com.mysql.jdbc.Driver");
		    con = DriverManager.getConnection(url, user, pwd);

		    PreparedStatement ps = con.prepareStatement(
		        "insert into employer(companyname,username,password,address,phone,industry) values (?,?,?,?,?,?)"
		    );

		    ps.setString(1, companyname);
		    ps.setString(2, username);
		    ps.setString(3, password);
		    ps.setString(4, address);
		    ps.setString(5, phone);
		    ps.setString(6, industry);

		    int i = ps.executeUpdate();

            if(i > 0) {
                response.sendRedirect(" employer_login.jsp");
            } else {
                response.sendRedirect("register.jsp?error=1");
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
