package db;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class ForgotPasswordServlet
 */
@WebServlet("/ForgotPasswordServlet")
public class ForgotPasswordServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public ForgotPasswordServlet() {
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
        String newpass = request.getParameter("newpass");
        String confirmpass = request.getParameter("confirmpass");

        // 1. Password match check
        if (!newpass.equals(confirmpass)) {
            response.sendRedirect("forgot_password.jsp?error=PasswordMismatch");
            return;
        }

        String url = "jdbc:mysql://localhost:3306/suni";
        String dbuser = "root";
        String dbpass = "root";

        try {
            Class.forName("com.mysql.jdbc.Driver");
            Connection con = DriverManager.getConnection(url, dbuser, dbpass);

            // 2. Check username exists
            PreparedStatement check = con.prepareStatement(
                "SELECT username FROM jobseeker_details WHERE username=?"
            );
            check.setString(1, username);
            ResultSet rs = check.executeQuery();

            if (!rs.next()) {
                response.sendRedirect("forgot_password.jsp?error=UserNotFound");
                return;
            }

            // 3. Update password
            PreparedStatement ps = con.prepareStatement(
                "UPDATE jobseeker_details SET password=? WHERE username=?"
            );
            ps.setString(1, newpass);
            ps.setString(2, username);

            int updated = ps.executeUpdate();

            if (updated > 0) {
                response.sendRedirect("jobseeker_login.jsp?reset=success");
            } else {
                response.sendRedirect("forgot_password.jsp?error=UpdateFailed");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("forgot_password.jsp?error=Exception");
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
