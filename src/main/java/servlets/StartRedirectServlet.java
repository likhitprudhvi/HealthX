package servlets;

import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.http.*;
import utils.DBConnection;

public class StartRedirectServlet extends HttpServlet {
    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session != null) {
            String username = (String) session.getAttribute("username");

            try {
                Connection conn = DBConnection.getConnection();
                String sql = "SELECT bmi_category FROM detail WHERE username = ?";
                PreparedStatement stmt = conn.prepareStatement(sql);
                stmt.setString(1, username);
                ResultSet rs = stmt.executeQuery();

                if (rs.next()) {
                    String bmiCategory = rs.getString("bmi_category");

                    if (bmiCategory.equals("fat")) {
                        response.sendRedirect("exercise_fat.jsp");
                    } else if (bmiCategory.equals("normal")) {
                        response.sendRedirect("exercise_normal.jsp");
                    } else if (bmiCategory.equals("skinny")) {
                        response.sendRedirect("exercise_skinny.jsp");
                    } else {
                        response.sendRedirect("start.jsp");
                    }
                } else {
                    response.sendRedirect("start.jsp");
                }
            } catch (Exception e) {
                e.printStackTrace();
                response.sendRedirect("start.jsp");
            }
        } else {
            response.sendRedirect("login.jsp");
        }
    }
}

