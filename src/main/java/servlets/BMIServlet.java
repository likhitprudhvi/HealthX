package servlets;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.sql.*;
import utils.DBConnection;

public class BMIServlet extends HttpServlet {
    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        double height = Double.parseDouble(request.getParameter("height"));
        double weight = Double.parseDouble(request.getParameter("weight"));
        double bmiValue = weight / (height * height);
        String bmiCategory = "";

        if (bmiValue < 18.5) {
            bmiCategory = "skinny";
        } else if (bmiValue < 24.9) {
            bmiCategory = "normal";
        } else {
            bmiCategory = "fat";
        }

        HttpSession session = request.getSession();
        String username = (String) session.getAttribute("username");

        try {
            Connection conn = DBConnection.getConnection();
            String sql = "UPDATE detail SET bmi_value = ?, bmi_category = ? WHERE username = ?";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setDouble(1, bmiValue);
            stmt.setString(2, bmiCategory);
            stmt.setString(3, username);
            stmt.executeUpdate();

            response.sendRedirect("start.jsp");
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
